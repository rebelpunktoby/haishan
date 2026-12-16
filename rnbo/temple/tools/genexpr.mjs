// genexpr.mjs — runs a .genexpr file outside Max, so the exact code gen~ will compile can be heard and measured here.
// It reads the subset R2's modules are written in: Param / History / Data / Delay, assignments, if/else, for,
// ternaries, and gen's built-ins. Anything else is an error, not a guess.

const BUILTINS = {
  sin: Math.sin, cos: Math.cos, tan: Math.tan, tanh: Math.tanh, asin: Math.asin, atan: Math.atan, exp: Math.exp,
  log: Math.log, log10: Math.log10, pow: Math.pow, sqrt: Math.sqrt, abs: Math.abs, floor: Math.floor, ceil: Math.ceil,
  min: Math.min, max: Math.max,
  clamp: (x, lo, hi) => (x < lo ? lo : x > hi ? hi : x),
  wrap: (x, lo, hi) => { const r = hi - lo; let y = (x - lo) % r; if (y < 0) y += r; return y + lo; },
  mix: (a, b, t) => a + (b - a) * t,
  peek: (d, i, c = 0) => { i = Math.floor(i); return i >= 0 && i < d.dim ? d.a[c * d.dim + i] : 0; },
  poke: (d, v, i, c = 0) => { i = Math.floor(i); if (i >= 0 && i < d.dim) d.a[c * d.dim + i] = v; },
};
const KEYWORDS = new Set(["if", "else", "for", "while", "return", "break", "continue"]);

class DelayLine {
  constructor(n) { this.n = n; this.a = new Float64Array(n); this.w = 0; }
  write(x) { this.a[this.w] = x; this.pending = true; }
  // read(t): the value written t samples ago (linear interpolation); t >= 1
  read(t) { t = Math.max(1, Math.min(this.n - 2, t)); const i = Math.floor(t), f = t - i, n = this.n;
    const a = this.a[(this.w - i + n * 2) % n], b = this.a[(this.w - i - 1 + n * 2) % n]; return a + (b - a) * f; }
  step() { this.w = (this.w + 1) % this.n; }
}

export function transpile(src, name = "module", probes = []) {
  const text = src.replace(/\/\/[^\n]*/g, "");
  const params = {}, hist = {}, data = {}, delays = {};
  let body = text.replace(/\b(Param|History|Data|Delay)\s+(\w+)\s*\(([^)]*)\)\s*;/g, (_, kind, id, args) => {
    const a = args.split(",").map(s => s.trim()).filter(Boolean);
    if (kind === "Param") params[id] = Number(a[0] ?? 0);
    else if (kind === "History") hist[id] = Number(a[0] ?? 0);
    else if (kind === "Data") data[id] = [Number(a[0]), Number(a[1] ?? 1)];
    else delays[id] = Number(a[0]);
    return "";
  });
  const ins = new Set(), outs = new Set();
  body = body.replace(/\bin(\d+)\b/g, (_, n) => { ins.add(+n); return `IN[${n - 1}]`; });
  body.replace(/\bout(\d+)\b/g, (_, n) => outs.add(+n));
  // locals: everything assigned that is not declared
  const locals = new Set();
  for (const m of body.matchAll(/(?<![\w.])([A-Za-z_]\w*)\s*(?:[-+*/%]?=)(?!=)/g)) {
    const id = m[1]; if (!(id in params) && !(id in hist) && !(id in data) && !(id in delays) && !KEYWORDS.has(id)) locals.add(id);
  }
  // rewrite identifiers
  body = body.replace(/(?<![\w.])([A-Za-z_]\w*)\b/g, (whole, id) => {
    if (id in params) return `P.${id}`; if (id in hist) return `H.${id}`; if (id in data) return `D.${id}`; if (id in delays) return `DL.${id}`;
    if (id === "samplerate") return "SR"; if (id === "twopi") return "TWOPI"; if (id === "halfpi") return "HALFPI"; if (id === "pi") return "PI";
    return whole;
  });
  // anything left that is neither a local, a builtin, a keyword nor a number is an unknown name
  const known = new Set([...locals, ...Object.keys(BUILTINS), ...KEYWORDS, "P", "H", "D", "DL", "IN", "SR", "TWOPI", "HALFPI", "PI", "read", "write"]);
  const unknown = new Set();
  for (const m of body.matchAll(/(?<![\w.])([A-Za-z_]\w*)\b/g)) if (!known.has(m[1])) unknown.add(m[1]);
  if (unknown.size) throw new Error(`${name}: unknown names: ${[...unknown].slice(0, 12).join(", ")}`);
  const nOut = Math.max(0, ...outs);
  const fnSrc = `"use strict"; const {${Object.keys(BUILTINS).join(",")}} = B;\n` +
    `return function tick(IN) {\nlet ${[...locals].join(", ")};\n${body}\nreturn [${[...Array.from({ length: nOut }, (_, i) => `out${i + 1}`), ...probes].join(", ")}];\n};`;
  return { params, hist, data, delays, ins: Math.max(0, ...ins), outs: nOut, fnSrc, name };
}

export function instantiate(t, sr) {
  const P = { ...t.params }, H = { ...t.hist }, D = {}, DL = {};
  for (const [id, [dim, ch]] of Object.entries(t.data)) D[id] = { dim, ch, a: new Float64Array(dim * ch) };
  for (const [id, n] of Object.entries(t.delays)) DL[id] = new DelayLine(n);
  const make = new Function("B", "P", "H", "D", "DL", "SR", "TWOPI", "HALFPI", "PI", t.fnSrc);
  const tick = make(BUILTINS, P, H, D, DL, sr, Math.PI * 2, Math.PI / 2, Math.PI);
  const dls = Object.values(DL);
  return { P, H, name: t.name, ins: t.ins, outs: t.outs, run(IN) { const o = tick(IN); for (const d of dls) d.step(); return o; } };
}
