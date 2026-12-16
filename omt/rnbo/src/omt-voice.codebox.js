// OMT instrument · voice v0.3 (RNBO codebox~)
// One instrument, two drivers: parameters follow omt/rnbo/CONTRACT.md.
// Layers: bed (four world ladders, drifting and beating) · line (phrases with gestures and rests) · strike (a bell per world)
// · storm (pitched grains on Euclidean 16ths) · edge (fold). `room` sets stereo width; the hall comes after the patch.

@param({min: 0, max: 1}) energy = 0;
@param({min: 0, max: 1}) follow = 0;
@param({min: 0, max: 1}) form = 0;
@param({min: 0, max: 1}) still = 0;
@param({min: 0, max: 1}) height = 0.5;
@param({min: -1, max: 1}) pan = 0;
@param({min: 0, max: 1}) storm = 0;
@param({min: 0, max: 1}) edge = 0.4;
@param({min: 0, max: 1}) room = 0.7;
@param({min: 4, max: 200}) pulse = 80;
@param({min: 20, max: 880}) root = 55;
@param({min: 0, max: 1}) ground = 1;
@param({min: 0, max: 1}) water = 0;
@param({min: 0, max: 1}) fire = 0;
@param({min: 0, max: 1}) wind = 0;
@param({min: 0, max: 1}) level = 1;
@param({min: 0, max: 100000000}) hit = 0;
@param({min: 0, max: 1}) hitamt = 0.6;

@state seed = 12345;
@state sEn = 0;
@state sFol = 0;
@state sForm = 0;
@state sStill = 0;
@state sH = 0.5;
@state sPan = 0;
@state sStorm = 0;
@state sEdge = 0.4;
@state sRoom = 0.7;
@state sPulse = 80;
@state sRoot = 55;
@state sW0 = 1;
@state sW1 = 0;
@state sW2 = 0;
@state sW3 = 0;
@state sLvl = 0;
@state breathPh = 0;
@state lf0 = 0;
@state lf1 = 0.25;
@state lf2 = 0.5;
@state lf3 = 0.75;
@state pumpS = 1;
@state e8 = 0;
@state eStep = 0;
@state barLeft = 0;
@state durLeft = 0;
@state phLeft = 0;
@state restLeft = 0;
@state gest = 0;
@state nIdx = 0;
@state lpi = 2;
@state loc = 0;
@state cd1 = 2;
@state cd2 = -1;
@state mFirst = 2;
@state mD1 = 0;
@state mD2 = 0;
@state lnPend = 0;
@state lnJit = 0;
@state vT1 = 1;
@state vT2 = 0;
@state vT3 = 0;
@state vT4 = 0;
@state vT5 = 0;
@state vS0 = 1;
@state vS1 = 0;
@state vS2 = 0;
@state vS3 = 0;
@state vS4 = 0;
@state vS5 = 0;
@state lineF = 220;
@state lineT = 220;
@state lineEnv = 0;
@state lineAmp = 0;
@state lineDec = 0.9999;
@state lineVel = 0.7;
@state linePh = 0;
@state linePan = 0;
@state sixPh = 0;
@state sixStep = 0;
@state gEnv = 0;
@state gDec = 0.999;
@state gS = 0;
@state shPh = 0;
@state nzH = 0;
@state fcA = 800;
@state fcB = 1200;
@state sfA = 800;
@state sfB = 1200;
@state lowA = 0;
@state bandA = 0;
@state lowB = 0;
@state bandB = 0;
@state lastHit = 0;
@state bv = 0;
@state tE = 0;
@state tD = 0.99;
@state tLP = 0;
@state tPan = 0;
@state dcxL = 0;
@state dcyL = 0;
@state dcxR = 0;
@state dcyR = 0;
@state aF = 440;
@state aK = 0.1;
@state aPan = 0;
@state aR1 = 1;
@state aE1 = 0;
@state aS1 = 0;
@state aD1 = 0.999;
@state aP1 = 0;
@state aR2 = 2;
@state aE2 = 0;
@state aS2 = 0;
@state aD2 = 0.999;
@state aP2 = 0;
@state aR3 = 3;
@state aE3 = 0;
@state aS3 = 0;
@state aD3 = 0.999;
@state aP3 = 0;
@state aR4 = 4;
@state aE4 = 0;
@state aS4 = 0;
@state aD4 = 0.999;
@state aP4 = 0;
@state bF = 440;
@state bK = 0.1;
@state bPan = 0;
@state bR1 = 1;
@state bE1 = 0;
@state bS1 = 0;
@state bD1 = 0.999;
@state bP1 = 0;
@state bR2 = 2;
@state bE2 = 0;
@state bS2 = 0;
@state bD2 = 0.999;
@state bP2 = 0;
@state bR3 = 3;
@state bE3 = 0;
@state bS3 = 0;
@state bD3 = 0.999;
@state bP3 = 0;
@state bR4 = 4;
@state bE4 = 0;
@state bS4 = 0;
@state bD4 = 0.999;
@state bP4 = 0;
@state pl0_0 = 0.0;
@state pl0_1 = 0.3;
@state pl0_2 = 0.6;
@state pl0_3 = 0.9;
@state pl0_4 = 0.2;
@state pl0_5 = 0.5;
@state pl1_0 = 0.7;
@state pl1_1 = 0.0;
@state pl1_2 = 0.3;
@state pl1_3 = 0.6;
@state pl1_4 = 0.9;
@state pl1_5 = 0.2;
@state pl2_0 = 0.4;
@state pl2_1 = 0.7;
@state pl2_2 = 0.0;
@state pl2_3 = 0.3;
@state pl2_4 = 0.6;
@state pl2_5 = 0.9;
@state pl3_0 = 0.1;
@state pl3_1 = 0.4;
@state pl3_2 = 0.7;
@state pl3_3 = 0.0;
@state pl3_4 = 0.3;
@state pl3_5 = 0.6;
@state pr0_0 = 0.4;
@state pr0_1 = 0.1;
@state pr0_2 = 0.8;
@state pr0_3 = 0.5;
@state pr0_4 = 0.2;
@state pr0_5 = 0.9;
@state pr1_0 = 0.7;
@state pr1_1 = 0.4;
@state pr1_2 = 0.1;
@state pr1_3 = 0.8;
@state pr1_4 = 0.5;
@state pr1_5 = 0.2;
@state pr2_0 = 0.0;
@state pr2_1 = 0.7;
@state pr2_2 = 0.4;
@state pr2_3 = 0.1;
@state pr2_4 = 0.8;
@state pr2_5 = 0.5;
@state pr3_0 = 0.3;
@state pr3_1 = 0.0;
@state pr3_2 = 0.7;
@state pr3_3 = 0.4;
@state pr3_4 = 0.1;
@state pr3_5 = 0.8;

let sr = samplerate();
let TAU = 6.283185307179586;
// inputs (raw from the driver; all smoothing happens here, so the feel is designed in the patch)
let pEnergy = energy;
let pFollow = follow;
let pForm = form;
let pStill = still;
let pHeight = height;
let pPan = pan;
let pStorm = storm;
let pEdge = edge;
let pRoom = room;
let pPulse = pulse;
let pRoot = root;
let pW0 = ground;
let pW1 = water;
let pW2 = fire;
let pW3 = wind;
let pLevel = level;
let pHit = hit;
let pHitAmt = hitamt;
let kF = 1 - exp(-1 / (0.03 * sr));   // 30 ms: follows the body
let kS = 1 - exp(-1 / (0.4 * sr));    // 400 ms: slow things (worlds, root, level)
let kG = 1 - exp(-1 / (0.006 * sr));  // 6 ms: gates and attacks without clicks
sEn = sEn + (pEnergy - sEn) * kF;
sFol = sFol + (pFollow - sFol) * kF;
sForm = sForm + (pForm - sForm) * kS;
sStill = sStill + (pStill - sStill) * kS;
sH = sH + (pHeight - sH) * kS;
sPan = sPan + (pPan - sPan) * kS;
sStorm = sStorm + (pStorm - sStorm) * kF;
sEdge = sEdge + (pEdge - sEdge) * kS;
sRoom = sRoom + (pRoom - sRoom) * kS;
sPulse = sPulse + (pPulse - sPulse) * kS;
sRoot = sRoot + (pRoot - sRoot) * kS;
sW0 = sW0 + (pW0 - sW0) * kS;
sW1 = sW1 + (pW1 - sW1) * kS;
sW2 = sW2 + (pW2 - sW2) * kS;
sW3 = sW3 + (pW3 - sW3) * kS;
sLvl = sLvl + (pLevel - sLvl) * kS;

// the strongest world leads the line, the strikes and the storm
let dw = 0; let dv = sW0;
if (sW1 > dv) { dw = 1; dv = sW1; }
if (sW2 > dv) { dw = 2; dv = sW2; }
if (sW3 > dv) { dw = 3; dv = sW3; }
let beatSec = 60 / max(4, sPulse);
let ny = sr * 0.45;

// ---- 1 · bed: each world is a ladder of partials over the root. Every partial drifts a few cents on its own slow wave,
//      and beats against its twin in the other ear (wider with `room`). Form and energy set how many partials sound (the voicing is redrawn every few beats, in no fixed order), height moves the
//      brightness, stillness lets the partials breathe in turn. At high energy the bed leans on the eighth notes. ----
lf0 = lf0 + 0.071 / sr; if (lf0 >= 1) lf0 = lf0 - 1; let lv0 = sin(TAU * lf0);
lf1 = lf1 + 0.113 / sr; if (lf1 >= 1) lf1 = lf1 - 1; let lv1 = sin(TAU * lf1);
lf2 = lf2 + 0.167 / sr; if (lf2 >= 1) lf2 = lf2 - 1; let lv2 = sin(TAU * lf2);
lf3 = lf3 + 0.229 / sr; if (lf3 >= 1) lf3 = lf3 - 1; let lv3 = sin(TAU * lf3);
breathPh = breathPh + 0.1 / sr; if (breathPh >= 1) breathPh = breathPh - 1;
let br0 = 1 + sStill * 0.5 * sin(TAU * (breathPh - 0.0));
let br1 = 1 + sStill * 0.5 * sin(TAU * (breathPh - 0.11));
let br2 = 1 + sStill * 0.5 * sin(TAU * (breathPh - 0.22));
let br3 = 1 + sStill * 0.5 * sin(TAU * (breathPh - 0.33));
let br4 = 1 + sStill * 0.5 * sin(TAU * (breathPh - 0.44));
let br5 = 1 + sStill * 0.5 * sin(TAU * (breathPh - 0.55));
let kV = 1 - exp(-1 / (1.6 * sr));   // voicing changes cross-fade over about two seconds
vS1 = vS1 + (vT1 - vS1) * kV;
vS2 = vS2 + (vT2 - vS2) * kV;
vS3 = vS3 + (vT3 - vS3) * kV;
vS4 = vS4 + (vT4 - vS4) * kV;
vS5 = vS5 + (vT5 - vS5) * kV;
let bedLv = 0.14 + (0.75 * sFol + 0.25 * sForm) * 0.86;
let wide = 0.25 + sRoom;
let bpL = sqrt(1 - sPan * 0.45); let bpR = sqrt(1 + sPan * 0.45);
let bedL = 0; let bedR = 0;
// world 土
if (sW0 > 0.0005) {
  let f0_0 = sRoot * 1 * (1 + -0.0014 * lv0);
  pl0_0 = pl0_0 + (f0_0 - 0.0125 * wide) / sr; if (pl0_0 >= 1) pl0_0 = pl0_0 - 1;
  pr0_0 = pr0_0 + (f0_0 + 0.0125 * wide) / sr; if (pr0_0 >= 1) pr0_0 = pr0_0 - 1;
  if (f0_0 < ny) {
    let g0_0 = sW0 * 1.0 * vS0 * clamp(1 + (sH - 0.5) * -0.6, 0, 2) * br0 * (1 + -0.22 * lv1);
    bedL = bedL + sin(TAU * pl0_0) * g0_0; bedR = bedR + sin(TAU * pr0_0) * g0_0;
  }
  let f0_1 = sRoot * 2 * (1 + 0.0014 * lv1);
  pl0_1 = pl0_1 + (f0_1 - 0.26 * wide) / sr; if (pl0_1 >= 1) pl0_1 = pl0_1 - 1;
  pr0_1 = pr0_1 + (f0_1 + 0.26 * wide) / sr; if (pr0_1 >= 1) pr0_1 = pr0_1 - 1;
  if (f0_1 < ny) {
    let g0_1 = sW0 * 0.8621 * vS1 * clamp(1 + (sH - 0.5) * -0.16, 0, 2) * br1 * (1 + 0.22 * lv2);
    bedL = bedL + sin(TAU * pl0_1) * g0_1; bedR = bedR + sin(TAU * pr0_1) * g0_1;
  }
  let f0_2 = sRoot * 3 * (1 + -0.0014 * lv2);
  pl0_2 = pl0_2 + (f0_2 - 0.17 * wide) / sr; if (pl0_2 >= 1) pl0_2 = pl0_2 - 1;
  pr0_2 = pr0_2 + (f0_2 + 0.17 * wide) / sr; if (pr0_2 >= 1) pr0_2 = pr0_2 - 1;
  if (f0_2 < ny) {
    let g0_2 = sW0 * 0.7576 * vS2 * clamp(1 + (sH - 0.5) * 0.28, 0, 2) * br2 * (1 + -0.22 * lv3);
    bedL = bedL + sin(TAU * pl0_2) * g0_2; bedR = bedR + sin(TAU * pr0_2) * g0_2;
  }
  let f0_3 = sRoot * 4 * (1 + 0.0014 * lv3);
  pl0_3 = pl0_3 + (f0_3 - 0.08 * wide) / sr; if (pl0_3 >= 1) pl0_3 = pl0_3 - 1;
  pr0_3 = pr0_3 + (f0_3 + 0.08 * wide) / sr; if (pr0_3 >= 1) pr0_3 = pr0_3 - 1;
  if (f0_3 < ny) {
    let g0_3 = sW0 * 0.6757 * vS3 * clamp(1 + (sH - 0.5) * 0.72, 0, 2) * br3 * (1 + 0.22 * lv0);
    bedL = bedL + sin(TAU * pl0_3) * g0_3; bedR = bedR + sin(TAU * pr0_3) * g0_3;
  }
  let f0_4 = sRoot * 6 * (1 + -0.0014 * lv0);
  pl0_4 = pl0_4 + (f0_4 - 0.305 * wide) / sr; if (pl0_4 >= 1) pl0_4 = pl0_4 - 1;
  pr0_4 = pr0_4 + (f0_4 + 0.305 * wide) / sr; if (pr0_4 >= 1) pr0_4 = pr0_4 - 1;
  if (f0_4 < ny) {
    let g0_4 = sW0 * 0.6098 * vS4 * clamp(1 + (sH - 0.5) * 1.16, 0, 2) * br4 * (1 + -0.22 * lv1);
    bedL = bedL + sin(TAU * pl0_4) * g0_4; bedR = bedR + sin(TAU * pr0_4) * g0_4;
  }
  let f0_5 = sRoot * 5 * (1 + 0.0014 * lv1);
  pl0_5 = pl0_5 + (f0_5 - 0.215 * wide) / sr; if (pl0_5 >= 1) pl0_5 = pl0_5 - 1;
  pr0_5 = pr0_5 + (f0_5 + 0.215 * wide) / sr; if (pr0_5 >= 1) pr0_5 = pr0_5 - 1;
  if (f0_5 < ny) {
    let g0_5 = sW0 * 0.5556 * vS5 * clamp(1 + (sH - 0.5) * 1.6, 0, 2) * br5 * (1 + 0.22 * lv2);
    bedL = bedL + sin(TAU * pl0_5) * g0_5; bedR = bedR + sin(TAU * pr0_5) * g0_5;
  }
}
// world 水
if (sW1 > 0.0005) {
  let f1_0 = sRoot * 2 * (1 + 0.0014 * lv1);
  pl1_0 = pl1_0 + (f1_0 - 0.17 * wide) / sr; if (pl1_0 >= 1) pl1_0 = pl1_0 - 1;
  pr1_0 = pr1_0 + (f1_0 + 0.17 * wide) / sr; if (pr1_0 >= 1) pr1_0 = pr1_0 - 1;
  if (f1_0 < ny) {
    let g1_0 = sW1 * 1.0 * vS0 * clamp(1 + (sH - 0.5) * -0.6, 0, 2) * br0 * (1 + -0.22 * lv3);
    bedL = bedL + sin(TAU * pl1_0) * g1_0; bedR = bedR + sin(TAU * pr1_0) * g1_0;
  }
  let f1_1 = sRoot * 3 * (1 + -0.0014 * lv2);
  pl1_1 = pl1_1 + (f1_1 - 0.08 * wide) / sr; if (pl1_1 >= 1) pl1_1 = pl1_1 - 1;
  pr1_1 = pr1_1 + (f1_1 + 0.08 * wide) / sr; if (pr1_1 >= 1) pr1_1 = pr1_1 - 1;
  if (f1_1 < ny) {
    let g1_1 = sW1 * 0.8621 * vS1 * clamp(1 + (sH - 0.5) * -0.16, 0, 2) * br1 * (1 + 0.22 * lv0);
    bedL = bedL + sin(TAU * pl1_1) * g1_1; bedR = bedR + sin(TAU * pr1_1) * g1_1;
  }
  let f1_2 = sRoot * 4 * (1 + 0.0014 * lv3);
  pl1_2 = pl1_2 + (f1_2 - 0.305 * wide) / sr; if (pl1_2 >= 1) pl1_2 = pl1_2 - 1;
  pr1_2 = pr1_2 + (f1_2 + 0.305 * wide) / sr; if (pr1_2 >= 1) pr1_2 = pr1_2 - 1;
  if (f1_2 < ny) {
    let g1_2 = sW1 * 0.7576 * vS2 * clamp(1 + (sH - 0.5) * 0.28, 0, 2) * br2 * (1 + -0.22 * lv1);
    bedL = bedL + sin(TAU * pl1_2) * g1_2; bedR = bedR + sin(TAU * pr1_2) * g1_2;
  }
  let f1_3 = sRoot * 6 * (1 + -0.0014 * lv0);
  pl1_3 = pl1_3 + (f1_3 - 0.215 * wide) / sr; if (pl1_3 >= 1) pl1_3 = pl1_3 - 1;
  pr1_3 = pr1_3 + (f1_3 + 0.215 * wide) / sr; if (pr1_3 >= 1) pr1_3 = pr1_3 - 1;
  if (f1_3 < ny) {
    let g1_3 = sW1 * 0.6757 * vS3 * clamp(1 + (sH - 0.5) * 0.72, 0, 2) * br3 * (1 + 0.22 * lv2);
    bedL = bedL + sin(TAU * pl1_3) * g1_3; bedR = bedR + sin(TAU * pr1_3) * g1_3;
  }
  let f1_4 = sRoot * 5 * (1 + 0.0014 * lv1);
  pl1_4 = pl1_4 + (f1_4 - 0.125 * wide) / sr; if (pl1_4 >= 1) pl1_4 = pl1_4 - 1;
  pr1_4 = pr1_4 + (f1_4 + 0.125 * wide) / sr; if (pr1_4 >= 1) pr1_4 = pr1_4 - 1;
  if (f1_4 < ny) {
    let g1_4 = sW1 * 0.6098 * vS4 * clamp(1 + (sH - 0.5) * 1.16, 0, 2) * br4 * (1 + -0.22 * lv3);
    bedL = bedL + sin(TAU * pl1_4) * g1_4; bedR = bedR + sin(TAU * pr1_4) * g1_4;
  }
  let f1_5 = sRoot * 10 * (1 + -0.0014 * lv2);
  pl1_5 = pl1_5 + (f1_5 - 0.035 * wide) / sr; if (pl1_5 >= 1) pl1_5 = pl1_5 - 1;
  pr1_5 = pr1_5 + (f1_5 + 0.035 * wide) / sr; if (pr1_5 >= 1) pr1_5 = pr1_5 - 1;
  if (f1_5 < ny) {
    let g1_5 = sW1 * 0.5556 * vS5 * clamp(1 + (sH - 0.5) * 1.6, 0, 2) * br5 * (1 + 0.22 * lv0);
    bedL = bedL + sin(TAU * pl1_5) * g1_5; bedR = bedR + sin(TAU * pr1_5) * g1_5;
  }
}
// world 火
if (sW2 > 0.0005) {
  let f2_0 = sRoot * 4.0072 * (1 + -0.0014 * lv2);
  pl2_0 = pl2_0 + (f2_0 - 0.61 * wide) / sr; if (pl2_0 >= 1) pl2_0 = pl2_0 - 1;
  pr2_0 = pr2_0 + (f2_0 + 0.61 * wide) / sr; if (pr2_0 >= 1) pr2_0 = pr2_0 - 1;
  if (f2_0 < ny) {
    let g2_0 = sW2 * 1.0 * vS0 * clamp(1 + (sH - 0.5) * -0.6, 0, 2) * br0 * (1 + -0.22 * lv1);
    bedL = bedL + sin(TAU * pl2_0) * g2_0; bedR = bedR + sin(TAU * pr2_0) * g2_0;
  }
  let f2_1 = sRoot * 6.0161999999999995 * (1 + 0.0014 * lv3);
  pl2_1 = pl2_1 + (f2_1 - 0.43 * wide) / sr; if (pl2_1 >= 1) pl2_1 = pl2_1 - 1;
  pr2_1 = pr2_1 + (f2_1 + 0.43 * wide) / sr; if (pr2_1 >= 1) pr2_1 = pr2_1 - 1;
  if (f2_1 < ny) {
    let g2_1 = sW2 * 0.8621 * vS1 * clamp(1 + (sH - 0.5) * -0.16, 0, 2) * br1 * (1 + 0.22 * lv2);
    bedL = bedL + sin(TAU * pl2_1) * g2_1; bedR = bedR + sin(TAU * pr2_1) * g2_1;
  }
  let f2_2 = sRoot * 7.02205 * (1 + -0.0014 * lv0);
  pl2_2 = pl2_2 + (f2_2 - 0.25 * wide) / sr; if (pl2_2 >= 1) pl2_2 = pl2_2 - 1;
  pr2_2 = pr2_2 + (f2_2 + 0.25 * wide) / sr; if (pr2_2 >= 1) pr2_2 = pr2_2 - 1;
  if (f2_2 < ny) {
    let g2_2 = sW2 * 0.7576 * vS2 * clamp(1 + (sH - 0.5) * 0.28, 0, 2) * br2 * (1 + -0.22 * lv3);
    bedL = bedL + sin(TAU * pl2_2) * g2_2; bedR = bedR + sin(TAU * pr2_2) * g2_2;
  }
  let f2_3 = sRoot * 9.03645 * (1 + 0.0014 * lv1);
  pl2_3 = pl2_3 + (f2_3 - 0.07 * wide) / sr; if (pl2_3 >= 1) pl2_3 = pl2_3 - 1;
  pr2_3 = pr2_3 + (f2_3 + 0.07 * wide) / sr; if (pr2_3 >= 1) pr2_3 = pr2_3 - 1;
  if (f2_3 < ny) {
    let g2_3 = sW2 * 0.6757 * vS3 * clamp(1 + (sH - 0.5) * 0.72, 0, 2) * br3 * (1 + 0.22 * lv0);
    bedL = bedL + sin(TAU * pl2_3) * g2_3; bedR = bedR + sin(TAU * pr2_3) * g2_3;
  }
  let f2_4 = sRoot * 11.05445 * (1 + -0.0014 * lv2);
  pl2_4 = pl2_4 + (f2_4 - 0.52 * wide) / sr; if (pl2_4 >= 1) pl2_4 = pl2_4 - 1;
  pr2_4 = pr2_4 + (f2_4 + 0.52 * wide) / sr; if (pr2_4 >= 1) pr2_4 = pr2_4 - 1;
  if (f2_4 < ny) {
    let g2_4 = sW2 * 0.6098 * vS4 * clamp(1 + (sH - 0.5) * 1.16, 0, 2) * br4 * (1 + -0.22 * lv1);
    bedL = bedL + sin(TAU * pl2_4) * g2_4; bedR = bedR + sin(TAU * pr2_4) * g2_4;
  }
  let f2_5 = sRoot * 13.076049999999999 * (1 + 0.0014 * lv3);
  pl2_5 = pl2_5 + (f2_5 - 0.34 * wide) / sr; if (pl2_5 >= 1) pl2_5 = pl2_5 - 1;
  pr2_5 = pr2_5 + (f2_5 + 0.34 * wide) / sr; if (pr2_5 >= 1) pr2_5 = pr2_5 - 1;
  if (f2_5 < ny) {
    let g2_5 = sW2 * 0.5556 * vS5 * clamp(1 + (sH - 0.5) * 1.6, 0, 2) * br5 * (1 + 0.22 * lv2);
    bedL = bedL + sin(TAU * pl2_5) * g2_5; bedR = bedR + sin(TAU * pr2_5) * g2_5;
  }
}
// world 風
if (sW3 > 0.0005) {
  let f3_0 = sRoot * 16 * (1 + 0.0014 * lv3);
  pl3_0 = pl3_0 + (f3_0 - 0.125 * wide) / sr; if (pl3_0 >= 1) pl3_0 = pl3_0 - 1;
  pr3_0 = pr3_0 + (f3_0 + 0.125 * wide) / sr; if (pr3_0 >= 1) pr3_0 = pr3_0 - 1;
  if (f3_0 < ny) {
    let g3_0 = sW3 * 1.0 * vS0 * clamp(1 + (sH - 0.5) * -0.6, 0, 2) * br0 * (1 + -0.22 * lv3);
    bedL = bedL + sin(TAU * pl3_0) * g3_0; bedR = bedR + sin(TAU * pr3_0) * g3_0;
  }
  let f3_1 = sRoot * 24 * (1 + -0.0014 * lv0);
  pl3_1 = pl3_1 + (f3_1 - 0.035 * wide) / sr; if (pl3_1 >= 1) pl3_1 = pl3_1 - 1;
  pr3_1 = pr3_1 + (f3_1 + 0.035 * wide) / sr; if (pr3_1 >= 1) pr3_1 = pr3_1 - 1;
  if (f3_1 < ny) {
    let g3_1 = sW3 * 0.8621 * vS1 * clamp(1 + (sH - 0.5) * -0.16, 0, 2) * br1 * (1 + 0.22 * lv0);
    bedL = bedL + sin(TAU * pl3_1) * g3_1; bedR = bedR + sin(TAU * pr3_1) * g3_1;
  }
  let f3_2 = sRoot * 32 * (1 + 0.0014 * lv1);
  pl3_2 = pl3_2 + (f3_2 - 0.26 * wide) / sr; if (pl3_2 >= 1) pl3_2 = pl3_2 - 1;
  pr3_2 = pr3_2 + (f3_2 + 0.26 * wide) / sr; if (pr3_2 >= 1) pr3_2 = pr3_2 - 1;
  if (f3_2 < ny) {
    let g3_2 = sW3 * 0.7576 * vS2 * clamp(1 + (sH - 0.5) * 0.28, 0, 2) * br2 * (1 + -0.22 * lv1);
    bedL = bedL + sin(TAU * pl3_2) * g3_2; bedR = bedR + sin(TAU * pr3_2) * g3_2;
  }
  let f3_3 = sRoot * 40 * (1 + -0.0014 * lv2);
  pl3_3 = pl3_3 + (f3_3 - 0.17 * wide) / sr; if (pl3_3 >= 1) pl3_3 = pl3_3 - 1;
  pr3_3 = pr3_3 + (f3_3 + 0.17 * wide) / sr; if (pr3_3 >= 1) pr3_3 = pr3_3 - 1;
  if (f3_3 < ny) {
    let g3_3 = sW3 * 0.6757 * vS3 * clamp(1 + (sH - 0.5) * 0.72, 0, 2) * br3 * (1 + 0.22 * lv2);
    bedL = bedL + sin(TAU * pl3_3) * g3_3; bedR = bedR + sin(TAU * pr3_3) * g3_3;
  }
  let f3_4 = sRoot * 28 * (1 + 0.0014 * lv3);
  pl3_4 = pl3_4 + (f3_4 - 0.08 * wide) / sr; if (pl3_4 >= 1) pl3_4 = pl3_4 - 1;
  pr3_4 = pr3_4 + (f3_4 + 0.08 * wide) / sr; if (pr3_4 >= 1) pr3_4 = pr3_4 - 1;
  if (f3_4 < ny) {
    let g3_4 = sW3 * 0.6098 * vS4 * clamp(1 + (sH - 0.5) * 1.16, 0, 2) * br4 * (1 + -0.22 * lv3);
    bedL = bedL + sin(TAU * pl3_4) * g3_4; bedR = bedR + sin(TAU * pr3_4) * g3_4;
  }
  let f3_5 = sRoot * 36 * (1 + -0.0014 * lv0);
  pl3_5 = pl3_5 + (f3_5 - 0.305 * wide) / sr; if (pl3_5 >= 1) pl3_5 = pl3_5 - 1;
  pr3_5 = pr3_5 + (f3_5 + 0.305 * wide) / sr; if (pr3_5 >= 1) pr3_5 = pr3_5 - 1;
  if (f3_5 < ny) {
    let g3_5 = sW3 * 0.5556 * vS5 * clamp(1 + (sH - 0.5) * 1.6, 0, 2) * br5 * (1 + 0.22 * lv0);
    bedL = bedL + sin(TAU * pl3_5) * g3_5; bedR = bedR + sin(TAU * pr3_5) * g3_5;
  }
}
let ph8 = e8;   // eighth-note phase (advanced in the line section, one sample behind: inaudible)
let pumpD = clamp((sEn - 0.45) * 1.1, 0, 0.5);
pumpS = pumpS + ((1 - pumpD * ph8) - pumpS) * kG;
let bedG = bedLv * pumpS * 0.07;
bedL = bedL * bedG * bpL; bedR = bedR * bedG * bpR;

// ---- 2 · line: phrases, not scales. A phrase has a gesture (an interval cell, a leap that falls back, a repeated note
//      that breaks away, or an answer: the cell of the last phrase turned upside down), an uneven length and uneven note values,
//      then a rest. Pitches are partials of the leading world, so a step is a jump through the harmonic series, not a scale step,
//      folded into the register that height points at. Notes land a little behind the grid, more so when the body is slow. ----
e8 = e8 + 2 / (beatSec * sr);
if (e8 >= 1) {
  e8 = e8 - 1; eStep = (eStep + 1) % 8;
  seed = (seed * 16807) % 2147483647; let r1 = seed / 2147483647;
  seed = (seed * 16807) % 2147483647; let r2 = seed / 2147483647;
  seed = (seed * 16807) % 2147483647; let r3 = seed / 2147483647;
  seed = (seed * 16807) % 2147483647; let r4 = seed / 2147483647;
  seed = (seed * 16807) % 2147483647; let r9 = seed / 2147483647;
  // the voicing of the bed changes every few beats (longer in stillness), never in ladder order
  if (eStep % 2 == 0) { barLeft = barLeft - 1; }
  if (barLeft < 1) {
    barLeft = (2 + floor(r9 * 4)) * (1 + floor(sStill * 2));
    let dens = clamp(sForm * 1.2 + sEn * 0.5 + sStill * 0.4, 0, 1);
    seed = (seed * 16807) % 2147483647; let rv1 = seed / 2147483647;
    vT1 = 0; if (rv1 < (0.12 + 0.88 * dens) * 0.93) vT1 = 1;
    seed = (seed * 16807) % 2147483647; let rv2 = seed / 2147483647;
    vT2 = 0; if (rv2 < (0.12 + 0.88 * dens) * 0.86) vT2 = 1;
    seed = (seed * 16807) % 2147483647; let rv3 = seed / 2147483647;
    vT3 = 0; if (rv3 < (0.12 + 0.88 * dens) * 0.79) vT3 = 1;
    seed = (seed * 16807) % 2147483647; let rv4 = seed / 2147483647;
    vT4 = 0; if (rv4 < (0.12 + 0.88 * dens) * 0.72) vT4 = 1;
    seed = (seed * 16807) % 2147483647; let rv5 = seed / 2147483647;
    vT5 = 0; if (rv5 < (0.12 + 0.88 * dens) * 0.65) vT5 = 1;
  }
  if (durLeft > 0) durLeft = durLeft - 1;
  if (durLeft < 1) {
    if (phLeft > 0) {
      lnPend = 1;
    } else if (restLeft > 0) {
      restLeft = restLeft - 1;
    } else if (sEn > 0.03 && r3 < 0.5 + 0.5 * sFol) {
      gest = floor(r1 * 4); if (gest == 2 && r2 > 0.4) gest = 1; if (gest == 3 && mD1 == 0) gest = 0;
      phLeft = 2 + floor(r2 * (2 + sFol * 5)); nIdx = 0;
      if (gest == 3) { lpi = mFirst; cd1 = 0 - mD1; cd2 = 0 - mD2; }
      else {
        lpi = floor(r4 * 7);
        cd1 = 2 + floor(r2 * 3); if (r3 < 0.5) cd1 = 0 - cd1;
        cd2 = 1 + floor(r4 * 4); if (cd2 == abs(cd1)) cd2 = cd2 + 1; if (cd1 > 0) cd2 = 0 - cd2;
      }
      mFirst = lpi; mD1 = cd1; mD2 = cd2;
      lnPend = 1;
    }
  }
  if (lnPend > 0) lnJit = floor(r4 * (0.004 + 0.035 * (1 - sFol)) * sr) + 1;
}
if (lnPend > 0) { lnJit = lnJit - 1; }
if (lnPend > 0 && lnJit < 1) {
  lnPend = 0;
  seed = (seed * 16807) % 2147483647; let r10 = seed / 2147483647;
  seed = (seed * 16807) % 2147483647; let r11 = seed / 2147483647;
  seed = (seed * 16807) % 2147483647; let r12 = seed / 2147483647;
  let st = 0;
  if (nIdx > 0) {
    if (gest == 0 || gest == 3) { st = cd2; if (nIdx % 2 == 1) st = cd1; }
    if (gest == 1) { st = 0 - 1 - floor(r10 * 2); if (nIdx == 1) st = 3 + floor(r10 * 3); }
    if (gest == 2) { st = 0; if (phLeft == 1) st = cd1 * 2; }
    if (r11 < 0.1 + 0.25 * sEdge * sEn) { loc = loc + 1; if (r12 < 0.5) loc = loc - 2; }   // octave displacement
    loc = clamp(loc, -1, 1); if (r12 > 0.8) loc = loc * 0.5;
    loc = floor(loc + 0.5);
  }
  let np = 9;
  if (dw == 1) np = 9;
  if (dw == 2) np = 9;
  if (dw == 3) np = 7;
  lpi = lpi + st;
  if (lpi > np) lpi = np + np - lpi; if (lpi < 0) lpi = 0 - lpi; lpi = clamp(lpi, 0, np);
  let lh = 1;
  if (dw == 0) {
    if (lpi == 0) lh = 1; if (lpi == 1) lh = 2; if (lpi == 2) lh = 3; if (lpi == 3) lh = 4; if (lpi == 4) lh = 6; if (lpi == 5) lh = 5; if (lpi == 6) lh = 7; if (lpi == 7) lh = 9; if (lpi == 8) lh = 11; if (lpi == 9) lh = 13;
  } else if (dw == 1) {
    if (lpi == 0) lh = 2; if (lpi == 1) lh = 3; if (lpi == 2) lh = 4; if (lpi == 3) lh = 6; if (lpi == 4) lh = 5; if (lpi == 5) lh = 10; if (lpi == 6) lh = 9; if (lpi == 7) lh = 7; if (lpi == 8) lh = 14; if (lpi == 9) lh = 11;
  } else if (dw == 2) {
    if (lpi == 0) lh = 4; if (lpi == 1) lh = 6; if (lpi == 2) lh = 7; if (lpi == 3) lh = 9; if (lpi == 4) lh = 11; if (lpi == 5) lh = 13; if (lpi == 6) lh = 14; if (lpi == 7) lh = 15; if (lpi == 8) lh = 17; if (lpi == 9) lh = 19;
  } else if (dw == 3) {
    if (lpi == 0) lh = 16; if (lpi == 1) lh = 24; if (lpi == 2) lh = 32; if (lpi == 3) lh = 40; if (lpi == 4) lh = 28; if (lpi == 5) lh = 36; if (lpi == 6) lh = 44; if (lpi == 7) lh = 52;
  }
  let cR = 260 * exp(sH * 0.9); if (dw == 3) cR = cR * 1.6;   // register centre, about C4 to G4 (higher for 風); two octaves around it
  let f = sRoot * lh; if (loc > 0) f = f * 2; if (loc < 0) f = f * 0.5;
  if (f < cR * 0.5) f = f * 2; if (f < cR * 0.5) f = f * 2; if (f < cR * 0.5) f = f * 2; if (f < cR * 0.5) f = f * 2; if (f < cR * 0.5) f = f * 2; if (f < cR * 0.5) f = f * 2;
  if (f > cR * 2.3) f = f * 0.5; if (f > cR * 2.3) f = f * 0.5; if (f > cR * 2.3) f = f * 0.5; if (f > cR * 2.3) f = f * 0.5; if (f > cR * 2.3) f = f * 0.5; if (f > cR * 2.3) f = f * 0.5;
  lineT = f;
  let rd = (r10 + r12) * 0.5; let d = 1; if (rd > 0.3 + 0.4 * sFol) d = 2; if (rd > 0.7 + 0.2 * sFol) d = 3; if (rd > 0.94) d = 5;
  phLeft = phLeft - 1;
  let vel = 0.62 + 0.25 * r11; if (nIdx == 0) vel = 1;
  if (phLeft < 1) { d = d + 2; vel = 0.55; restLeft = floor(r12 * (6 - 5.5 * sFol)); }   // phrase end: longer, softer, then breathe
  durLeft = d;
  lineVel = vel * (0.45 + 0.55 * sFol);
  lineEnv = 1; lineDec = exp(-1 / ((0.1 + d * beatSec * 0.45) * sr));
  linePan = clamp(sPan * 0.6 + (r12 - 0.5) * 0.35, -1, 1);
  nIdx = nIdx + 1;
}
lineF = lineF + (lineT - lineF) * (1 - exp(-1 / (0.022 * sr)));   // a short glide
lineEnv = lineEnv * lineDec;
lineAmp = lineAmp + (lineEnv * lineVel - lineAmp) * kG;
linePh = linePh + lineF / sr; if (linePh >= 1) linePh = linePh - 1;
let lfm = (0.25 + 1.3 * sEn) * lineAmp;   // brighter when the body pushes
let lx = sin(TAU * linePh + lfm * sin(2 * TAU * linePh)) * lineAmp * 0.1 * (0.35 + 0.65 * clamp(sFol * 2.5, 0, 1)) * (1 - 0.4 * sStill);
let lineL = lx * sqrt(0.5 * (1 - linePan)); let lineR = lx * sqrt(0.5 * (1 + linePan));

// ---- 3 · strike: every change of `hit` rings one bell (two voices, so tails overlap). Each world has its own body:
//      土 low and woody · 水 soft and round · 火 short and hard · 風 long and glassy. `hitamt` sets level and brightness. ----
if (pHit != lastHit) {
  lastHit = pHit;
  seed = (seed * 16807) % 2147483647; let r5 = seed / 2147483647;
  seed = (seed * 16807) % 2147483647; let r6 = seed / 2147483647;
  let ha = clamp(pHitAmt, 0.2, 1); let hb = ha * ha;
  let sh = 4; let fl = 110; let fh = 330; let att = 0.002; let thA = 0; let thL = 0.01;
  let q1 = 1; let q2 = 2; let q3 = 3; let q4 = 4; let a2 = 0; let a3 = 0; let a4 = 0; let t1 = 1; let t2 = 1; let t3 = 1; let t4 = 1;
  if (dw == 0) {
    let si0 = floor(r5 * 3); if (si0 == 0) sh = 4; if (si0 == 1) sh = 6; if (si0 == 2) sh = 8;
    fl = 110; fh = 330; att = 0.002; thA = 0.5; thL = 0.03;
    q2 = 2.76; q3 = 5.4; q4 = 8.93; a2 = 0.45; a3 = 0.22; a4 = 0.1;
    t1 = 1.1; t2 = 0.32; t3 = 0.14; t4 = 0.07;
  } else if (dw == 1) {
    let si1 = floor(r5 * 4); if (si1 == 0) sh = 10; if (si1 == 1) sh = 12; if (si1 == 2) sh = 15; if (si1 == 3) sh = 18;
    fl = 300; fh = 900; att = 0.014; thA = 0; thL = 0.01;
    q2 = 2.0; q3 = 3.01; q4 = 4.2; a2 = 0.22; a3 = 0.08; a4 = 0.03;
    t1 = 3.6; t2 = 1.9; t3 = 1.0; t4 = 0.5;
  } else if (dw == 2) {
    let si2 = floor(r5 * 4); if (si2 == 0) sh = 14; if (si2 == 1) sh = 18; if (si2 == 2) sh = 22; if (si2 == 3) sh = 26;
    fl = 500; fh = 1500; att = 0.001; thA = 0.35; thL = 0.008;
    q2 = 2.41; q3 = 3.89; q4 = 5.63; a2 = 0.6; a3 = 0.42; a4 = 0.26;
    t1 = 0.75; t2 = 0.45; t3 = 0.3; t4 = 0.2;
  } else if (dw == 3) {
    let si3 = floor(r5 * 2); if (si3 == 0) sh = 32; if (si3 == 1) sh = 48;
    fl = 1000; fh = 3000; att = 0.004; thA = 0; thL = 0.01;
    q2 = 2.32; q3 = 4.25; q4 = 6.63; a2 = 0.34; a3 = 0.2; a4 = 0.1;
    t1 = 8.0; t2 = 5.0; t3 = 3.0; t4 = 1.8;
  }
  let bf = sRoot * sh;
  if (bf < fl) bf = bf * 2; if (bf < fl) bf = bf * 2; if (bf < fl) bf = bf * 2; if (bf < fl) bf = bf * 2; if (bf < fl) bf = bf * 2; if (bf < fl) bf = bf * 2;
  if (bf > fh) bf = bf * 0.5; if (bf > fh) bf = bf * 0.5; if (bf > fh) bf = bf * 0.5; if (bf > fh) bf = bf * 0.5; if (bf > fh) bf = bf * 0.5; if (bf > fh) bf = bf * 0.5;
  let amp = 0.2 * ha;
  let pn = clamp(sPan * 0.7 + (r6 - 0.5) * 0.5, -1, 1);
  if (bv == 0) {
    aF = bf; aK = 1 - exp(-1 / (att * sr)); aPan = pn;
    aR1 = q1; aR2 = q2; aR3 = q3; aR4 = q4;
    aE1 = amp; aE2 = amp * a2 * (0.4 + 0.6 * hb); aE3 = amp * a3 * hb; aE4 = amp * a4 * hb;
    aD1 = exp(-1 / (t1 * sr)); aD2 = exp(-1 / (t2 * sr)); aD3 = exp(-1 / (t3 * sr)); aD4 = exp(-1 / (t4 * sr));
  } else {
    bF = bf; bK = 1 - exp(-1 / (att * sr)); bPan = pn;
    bR1 = q1; bR2 = q2; bR3 = q3; bR4 = q4;
    bE1 = amp; bE2 = amp * a2 * (0.4 + 0.6 * hb); bE3 = amp * a3 * hb; bE4 = amp * a4 * hb;
    bD1 = exp(-1 / (t1 * sr)); bD2 = exp(-1 / (t2 * sr)); bD3 = exp(-1 / (t3 * sr)); bD4 = exp(-1 / (t4 * sr));
  }
  bv = 1 - bv;
  tE = thA * amp * 2; tD = exp(-1 / (thL * sr)); tPan = pn;
}
let bellL = 0; let bellR = 0;
let ax = 0;
aE1 = aE1 * aD1; aS1 = aS1 + (aE1 - aS1) * aK; aP1 = aP1 + aF * aR1 / sr; if (aP1 >= 1) aP1 = aP1 - 1;
if (aF * aR1 < ny) ax = ax + sin(TAU * aP1) * aS1;
aE2 = aE2 * aD2; aS2 = aS2 + (aE2 - aS2) * aK; aP2 = aP2 + aF * aR2 / sr; if (aP2 >= 1) aP2 = aP2 - 1;
if (aF * aR2 < ny) ax = ax + sin(TAU * aP2) * aS2;
aE3 = aE3 * aD3; aS3 = aS3 + (aE3 - aS3) * aK; aP3 = aP3 + aF * aR3 / sr; if (aP3 >= 1) aP3 = aP3 - 1;
if (aF * aR3 < ny) ax = ax + sin(TAU * aP3) * aS3;
aE4 = aE4 * aD4; aS4 = aS4 + (aE4 - aS4) * aK; aP4 = aP4 + aF * aR4 / sr; if (aP4 >= 1) aP4 = aP4 - 1;
if (aF * aR4 < ny) ax = ax + sin(TAU * aP4) * aS4;
bellL = bellL + ax * sqrt(0.5 * (1 - aPan)); bellR = bellR + ax * sqrt(0.5 * (1 + aPan));
let bx = 0;
bE1 = bE1 * bD1; bS1 = bS1 + (bE1 - bS1) * bK; bP1 = bP1 + bF * bR1 / sr; if (bP1 >= 1) bP1 = bP1 - 1;
if (bF * bR1 < ny) bx = bx + sin(TAU * bP1) * bS1;
bE2 = bE2 * bD2; bS2 = bS2 + (bE2 - bS2) * bK; bP2 = bP2 + bF * bR2 / sr; if (bP2 >= 1) bP2 = bP2 - 1;
if (bF * bR2 < ny) bx = bx + sin(TAU * bP2) * bS2;
bE3 = bE3 * bD3; bS3 = bS3 + (bE3 - bS3) * bK; bP3 = bP3 + bF * bR3 / sr; if (bP3 >= 1) bP3 = bP3 - 1;
if (bF * bR3 < ny) bx = bx + sin(TAU * bP3) * bS3;
bE4 = bE4 * bD4; bS4 = bS4 + (bE4 - bS4) * bK; bP4 = bP4 + bF * bR4 / sr; if (bP4 >= 1) bP4 = bP4 - 1;
if (bF * bR4 < ny) bx = bx + sin(TAU * bP4) * bS4;
bellL = bellL + bx * sqrt(0.5 * (1 - bPan)); bellR = bellR + bx * sqrt(0.5 * (1 + bPan));
seed = (seed * 16807) % 2147483647; let rt = seed / 2147483647;
tE = tE * tD; tLP = tLP + ((rt * 2 - 1) * tE - tLP) * 0.25;   // the mallet: a short soft thump (土, 火)
bellL = bellL + tLP * sqrt(0.5 * (1 - tPan)); bellR = bellR + tLP * sqrt(0.5 * (1 + tPan));

// ---- 4 · storm: grains of pitched noise. Each sixteenth that the even (Euclidean) pattern allows fires one grain,
//      tuned to a partial of the leading world; the pattern thins as the storm grows, so energy reads as rhythm.
//      The noise is sampled-and-held (coarser with storm and edge), then rung through two narrow filters, left and right. ----
sixPh = sixPh + 4 / (beatSec * sr);
let sg = 0.12;
if (dw == 1) sg = 0.2;
if (dw == 2) sg = 0.45;
if (dw == 3) sg = 0.15;
if (sixPh >= 1) {
  sixPh = sixPh - 1; sixStep = (sixStep + 1) % 16;
  let ek = clamp(floor(16 - (sg * 2.2 + 0.2) * sStorm * 14 + 0.5), 3, 13);
  if (floor((sixStep + 1) * ek / 16) != floor(sixStep * ek / 16)) {
    seed = (seed * 16807) % 2147483647; let r7 = seed / 2147483647;
    seed = (seed * 16807) % 2147483647; let r8 = seed / 2147483647;
    gEnv = 0.7; if (sixStep % 4 == 0) gEnv = 1;
    gDec = exp(-1 / (beatSec * 0.2 * sr));
    let ja = floor(r7 * 6); let jb = floor(r8 * 6); let ha2 = 4; let hb2 = 6;
    if (dw == 0) {
      if (ja == 0) ha2 = 1; if (ja == 1) ha2 = 2; if (ja == 2) ha2 = 3; if (ja == 3) ha2 = 4; if (ja == 4) ha2 = 6; if (ja == 5) ha2 = 5;
      if (jb == 0) hb2 = 1; if (jb == 1) hb2 = 2; if (jb == 2) hb2 = 3; if (jb == 3) hb2 = 4; if (jb == 4) hb2 = 6; if (jb == 5) hb2 = 5;
    } else if (dw == 1) {
      if (ja == 0) ha2 = 2; if (ja == 1) ha2 = 3; if (ja == 2) ha2 = 4; if (ja == 3) ha2 = 6; if (ja == 4) ha2 = 5; if (ja == 5) ha2 = 10;
      if (jb == 0) hb2 = 2; if (jb == 1) hb2 = 3; if (jb == 2) hb2 = 4; if (jb == 3) hb2 = 6; if (jb == 4) hb2 = 5; if (jb == 5) hb2 = 10;
    } else if (dw == 2) {
      if (ja == 0) ha2 = 4; if (ja == 1) ha2 = 6; if (ja == 2) ha2 = 7; if (ja == 3) ha2 = 9; if (ja == 4) ha2 = 11; if (ja == 5) ha2 = 13;
      if (jb == 0) hb2 = 4; if (jb == 1) hb2 = 6; if (jb == 2) hb2 = 7; if (jb == 3) hb2 = 9; if (jb == 4) hb2 = 11; if (jb == 5) hb2 = 13;
    } else if (dw == 3) {
      if (ja == 0) ha2 = 16; if (ja == 1) ha2 = 24; if (ja == 2) ha2 = 32; if (ja == 3) ha2 = 40; if (ja == 4) ha2 = 28; if (ja == 5) ha2 = 36;
      if (jb == 0) hb2 = 16; if (jb == 1) hb2 = 24; if (jb == 2) hb2 = 32; if (jb == 3) hb2 = 40; if (jb == 4) hb2 = 28; if (jb == 5) hb2 = 36;
    }
    let ga = sRoot * ha2; let gb = sRoot * hb2 * 1.5;
    if (ga < 420) ga = ga * 2; if (ga < 420) ga = ga * 2; if (ga < 420) ga = ga * 2; if (ga < 420) ga = ga * 2; if (ga < 420) ga = ga * 2; if (ga > 1700) ga = ga * 0.5; if (ga > 1700) ga = ga * 0.5; if (ga > 1700) ga = ga * 0.5; if (ga > 1700) ga = ga * 0.5; if (ga > 1700) ga = ga * 0.5;
    if (gb < 630) gb = gb * 2; if (gb < 630) gb = gb * 2; if (gb < 630) gb = gb * 2; if (gb < 630) gb = gb * 2; if (gb < 630) gb = gb * 2; if (gb > 2550) gb = gb * 0.5; if (gb > 2550) gb = gb * 0.5; if (gb > 2550) gb = gb * 0.5; if (gb > 2550) gb = gb * 0.5; if (gb > 2550) gb = gb * 0.5;
    fcA = ga * (0.7 + 0.8 * sH); fcB = gb * (0.7 + 0.8 * sH);
  }
}
gEnv = gEnv * gDec;
let gFloor = 1 - clamp((sStorm - 0.25) * 5, 0, 1) * 0.9;   // a low storm is a steady murmur; above 0.35 it is all rhythm
gS = gS + (max(gEnv, gFloor) - gS) * kG;
shPh = shPh + (11000 - 9000 * clamp(sStorm * 0.7 + sEdge * 0.4, 0, 1)) / sr;
if (shPh >= 1) { shPh = shPh - 1; seed = (seed * 16807) % 2147483647; nzH = seed / 1073741823.5 - 1; }
sfA = sfA + (fcA - sfA) * kG; sfB = sfB + (fcB - sfB) * kG;
let fa = 2 * sin(3.141592653589793 * min(sfA, 5500) / sr); let fb = 2 * sin(3.141592653589793 * min(sfB, 5500) / sr);
lowA = lowA + fa * bandA; bandA = bandA + fa * (nzH - lowA - 0.07 * bandA);
lowB = lowB + fb * bandB; bandB = bandB + fb * (nzH - lowB - 0.07 * bandB);
let stG = sStorm * sqrt(sStorm) * 0.085 * gS;
let stormL = (bandA * 0.85 + bandB * 0.15) * stG; let stormR = (bandB * 0.85 + bandA * 0.15) * stG;

// ---- 5 · edge: bed, line and storm fold over themselves as edge × energy rises (the bell stays clean).
//      Then `room` sets the stereo width, a 20 Hz filter removes any offset, and a soft ceiling holds peaks under −3 dBFS. ----
let bodyL = bedL + lineL + stormL; let bodyR = bedR + lineR + stormR;
let drv = sEdge * sEn;
let fk = 1 + drv * 9;
bodyL = bodyL + (sin(bodyL * fk) / fk * (1 + drv * 0.8) - bodyL) * clamp(drv * 2, 0, 1);
bodyR = bodyR + (sin(bodyR * fk) / fk * (1 + drv * 0.8) - bodyR) * clamp(drv * 2, 0, 1);
let mixL = bodyL + bellL; let mixR = bodyR + bellR;
let mid = (mixL + mixR) * 0.5; let side = (mixL - mixR) * 0.5 * (0.45 + 0.8 * sRoom);
mixL = mid + side; mixR = mid - side;
let dcR = 1 - 125.66 / sr;
dcyL = mixL - dcxL + dcR * dcyL; dcxL = mixL; dcyR = mixR - dcxR + dcR * dcyR; dcxR = mixR;
out1 = 0.7 * tanh(dcyL * sLvl * 1.4);
out2 = 0.7 * tanh(dcyR * sLvl * 1.4);
