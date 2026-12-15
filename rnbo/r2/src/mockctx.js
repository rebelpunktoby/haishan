// mockctx.js — a stand-in AudioContext for the planner.
// The web engine's own code runs against it unchanged. Nothing is rendered here: every
// parameter change the engine schedules (setTargetAtTime, setValueAtTime, ramps, cancels)
// is recorded as a cue under the name its gen~ module knows it by.

export class MockParam {
  constructor(ctx, v = 0) { this.ctx = ctx; this._v = v; this.tag = null; }
  get value() { return this._v; }
  set value(v) { this._v = v; if (this.tag) this.ctx.emit(this.tag, "set", this.ctx.currentTime, v, 0); }
  setTargetAtTime(v, t, tc) { this._v = v; if (this.tag) this.ctx.emit(this.tag, "tgt", t, v, tc); return this; }
  setValueAtTime(v, t) { this._v = v; if (this.tag) this.ctx.emit(this.tag, "set", t, v, 0); return this; }
  linearRampToValueAtTime(v, t) { this._v = v; if (this.tag) this.ctx.emit(this.tag, "lin", t, v, 0); return this; }
  exponentialRampToValueAtTime(v, t) { this._v = v; if (this.tag) this.ctx.emit(this.tag, "exp", t, v, 0); return this; }
  cancelScheduledValues(t) { if (this.tag) this.ctx.emit(this.tag, "cancel", t, 0, 0); return this; }
}

class MockNode {
  constructor(ctx, kind, params = {}) {
    this.ctx = ctx; this.kind = kind; this.outs = [];
    for (const [k, v] of Object.entries(params)) this[k] = new MockParam(ctx, v);
  }
  connect(dest) { this.outs.push(dest); return dest && dest.kind ? dest : dest; }
  disconnect() { this.outs = []; }
  start() {} stop() {}
}

export class MockContext {
  constructor(sampleRate = 48000) {
    this.sampleRate = sampleRate; this.currentTime = 0; this.cues = []; this.listeners = [];
    this.destination = new MockNode(this, "destination");
  }
  emit(tag, op, t, v, tc) { const c = { t, mod: tag[0], name: tag[1], op, v, tc }; this.cues.push(c); }
  drain() { const c = this.cues; this.cues = []; return c; }
  createGain() { return new MockNode(this, "gain", { gain: 1 }); }
  createOscillator() { const n = new MockNode(this, "osc", { frequency: 440, detune: 0 }); n.type = "sine"; n.setPeriodicWave = () => {}; return n; }
  createConstantSource() { return new MockNode(this, "const", { offset: 1 }); }
  createBiquadFilter() { const n = new MockNode(this, "biquad", { frequency: 350, Q: 1, gain: 0, detune: 0 }); n.type = "lowpass"; return n; }
  createIIRFilter(ff, fb) { const n = new MockNode(this, "iir"); n.ff = ff; n.fb = fb; return n; }
  createStereoPanner() { return new MockNode(this, "pan", { pan: 0 }); }
  createDelay() { return new MockNode(this, "delay", { delayTime: 0 }); }
  createConvolver() { const n = new MockNode(this, "conv"); n.buffer = null; n.normalize = true; return n; }
  createWaveShaper() { const n = new MockNode(this, "shaper"); n.curve = null; n.oversample = "none"; return n; }
  createDynamicsCompressor() { return new MockNode(this, "comp", { threshold: -24, knee: 30, ratio: 12, attack: 0.003, release: 0.25 }); }
  createChannelSplitter() { return new MockNode(this, "split"); }
  createChannelMerger() { return new MockNode(this, "merge"); }
  createBufferSource() { const n = new MockNode(this, "bufsrc", { playbackRate: 1, detune: 0 }); n.buffer = null; n.loop = false; return n; }
  createPeriodicWave() { return {}; }
  // buffers: real arrays, so the engine's own buffer code runs as written (the room IR is read for its size and brightness only)
  createBuffer(ch, n, sr) { const data = Array.from({ length: ch }, () => new Float32Array(n)); return { numberOfChannels: ch, length: n, sampleRate: sr, duration: n / sr, getChannelData: c => data[c] }; }
}
