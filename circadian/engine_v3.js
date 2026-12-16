// engine_v3.js — OceanMountain · the breathing stage (v3)
//
// engine_core.js stays the truth (hour table, season octave, day chords, voices,
// tanh + cross delay + clip, presence, makeup, compressor). This file surrounds it:
//
//   one breath         a single uneven breath clock phrases everything: the drone's swell,
//                      the voices' tide, light, the room, the entries, the rests
//   the room           a generated impulse response that follows the hour and the sun
//   rests              designed near-silence at the deep hours, decided by rule
//   texture            unison drift on the carrier, an air bed tuned to the day chord,
//                      an answering voice by counterpoint rule, a neighbour voice beneath
//   weather            one small object read once per breath — the hook for later inputs
//   environment        env.js: a few elements with a reason (see the grammar there)
//   safety             ~9 kHz ceiling, limiter, soft guard; every change is ramped
//
// Design choices here are Register 3. The hour, the sun and the season are measured inputs.

import { CircadianEngine } from "./engine_core.js?v=2";
import { Environment } from "./env.js?v=2";
import { Room } from "./room.js?v=4";

// the core's own tables, read-only, so the stage knows what the core is playing
export const ICHING = [[110,0.1,0,0],[110,0.1,0,0],[165,0.1,0,0],[165,0.15,0,0],[110,0.1,0,0],[220,0.3,0,1],[220,0.4,0,1],[275,0.5,1,1],[330,0.5,1,1],[330,0.6,1,1],[275,0.4,1,1],[440,0.8,1,1],[440,1.0,1,1],[550,1.2,1,1],[550,1.0,1,1],[440,0.9,1,1],[440,0.7,1,1],[165,0.4,1,1],[165,0.3,0,1],[110,0.3,0,1],[110,0.2,0,1],[165,0.2,0,0],[110,0.15,0,0],[110,0.1,0,0]];
export const SEASON_OCT = {1:.5,2:.5,3:1,4:1,5:1,6:2,7:2,8:2,9:1,10:1,11:1,12:.5};
export const DAY_CHORD = [[110,123.47,164.81],[110,138.59,155.56],[110,138.59,196.00],[110,130.81,146.83]];
const quadrantOf = h => (h >= 5 && h <= 10) ? 1 : (h >= 11 && h <= 16) ? 2 : (h >= 17 && h <= 22) ? 3 : 4;

export const DEFAULTS = Object.freeze({ breath: 10, light: 50, room: 40 });
export function lightToCutoff(v) { return 700 * Math.pow(7500 / 700, Math.max(0, Math.min(100, v)) / 100); }
export function rng(seed) { let a = seed >>> 0; return () => { a |= 0; a = a + 0x6D2B79F5 | 0; let t = Math.imul(a ^ a >>> 15, 1 | a); t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t; return ((t ^ t >>> 14) >>> 0) / 4294967296; }; }
const smooth = (x, a, b) => { const t = Math.max(0, Math.min(1, (x - a) / (b - a))); return t * t * (3 - 2 * t); };

// ---------- the moment's lean: what the hour and the sun invite (Register 3 mappings of Register 1 inputs) ----------
// m: { hourF, riseH, setH, month, hour, jieqi }  — hourF/riseH/setH in one frame (solar or clock), decimal hours
export function leanOf(m) {
  const h = ((m.hourF % 24) + 24) % 24, rise = m.riseH ?? 6.5, set = m.setH ?? 18.5;
  // m.alt (optional, degrees): the sun's height. When given (the travel entry), the light follows the sun itself,
  // not the times of sunrise and sunset, so the polar night and the midnight sun are heard as they are.   R1 input, R3 mapping
  const byAlt = m.alt != null, glow = byAlt ? Math.exp(-((m.alt + 0.833) ** 2) / (2 * 10.5 ** 2)) : 0;
  const day = byAlt ? smooth(m.alt, -6.5, 10) : smooth(h, rise - 0.6, rise + 1.2) * (1 - smooth(h, set - 1.2, set + 0.6));
  const noon = 0.5 + 0.5 * Math.cos((h - 13) / 24 * 2 * Math.PI);
  const deep = (h >= 22 || h < 4) ? 1 : 0, night = day < 0.3 ? 1 : 0;
  const dawn = byAlt ? (h < 12 ? glow : 0) : Math.exp(-((h - rise) ** 2) / (2 * 1.1 ** 2)), dusk = byAlt ? (h >= 12 ? glow : 0) : Math.exp(-((h - set) ** 2) / (2 * 1.1 ** 2));
  return {
    day, noon, deep, night, dawn, dusk,
    breathPeriod: 9 + 7 * (1 - noon),                       // 9 s at full day → 16 s at deep night
    roomSize: 1.8 + 1.7 * day + 0.5 * noon,                 // seconds of tail: closed at night, open by day (capped near 4 s for phone CPU)
    roomBright: 900 + 3800 * day + 700 * noon,              // Hz: where the tail darkens
    restEvery: deep ? 3 : (night ? 5 : 0),                  // one breath in N is a rest
    airLevel: night ? 0.030 : 0.014,
    answerLevel: night ? 0.26 : 0.17,
    swellFloor: deep ? 0.6 : 0.7
  };
}
export function defaultWeather(lean, m) {
  const j = m.jieqi ?? 0;                                   // 0 = 立春 … 23 = 大寒
  const wet = [1, 4, 5, 7, 8, 10, 11].includes(j) ? 0.6 : [2, 3, 6, 9, 12, 13].includes(j) ? 0.35 : 0.15;
  const windy = (j >= 16 || j === 0) ? 0.55 : (j <= 5 ? 0.4 : 0.25);
  return {
    density: lean.deep ? 0.12 : (lean.night ? 0.3 : 0.55),
    turbulence: Math.min(1, windy + 0.25 * lean.dusk),
    brightness: lean.noon,
    grain: wet
  };
}

// ---------- the breath: inhale · hold · exhale, uneven, never a metronome ----------
export function nextBreath(t0, period, r, walk) {
  const p = period * (1 + walk + (r() - 0.5) * 0.16);
  const inhale = p * (0.36 + (r() - 0.5) * 0.06), hold = p * (0.06 + r() * 0.04), exhale = p - inhale - hold;
  return { t0, inhale, hold, exhale, t1: t0 + inhale, t2: t0 + inhale + hold, t3: t0 + p, period: p };
}

// ---------- the room, as a generated impulse response ----------
export function makeRoomIR(ctx, seconds, brightHz, seed = 3) {
  const sr = ctx.sampleRate, n = Math.floor(sr * seconds), ir = ctx.createBuffer(2, n, sr), r = rng(seed);
  for (let c = 0; c < 2; c++) {
    const d = ir.getChannelData(c); let y = 0;
    for (let i = 0; i < n; i++) {
      const tt = i / sr, env = Math.exp(-6.9 * tt / seconds);
      const cutoff = brightHz * Math.exp(-2.2 * tt / seconds) + 120, a = Math.exp(-2 * Math.PI * cutoff / sr);
      y = a * y + (1 - a) * (r() * 2 - 1);
      d[i] = tt < 0.012 ? 0 : y * env;
    }
    for (let k = 0; k < 6; k++) { const at = Math.floor(sr * (0.014 + r() * 0.05)); if (at < n) d[at] += (r() * 2 - 1) * 0.35 * Math.exp(-k * 0.45); }
    let e = 0; for (let i = 0; i < n; i++) e += d[i] * d[i];
    const g = 1.1 / Math.sqrt(e / n * seconds * 0.5 + 1e-9); for (let i = 0; i < n; i++) d[i] *= g;
  }
  return ir;
}

export class OceanMountainV3 {
  constructor(ctx, opts = {}) {
    this.ctx = ctx; this.offline = !!opts.offline; this.seed = opts.seed ?? ((Date.now() / 1000) | 0);
    this.state = { ...DEFAULTS }; this.r = rng(this.seed); this.walk = 0; this.breathIndex = 0;
    this.moment = { hourF: 12, riseH: 6.5, setH: 18.5, month: 6, hour: 12, jieqi: 9 };
    this.lean = leanOf(this.moment); this.weather = defaultWeather(this.lean, this.moment); this.weatherOverride = null;
    this.planned = []; this.nextT = null; this.timer = null;
    this.momentAt = null;      // optional hook (the travel entry): t => moment, asked once per breath. Unset on the main page.
    this.holdRoom = false;     // while true the room's tail is not rebuilt (a passage between two moments)
    this.passage = null;       // while set (the travel entry, between two moments): the conductor keeps its section, no breath rests; { still: true } also quiets the answering voice. Unset on the main page.
    this.lastTone = -1; this.dir = 1; this.held = 0;

    const core = this.core = new CircadianEngine(ctx);
    this.coreGain = ctx.createGain();
    this.sum = ctx.createGain();
    this.tilt = ctx.createBiquadFilter(); this.tilt.type = "lowpass"; this.tilt.Q.value = 0.5; this.cutoff = lightToCutoff(DEFAULTS.light); this.tilt.frequency.value = this.cutoff;
    this.breathGain = ctx.createGain(); this.breathGain.gain.value = 0.9;
    this.dry = ctx.createGain(); this.send = ctx.createGain(); this.wet = ctx.createGain(); this.roomSum = ctx.createGain();
    this.pre = ctx.createDelay(0.2); this.pre.delayTime.value = 0.026;
    this.convA = ctx.createConvolver(); this.convB = ctx.createConvolver(); this.convAg = ctx.createGain(); this.convBg = ctx.createGain(); this.convBg.gain.value = 0; this.convUse = "A"; this.roomKey = "";
    const ceiling = ctx.createBiquadFilter(); ceiling.type = "lowpass"; ceiling.frequency.value = 9000; ceiling.Q.value = 0.6;
    const ceiling2 = ctx.createBiquadFilter(); ceiling2.type = "lowpass"; ceiling2.frequency.value = 9000; ceiling2.Q.value = 0.6;
    const limiter = ctx.createDynamicsCompressor(); limiter.threshold.value = -6; limiter.knee.value = 1; limiter.ratio.value = 20; limiter.attack.value = 0.002; limiter.release.value = 0.25;
    const trim = ctx.createGain(); trim.gain.value = 0.9;
    const guard = ctx.createWaveShaper(); guard.curve = (() => { const n = 2048, c = new Float32Array(n); for (let i = 0; i < n; i++) { const x = (i / (n - 1)) * 2 - 1; c[i] = Math.tanh(x * 1.15) * 0.98; } return c; })(); guard.oversample = "2x";

    core.output.connect(this.coreGain); this.coreGain.connect(this.sum);
    this.sum.connect(this.tilt); this.tilt.connect(this.breathGain);
    this.breathGain.connect(this.dry); this.breathGain.connect(this.send);
    this.send.connect(this.pre); this.pre.connect(this.convA); this.pre.connect(this.convB);
    this.convA.connect(this.convAg); this.convB.connect(this.convBg); this.convAg.connect(this.wet); this.convBg.connect(this.wet);
    this.dry.connect(this.roomSum); this.wet.connect(this.roomSum);
    // mix v5: centre everything below ~120 Hz (a 2nd-order crossover with the high side inverted sums flat), let the low A's 2nd and 3rd harmonics carry its pitch on small speakers, then leave real headroom before the limiter
    const xLo = ctx.createBiquadFilter(); xLo.type = "lowpass"; xLo.frequency.value = 120; xLo.Q.value = 0.5;
    const xHi = ctx.createBiquadFilter(); xHi.type = "highpass"; xHi.frequency.value = 120; xHi.Q.value = 0.5;
    const xInv = ctx.createGain(); xInv.gain.value = -1;
    const monoSplit = ctx.createChannelSplitter(2), monoL = ctx.createGain(), monoR = ctx.createGain(), monoMerge = ctx.createChannelMerger(2), monoSum = ctx.createGain();
    monoL.gain.value = 0.5; monoR.gain.value = 0.5;
    const harm = ctx.createWaveShaper(); harm.curve = (() => { const n = 1024, c = new Float32Array(n); for (let i = 0; i < n; i++) { const x = (i / (n - 1)) * 2 - 1; c[i] = Math.tanh(x * 4) - x * 0.6; } return c; })(); harm.oversample = "2x";
    const harmHp = ctx.createBiquadFilter(); harmHp.type = "highpass"; harmHp.frequency.value = 100; harmHp.Q.value = 0.6;
    const harmLp = ctx.createBiquadFilter(); harmLp.type = "lowpass"; harmLp.frequency.value = 420; harmLp.Q.value = 0.6;
    const harmGain = ctx.createGain(); harmGain.gain.value = 0.2;
    const headroom = this.headroom = ctx.createGain(); headroom.gain.value = 0.2;    // ≈ −14 dB: the core runs hot; with this the limiter only catches emergencies
    ceiling2.connect(xLo); ceiling2.connect(xHi); xHi.connect(xInv); xInv.connect(headroom);
    xLo.connect(monoSplit); monoSplit.connect(monoL, 0); monoSplit.connect(monoR, 1); monoL.connect(monoSum); monoR.connect(monoSum);
    monoSum.connect(monoMerge, 0, 0); monoSum.connect(monoMerge, 0, 1); monoMerge.connect(headroom);
    monoSum.connect(harm); harm.connect(harmHp); harmHp.connect(harmLp); harmLp.connect(harmGain); harmGain.connect(monoMerge, 0, 0); harmGain.connect(monoMerge, 0, 1);
    this.roomSum.connect(ceiling); ceiling.connect(ceiling2); headroom.connect(limiter); limiter.connect(trim); trim.connect(guard);
    this.output = guard;

    this.buildTexture();
    this.placeGain = ctx.createGain(); this.placeGain.gain.value = 4; { const soft = ctx.createBiquadFilter(); soft.type = "lowpass"; soft.frequency.value = 6500; soft.Q.value = 0.5; this.placeGain.connect(soft); soft.connect(this.breathGain); }   // ≈ +12 dB, its sharpest grains softened
    this.env = new Environment(ctx, this.placeGain, { seed: this.seed + 17 });   // mix v5: the place is heard in its own light, not behind the tone filter
    // mix v5: breath-air, a soft band of air (≈2–8 kHz) that rises on each inhale: the breath moving air, made audible
    { const n = ctx.sampleRate * 4, buf = ctx.createBuffer(2, n, ctx.sampleRate), r = rng(this.seed + 99);
      for (let ch = 0; ch < 2; ch++) { const d = buf.getChannelData(ch); for (let i = 0; i < n; i++) d[i] = r() * 2 - 1; }
      const src = ctx.createBufferSource(); src.buffer = buf; src.loop = true;
      const hp = ctx.createBiquadFilter(); hp.type = "highpass"; hp.frequency.value = 1900; hp.Q.value = 0.5;
      const lp = ctx.createBiquadFilter(); lp.type = "lowpass"; lp.frequency.value = 7600; lp.Q.value = 0.5;
      this.breathAir = ctx.createGain(); this.breathAir.gain.value = 0;
      src.connect(hp); hp.connect(lp); lp.connect(this.breathAir); this.breathAir.connect(this.breathGain); src.start(); }
    // v4: the room as the instrument — harmonic-series modes rung by the breath's air (see room.js)
    this.roomGain = ctx.createGain(); this.roomGain.gain.value = 300; this.roomGain.connect(this.sum);
    this.room = new Room(ctx, this.roomGain, { seed: this.seed, sympathySource: core.output, symScale: 1 / 150 });
    // mix v6 balance: the room is the instrument, so it is heard; the core steps back to a bed; the place is in the room
    this.mix = { core: 0.62, room: 300, place: 4 };        // core ≈ −4 dB · room modes ≈ +50 dB (narrow resonators speak very softly) · place ≈ +12 dB
    this.coreGain.gain.value = this.mix.core; this.roomGain.gain.value = this.mix.room;
    this.room.tune(this.moment.hour, this.moment.month, SEASON_OCT[this.moment.month] ?? 1);
    this.setRoom(DEFAULTS.room, true);
  }

  // ---------- listener controls (all ramped) ----------
  setBreath(knob) { this.state.breath = Math.max(4, Math.min(20, knob)); this.reschedule(); }
  setLight(v, immediate = false) {
    this.state.light = v; this.cutoff = lightToCutoff(v);
    const t = this.ctx.currentTime; this.tilt.frequency.cancelScheduledValues(t); this.tilt.frequency.setTargetAtTime(this.cutoff, t, immediate ? 0.01 : 0.5);
    this.reschedule();
  }
  setRoom(v, immediate = false) {
    this.state.room = v; const s = Math.max(0, Math.min(100, v)) / 100, t = this.ctx.currentTime, tc = immediate ? 0.01 : 0.6;
    this.roomBase = { send: 0.6 + 0.4 * s, wet: 0.38 + 0.7 * s, dry: 1 - 0.28 * s };
    this.pre.delayTime.setTargetAtTime(0.018 + 0.02 * s, t, tc);
    this.dry.gain.setTargetAtTime(this.roomBase.dry, t, tc);
    this.send.gain.setTargetAtTime(this.roomBase.send, t, tc); this.wet.gain.setTargetAtTime(this.roomBase.wet, t, tc);
    this.reschedule();
  }
  setOffsetCap(cap) { this.core.setOffsetCap(cap); this.applyNeighbour(); }
  // presence exists so 55–110 Hz reads on small speakers; on mid and high carriers it is the edge itself, so it fades with the carrier
  setPresence(a) { this.presenceBase = a; this.applyPresence(); }
  applyPresence() {
    const fc = this.carrier || this.carrierNow();
    const factor = Math.max(0.06, Math.min(1, Math.pow(110 / fc, 1.6)));
    this.core.setPresence((this.presenceBase ?? 0.35) * factor);
  }
  setWeather(w) { this.weatherOverride = w; }               // the hook: {density, turbulence, brightness, grain} or null
  setEnvironment(on) { this.env.setEnabled(on); }
  setRoomVoice(on) { this.room.setEnabled(on); }
  get breathPeriod() { return this.lean.breathPeriod * this.state.breath / 10; }

  // ---------- the moment: what the clock and the sun say ----------
  // m: { hourF, riseH, setH, month, hour, jieqi }
  setMoment(m, force = false) {
    const changed = force || m.hour !== this.moment.hour || m.month !== this.moment.month;
    this.moment = { ...this.moment, ...m };
    this.lean = leanOf(this.moment);
    if (!this.weatherOverride) this.weather = defaultWeather(this.lean, this.moment);
    if (changed) {
      this.core.update(this.moment.month, this.moment.hour, true);
      this.applyNeighbour();
      this.retuneTexture();
      this.applyPresence();
    }
    this.refreshRoom();
  }

  // ---------- the room follows the sun: regenerate the IR when the lean moves, crossfade over 4 s ----------
  refreshRoom(first = false) {
    const size = Math.round(this.lean.roomSize * 4) / 4, bright = Math.round(this.lean.roomBright / 250) * 250, key = size + "/" + bright;
    if (this.holdRoom && this.roomKey) return;
    if (key === this.roomKey) return; const firstRoom = !this.roomKey; this.roomKey = key;
    const ir = makeRoomIR(this.ctx, size, bright, this.seed + 11 + Math.round(size * 4));
    const t = this.ctx.currentTime;
    if (firstRoom) { this.convA.buffer = ir; this.convAg.gain.value = 1; return; }
    const toB = this.convUse === "A"; const inConv = toB ? this.convB : this.convA, outConv = toB ? this.convA : this.convB, inG = toB ? this.convBg : this.convAg, outG = toB ? this.convAg : this.convBg;
    inConv.buffer = ir; inG.gain.setTargetAtTime(1, t, 1.5); outG.gain.setTargetAtTime(0, t, 1.5); this.convUse = toB ? "B" : "A";
    // once the crossfade is over, the old room stops working (a silent convolver still costs CPU)
    clearTimeout(this.roomRelease); if (!this.offline) this.roomRelease = setTimeout(() => { try { outConv.buffer = null; } catch (_) {} }, 8000);
  }

  // ---------- texture: unison drift, air bed, answering voice ----------
  carrierNow() { const row = ICHING[this.moment.hour] ?? ICHING[0]; return row[0] * (SEASON_OCT[this.moment.month] ?? 1); }
  chordNow() { const oct = SEASON_OCT[this.moment.month] ?? 1; return (DAY_CHORD[Math.floor(this.moment.hour / 6)] ?? DAY_CHORD[0]).map(f => f * oct); }
  buildTexture() {
    const ctx = this.ctx, fc = this.carrierNow(), chord = this.chordNow();
    this.unison = [-1, 1].map((side, i) => {
      const osc = ctx.createOscillator(); osc.type = "sine"; osc.frequency.value = fc;
      const drift = ctx.createOscillator(); drift.frequency.value = 0.011 + 0.007 * i;
      const driftAmt = ctx.createGain(); driftAmt.gain.value = fc * 0.0045;
      const det = ctx.createConstantSource(); det.offset.value = fc * 0.003 * side;
      drift.connect(driftAmt); driftAmt.connect(osc.frequency); det.connect(osc.frequency);
      const g = ctx.createGain(); g.gain.value = 0.15; const pan = ctx.createStereoPanner(); pan.pan.value = 0.45 * side;
      osc.connect(g); g.connect(pan); pan.connect(this.sum); osc.start(0); drift.start(0); det.start(0);
      return { osc, driftAmt, det, g, side };
    });
    // air bed: pinkish noise resonant at the day chord's upper octaves
    const n = ctx.sampleRate * 4, nb = ctx.createBuffer(1, n, ctx.sampleRate), d = nb.getChannelData(0), r = rng(this.seed + 5);
    let p0 = 0, p1 = 0; for (let i = 0; i < n; i++) { const w = r() * 2 - 1; p0 = 0.997 * p0 + 0.003 * w; p1 = 0.95 * p1 + 0.05 * w; d[i] = (w * 0.35 + p1 * 1.2 + p0 * 6) * 0.3; }
    const noise = ctx.createBufferSource(); noise.buffer = nb; noise.loop = true;
    this.air = ctx.createGain(); this.air.gain.value = this.lean.airLevel;
    this.airBp = chord.map((f, i) => { const bp = ctx.createBiquadFilter(); bp.type = "bandpass"; bp.Q.value = 9; const pan = ctx.createStereoPanner(); pan.pan.value = [-0.5, 0.1, 0.55][i]; noise.connect(bp); bp.connect(pan); pan.connect(this.air); return bp; });
    const airHp = ctx.createBiquadFilter(); airHp.type = "highpass"; airHp.frequency.value = 180; this.air.connect(airHp); airHp.connect(this.sum); noise.start(0);
    // the answering voice
    this.ans = ctx.createOscillator(); this.ans.type = "triangle"; this.ans.frequency.value = chord[1] * 2;
    this.ansLp = ctx.createBiquadFilter(); this.ansLp.type = "lowpass"; this.ansLp.Q.value = 0.6;
    this.ansEnv = ctx.createGain(); this.ansEnv.gain.value = 0; const ansPan = ctx.createStereoPanner(); ansPan.pan.value = -0.2;
    this.ans.connect(this.ansLp); this.ansLp.connect(this.ansEnv); this.ansEnv.connect(ansPan); ansPan.connect(this.sum); this.ans.start(0);
    this.retuneTexture(true);
  }
  retuneTexture(immediate = false) {
    const t = this.ctx.currentTime, tc = immediate ? 0.01 : 1.3, fc = this.carrierNow(), chord = this.chordNow(), mult = fc < 100 ? 8 : 4;
    this.unison.forEach(u => { u.osc.frequency.setTargetAtTime(fc, t, tc); u.driftAmt.gain.setTargetAtTime(fc * 0.0045, t, tc); u.det.offset.setTargetAtTime(fc * 0.003 * u.side, t, tc); });
    this.airBp.forEach((bp, i) => bp.frequency.setTargetAtTime(chord[i] * mult, t, tc));
    this.ansLp.frequency.setTargetAtTime(Math.max(400, fc * 6), t, tc);
    this.chord = chord; this.carrier = fc;
    if (this.env) this.env.tune(chord, fc);
    if (this.room) this.room.tune(this.moment.hour, this.moment.month, SEASON_OCT[this.moment.month] ?? 1);
  }
  // a neighbour voice holds a common tone quietly beneath the lead (counterpoint, not a pad)
  applyNeighbour() {
    const h = this.moment.hour, q = quadrantOf(h), lead = q - 1, nb = (lead + 3) % 4;   // the previous quadrant's voice
    const oct = SEASON_OCT[this.moment.month] ?? 1, fc = this.carrierNow(), chord = this.chordNow();
    // the chord tone nearest to one octave below the carrier (never the carrier itself)
    let best = chord[0], bestD = 1e9; chord.forEach(f => { let g = f; while (g * 2 < fc) g *= 2; while (g > fc) g /= 2; if (Math.abs(g - fc) < 1) return; const d = Math.abs(Math.log(g / fc) + Math.LN2); if (d < bestD) { bestD = d; best = g; } });
    const v = this.core.voices[nb], t = this.ctx.currentTime;
    v.setHour(best / oct, 0.1, 0, 0, oct); v.setActive(true);
    v.enable.gain.setTargetAtTime(0.38, t + 0.01, 1.0);
    this.core.voices.forEach((o, i) => { if (i !== lead && i !== nb) o.setActive(false); });
  }

  // ---------- the breath clock ----------
  start() { if (this.timer) return; this.nextT = this.ctx.currentTime + 0.1; this.tick(); this.timer = setInterval(() => this.tick(), 1000); }
  stop() { clearInterval(this.timer); this.timer = null; }
  tick() { const horizon = this.ctx.currentTime + 12; while (this.nextT < horizon) this.planOne(); this.planned = this.planned.filter(b => b.t3 > this.ctx.currentTime - 1); }
  scheduleAll(T) { this.nextT = 0.05; while (this.nextT < T + 20) this.planOne(); }
  planOne() {
    if (this.momentAt) { const m = this.momentAt(this.nextT); if (m) this.setMoment(m); }
    this.walk = Math.max(-0.08, Math.min(0.08, this.walk + (this.r() - 0.5) * 0.04));
    const b = nextBreath(this.nextT, this.breathPeriod, this.r, this.walk);
    b.index = this.breathIndex++; const lean = this.lean;
    b.rest = lean.restEvery ? (b.index % lean.restEvery === lean.restEvery - 1) : false;
    if (this.passage) b.rest = false;
    b.weather = this.weatherOverride || this.weather;
    b.lean = lean;
    if (!this.passage) this.room.conduct(this.moment, lean);
    this.room.plan(b, lean, b.weather);
    this.chooseAnswer(b);
    if ((b.room && b.room.glint) || (this.passage && this.passage.still)) b.answer = null;   // when the room glints, the answering tone waits; so does it in the still breath before an arrival
    this.env.plan(b, this.moment, lean, b.weather);
    this.planned.push(b); this.applyBreath(b); this.nextT = b.t3;
  }
  // the answering voice (v5): sparse, and a line — it moves by step along the partials the room holds open,
  // rising through the first half of the 時辰 and falling through the second, one leap allowed per phrase   R3
  chooseAnswer(b) {
    if (b.rest) { b.answer = null; return; }
    this.ansWait = (this.ansWait ?? 0) - 1;
    if (this.ansWait > 0) { b.answer = null; return; }
    const lean = this.lean;
    this.ansWait = (lean.deep ? 9 : lean.night ? 6 : 4) + Math.floor(this.r() * 3);
    const room = this.room, cands = [];
    if (room && room.modes.length) room.modes.forEach(m => { if (room.open.has(m.n)) { let f = m.f; while (f < 200) f *= 2; while (f > 700) f /= 2; cands.push(f); } });
    if (cands.length < 2) this.chord.forEach(f => { while (f < 200) f *= 2; while (f > 700) f /= 2; cands.push(f); });
    const ladder = [...new Set(cands.map(f => Math.round(f * 10) / 10))].sort((x, y) => x - y);
    const up = (room?.phase ?? 0.5) < 0.5 ? 1 : -1;
    let i = this.ansPrev != null ? ladder.reduce((bi, f, k) => Math.abs(Math.log2(f / this.ansPrev)) < Math.abs(Math.log2(ladder[bi] / this.ansPrev)) ? k : bi, 0) : Math.floor(ladder.length / 2);
    this.ansCount = ((this.ansCount ?? 0) + 1) % 5; if (this.ansCount === 0) this.ansLeap = false;
    let step = up;
    if (!this.ansLeap && this.r() < 0.15) { step = up * 2; this.ansLeap = true; }
    else if (this.r() < 0.2) step = 0;                         // sometimes the voice holds its note
    let j = i + step; if (j < 0 || j >= ladder.length) j = i - step;
    j = Math.max(0, Math.min(ladder.length - 1, j));
    let f = ladder[j];
    // a leap past a fifth is folded back: first the plain step, else the same partial an octave nearer;
    // never onto the note just sung (an octave leap with nowhere nearer to go stays a leap)   R3
    const far = g => Math.abs(Math.log2(g / this.ansPrev)) > 0.6, same = g => Math.abs(Math.log2(g / this.ansPrev)) < 0.01;
    if (this.ansPrev != null && far(f)) {
      const k = Math.max(0, Math.min(ladder.length - 1, i + Math.sign(step))), g = f > this.ansPrev ? f / 2 : f * 2;
      if (Math.abs(step) === 2 && !far(ladder[k]) && !same(ladder[k])) f = ladder[k];
      else if (g >= 185 && g <= 740 && !same(g)) f = g;
    }
    this.ansPrev = f;
    b.answer = { f, level: lean.answerLevel * (0.7 + 0.5 * this.r()) };
  }
  // everything that breathes, scheduled at absolute times; idempotent per breath
  applyBreath(b) {
    const lean = b.lean, core = this.core, rb = this.roomBase;
    // level: rises through the inhale, settles through the exhale (±1.3 dB), a shade lower when resting
    this.breathGain.gain.setTargetAtTime(b.rest ? 0.86 : 1.0, b.t0, b.inhale / 2.6);
    this.breathGain.gain.setTargetAtTime(b.rest ? 0.62 : 0.78 - 0.2 * lean.day, b.t2, b.exhale / 2.4);   // mix v5: by day the exhale settles further, so the day breathes too
    // the core's own tide and swell ride the same breath (never to zero)
    core.voices.forEach(v => { [v.breathGain.gain, v.breathGainR.gain].forEach(g => { g.setTargetAtTime(1.0, b.t0, b.inhale / 2.4); g.setTargetAtTime(0.82 - 0.12 * lean.day, b.t2, b.exhale / 2.2); }); });
    core.swell.gain.setTargetAtTime(1.0, b.t0, b.inhale / 2.2); core.swell.gain.setTargetAtTime(lean.swellFloor, b.t2, b.exhale / 2.0);
    // light: opens on the inhale, closes on the exhale; brightness from the weather hook
    const c = this.cutoff * (0.85 + 0.3 * b.weather.brightness);
    this.tilt.frequency.setTargetAtTime(c * 1.4, b.t0, b.inhale / 2.2); this.tilt.frequency.setTargetAtTime(c * 0.75, b.t2, b.exhale / 2.0);
    // the room takes in on the inhale, lets out on the exhale
    this.send.gain.setTargetAtTime(rb.send * 1.25, b.t0, b.inhale / 2.5); this.send.gain.setTargetAtTime(rb.send * 0.85, b.t2, b.exhale / 2.5);
    this.wet.gain.setTargetAtTime(rb.wet * 0.9, b.t0, b.inhale / 2.5); this.wet.gain.setTargetAtTime(rb.wet * 1.15, b.t2, b.exhale / 2.0);
    this.air.gain.setTargetAtTime(lean.airLevel * 1.6, b.t0, b.inhale / 2); this.air.gain.setTargetAtTime(lean.airLevel * 0.5, b.t2, b.exhale / 2);
    { const a = (b.rest ? 0.4 : 1) * (lean.night ? 0.044 : 0.032); this.breathAir.gain.setTargetAtTime(a, b.t0, b.inhale / 2.4); this.breathAir.gain.setTargetAtTime(a * 0.12, b.t2, b.exhale / 2.6); }
    // a rest: the core sinks to near silence across the exhale and returns on the next inhale (the room tone stays)
    if (b.rest) {
      this.coreGain.gain.setTargetAtTime(0.18 * this.mix.core, b.t2, b.exhale / 2.2); this.coreGain.gain.setTargetAtTime(this.mix.core, b.t3, b.inhale / 2.0);
      this.unison.forEach(u => { u.g.gain.setTargetAtTime(0.03, b.t2, b.exhale / 2.2); u.g.gain.setTargetAtTime(0.15, b.t3, b.inhale / 2); });
    }
    // the answering voice enters on the exhale, lets go through the next inhale
    if (b.answer) {
      this.ans.frequency.setTargetAtTime(b.answer.f, b.t2 - 0.4, 0.3);
      this.ansEnv.gain.setTargetAtTime(b.answer.level, b.t2, b.exhale * 0.32);
      this.ansEnv.gain.setTargetAtTime(0, b.t3 + 0.2, b.inhale * 0.45);
    }
    // mix v6: the room speaks a little fuller at night, when it carries the hour almost alone; a touch lower by day
    this.roomGain.gain.setTargetAtTime(this.mix.room * (lean.deep ? 2.1 : lean.night ? 1.7 : 0.78), b.t0, 6);
    this.env.apply(b);
    this.room.apply(b);
  }
  // a knob moved: re-apply the planned breaths that haven't started yet with the new values
  reschedule() {
    const now = this.ctx.currentTime + 0.05, future = this.planned.filter(b => b.t0 > now); if (!future.length) return;
    [this.breathGain.gain, this.send.gain, this.wet.gain, this.air.gain, this.breathAir.gain, this.tilt.frequency].forEach(p => p.cancelScheduledValues(now));
    future.forEach(b => this.applyBreath(b));
  }
}

// ---- WAV writer ----
export function audioBufferToWav(buf) {
  const ch = buf.numberOfChannels, len = buf.length, sr = buf.sampleRate, b = new ArrayBuffer(44 + len * ch * 2), v = new DataView(b);
  const w = (o, s) => { for (let i = 0; i < s.length; i++) v.setUint8(o + i, s.charCodeAt(i)); };
  w(0, "RIFF"); v.setUint32(4, 36 + len * ch * 2, true); w(8, "WAVE"); w(12, "fmt "); v.setUint32(16, 16, true); v.setUint16(20, 1, true); v.setUint16(22, ch, true);
  v.setUint32(24, sr, true); v.setUint32(28, sr * ch * 2, true); v.setUint16(32, ch * 2, true); v.setUint16(34, 16, true); w(36, "data"); v.setUint32(40, len * ch * 2, true);
  const d = []; for (let c = 0; c < ch; c++) d.push(buf.getChannelData(c)); let o = 44;
  for (let i = 0; i < len; i++) for (let c = 0; c < ch; c++) { const s = Math.max(-1, Math.min(1, d[c][i])); v.setInt16(o, s < 0 ? s * 0x8000 : s * 0x7FFF, true); o += 2; }
  return new Blob([b], { type: "audio/wav" });
}
