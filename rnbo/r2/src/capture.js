// capture.js — the planner: the web engine's own decisions, captured as cues for the gen~ modules.
//
// The web engine (circadian/engine_v3.js, room.js, env.js, engine_core.js) runs here unchanged against
// a mock AudioContext. Every parameter it schedules is tagged with a module and a name; each scheduled
// change becomes a cue { t, mod, name, op, v, tc } that the Max patch (or the simulator) plays into gen~.
// So R2 makes the same musical decisions as the web, breath for breath: same seed, same form.

import "./fixedsort.js";
import { OceanMountainV3, rng } from "../../../circadian/engine_v3.js";
import { MockContext } from "./mockctx.js";

const tag = (p, mod, name) => { if (p) p.tag = [mod, name]; };
const ELEMENTS = ["wind", "rain", "water", "insects", "birds", "city", "room"];

// ---- hooks: re-tag what the engine builds later, and turn a few one-off events into cues ----
let hooked = false;
function hook(RoomProto, EnvElementProto) {
  if (hooked) return; hooked = true;
  const build = RoomProto.build;
  RoomProto.build = function (oct) {
    build.call(this, oct);
    const ctx = this.ctx;
    this.modes.forEach((m, k) => {
      tag(m.inG.gain, "room", `m${k}_in`); tag(m.glint.gain, "room", `m${k}_gl`); tag(m.gOut.gain, "room", `m${k}_go`);
      const pan = Math.max(-0.75, Math.min(0.75, ((k * 0.618) % 1 - 0.5) * 1.5));
      ctx.emit(["room", `m${k}_f`], "set", ctx.currentTime, m.f, 0);
      ctx.emit(["room", `m${k}_t60`], "set", ctx.currentTime, m.t60, 0);
      ctx.emit(["room", `m${k}_og`], "set", ctx.currentTime, m.outG.gain.value, 0);
      ctx.emit(["room", `m${k}_pan`], "set", ctx.currentTime, pan, 0);
      ctx.emit(["room", `m${k}_fl`], "set", ctx.currentTime, m.n >= 7 ? 1 : 0, 0);
    });
  };
  const ebuild = EnvElementProto.build;
  EnvElementProto.build = function () {
    const first = !this.built; ebuild.call(this); if (!first) return;
    const id = this.def.id;
    if (id === "rain") this.resonators.forEach((b, k) => tag(b.frequency, "place", `rain_r${k}`));
    if (id === "insects") this.chirpers.forEach((c, k) => { tag(c.o.frequency, "place", `ins${k}_f`); tag(c.gate.gain, "place", `ins${k}_gate`); });
    // the element now exists: start its tagged params from their built values
    if (id === "rain") this.resonators.forEach((b, k) => this.ctx.emit(["place", `rain_r${k}`], "set", this.ctx.currentTime, b.frequency.value, 0));
    if (id === "insects") this.chirpers.forEach((c, k) => this.ctx.emit(["place", `ins${k}_f`], "set", this.ctx.currentTime, c.o.frequency.value, 0));
  };
  // birds: each call is a few short notes; the same seeded choices as env.js, sent as note cues
  EnvElementProto.birdCalls = function (b, level) {
    const r = rng(this.seed + b.index * 7), calls = 1 + (r() < 0.35 ? 1 : 0), chord = this.chord || [110, 123.47, 164.81];
    for (let c = 0; c < calls; c++) {
      let t = b.t0 + r() * b.inhale * 0.9; const notes = 2 + Math.floor(r() * 3), base = chord[Math.floor(r() * 3)]; let f0 = base * 16; while (f0 < 1800) f0 *= 2; while (f0 > 3600) f0 /= 2;
      for (let k = 0; k < notes; k++) {
        const dur = 0.07 + r() * 0.09, f1 = f0 * (1 + (r() - 0.4) * 0.5), f2 = f1 * (0.75 + r() * 0.5);
        this.ctx.cues.push({ t, mod: "place", name: "bird", op: "note", v: f1, tc: f2, dur });
        t += dur + 0.04 + r() * 0.12;
      }
    }
  };
}

export function createPlanner(opts = {}) {
  const ctx = new MockContext(opts.sampleRate ?? 48000);
  const e = new OceanMountainV3(ctx, { offline: true, seed: opts.seed ?? 1234 });
  hook(Object.getPrototypeOf(e.room), Object.getPrototypeOf(e.env.elements[0]));
  // ---- tag everything the stage, core, texture, air and place schedule ----
  const c = e.core;
  c.voices.forEach((v, i) => {
    tag(v.oscL.frequency, "core", `v${i}_fl`); tag(v.oscR.frequency, "core", `v${i}_fr`); tag(v.modOsc.frequency, "core", `v${i}_fm`);
    tag(v.modGain.gain, "core", `v${i}_dev`); tag(v.subOsc.frequency, "core", `v${i}_fs`);
    tag(v.env.gain, "core", `v${i}_env`); tag(v.envR.gain, "core", `v${i}_env`);
    tag(v.enable.gain, "core", `v${i}_en`); tag(v.enableR.gain, "core", `v${i}_en`);
    tag(v.breathGain.gain, "core", `v${i}_br`); tag(v.breathGainR.gain, "core", `v${i}_br`);
  });
  c.droneOscs.forEach((o, k) => tag(o.frequency, "core", `d${k}_f`));
  tag(c.swell.gain, "core", "swell"); tag(c.presenceL.gain, "core", "pres"); tag(c.presenceR.gain, "core", "pres"); tag(c.makeup.gain, "core", "makeup");
  tag(e.coreGain.gain, "stage", "coreg"); tag(e.tilt.frequency, "stage", "tilt"); tag(e.breathGain.gain, "stage", "breath");
  tag(e.dry.gain, "stage", "dry"); tag(e.send.gain, "stage", "send"); tag(e.wet.gain, "stage", "wet"); tag(e.pre.delayTime, "stage", "pre");
  tag(e.roomGain.gain, "stage", "roomg"); tag(e.placeGain.gain, "stage", "placeg"); tag(e.headroom.gain, "master", "headroom");
  e.unison.forEach((u, i) => { tag(u.osc.frequency, "texture", `u${i}_f`); tag(u.driftAmt.gain, "texture", `u${i}_drift`); tag(u.det.offset, "texture", `u${i}_det`); tag(u.g.gain, "texture", `u${i}_g`); });
  e.airBp.forEach((bp, i) => tag(bp.frequency, "texture", `a${i}_f`));
  tag(e.air.gain, "texture", "air"); tag(e.ans.frequency, "texture", "ans_f"); tag(e.ansLp.frequency, "texture", "ans_lp"); tag(e.ansEnv.gain, "texture", "ans_env");
  tag(e.breathAir.gain, "air", "bair");
  tag(e.room.out.gain, "room", "rout"); tag(e.room.sympathy.gain, "room", "sym"); tag(e.room.flickAmt.gain, "room", "flick");
  tag(e.env.bus.gain, "place", "ebus");
  e.env.elements.forEach((el, i) => { tag(el.out.gain, "place", `e${i}_out`); tag(el.synthGain.gain, "place", `e${i}_syn`); tag(el.fieldGain.gain, "place", `e${i}_fld`); });
  // the room's modes exist already: tag them by re-running the build hook's tagging
  e.room.build(e.room.oct);
  // the room IR (web convolver) → the FDN's size and brightness
  const refresh = e.refreshRoom.bind(e);
  e.refreshRoom = (first) => { const k0 = e.roomKey; refresh(first); if (e.roomKey !== k0) { const [s, b] = e.roomKey.split("/").map(Number); ctx.emit(["stage", "rev_size"], k0 ? "tgt" : "set", ctx.currentTime, s, k0 ? 1.5 : 0); ctx.emit(["stage", "rev_bright"], k0 ? "tgt" : "set", ctx.currentTime, b, k0 ? 1.5 : 0); } };
  // every tagged param starts from where the engine left it
  const all = [];
  const walk = (o, depth) => { if (!o || typeof o !== "object" || depth > 4 || all.includes(o)) return; all.push(o); for (const k of Object.keys(o)) { const v = o[k]; if (v && v.tag && v.ctx === ctx) ctx.emit(v.tag, "set", 0, v.value, 0); else if (v && typeof v === "object" && k !== "ctx" && k !== "planned") walk(v, depth + 1); } };
  walk(e, 0);
  const api = {
    engine: e, ctx,
    setMoment(m, force) { e.setMoment(m, force); },
    // plan every breath up to time T (seconds of engine time) and return the cues, sorted, duplicates removed
    planUntil(T) { while (e.nextT < T) e.planOne(); return api.drain(); },
    drain() { return ctx.drain(); }
  };
  return api;
}

// ---- the cue queue: holds scheduled changes until their time; a cancel drops what was scheduled for that
// parameter at or after its time (as AudioParam.cancelScheduledValues does). Used by the simulator and by Max.
export class CueQueue {
  constructor() { this.q = []; this.seq = 0; }
  add(cues) {
    for (const c of cues) {
      if (c.op === "cancel") { this.q = this.q.filter(x => !(x.mod === c.mod && x.name === c.name && x.t >= c.t)); continue; }
      const last = this.q.length ? this.q[this.q.length - 1] : null;
      if (last && last.t === c.t && last.mod === c.mod && last.name === c.name && last.op === c.op && last.v === c.v && last.tc === c.tc) continue;
      this.q.push({ ...c, s: this.seq++ });
    }
    this.q.sort((a, b) => a.t - b.t || a.s - b.s);
  }
  // every cue due by time t, in order
  due(t) { let n = 0; while (n < this.q.length && this.q[n].t <= t) n++; return n ? this.q.splice(0, n) : []; }
  get next() { return this.q.length ? this.q[0].t : Infinity; }
}
