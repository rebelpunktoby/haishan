/* 風雨殿 — the temple as an instrument in space and time.
   A concept model: an eight-sided hall about 9 m across and 7 m high (1 unit ≈ 0.49 m), on a terrace between hills and sea.
   Light, shadow, weather and sound all move from the page's shared voice model (window.OMT),
   so what is seen is what is sounding. The roof is drawn as glass so the room can be read; its shadow is that of a closed roof. */
import {
  Scene, PerspectiveCamera, WebGLRenderer, Color, Fog, Group, BufferGeometry, Float32BufferAttribute, Object3D,
  LineBasicMaterial, LineSegments, MeshBasicMaterial, MeshStandardMaterial, ShaderMaterial, Mesh, InstancedMesh,
  CylinderGeometry, Plane, BoxGeometry, RingGeometry, CircleGeometry, SphereGeometry, LatheGeometry, IcosahedronGeometry, AdditiveBlending,
  DoubleSide, BackSide, Sprite, SpriteMaterial, CanvasTexture, Vector2, Vector3, MathUtils, SRGBColorSpace, ACESFilmicToneMapping,
  WebGLRenderTarget, HalfFloatType, LinearFilter, LinearMipmapLinearFilter, DepthTexture, OrthographicCamera, PlaneGeometry, DirectionalLight, HemisphereLight, PointLight, PCFShadowMap
} from 'three';

const O = window.OMT;
const host = document.getElementById('cv3');
const reduceM = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
let okGL = false; try { const c = document.createElement('canvas'); okGL = !!(c.getContext('webgl2')); } catch (e) {}
if (O && host && okGL && !reduceM) start();

function start() {
  const R = 10, H = 11, TOP = 14.4, SKY = 2.8, GY = -.7;
  const TEAL = new Color('#7fc3e8'), WARM = new Color('#dba84a'), BONE = new Color('#e8e5dc');
  const SEAS = O.SCOL.map(s => { const m = s.match(/(\d+),(\d+),(\d+)/); return new Color(`rgb(${m[1]},${m[2]},${m[3]})`); });
  const mobile = window.innerWidth <= 900, HQ = /[?&]hq\b/.test(location.search);

  const renderer = new WebGLRenderer({ canvas: host, antialias: true, alpha: false, powerPreference: 'low-power' });
  let pr = Math.min(mobile ? 1.5 : 1.75, window.devicePixelRatio || 1);
  renderer.setPixelRatio(pr);
  renderer.outputColorSpace = SRGBColorSpace; renderer.toneMapping = ACESFilmicToneMapping; renderer.toneMappingExposure = 1.05;
  renderer.shadowMap.enabled = true; renderer.shadowMap.type = PCFShadowMap; renderer.shadowMap.autoUpdate = false;
  const scene = new Scene();
  scene.fog = new Fog('#131920', 60, 230);
  const camera = new PerspectiveCamera(32, 1, .5, 420);

  /* the picture is finished like an ink wash: small patches of tone settle together, far things soften into the air,
     light spreads a little, and the colour stays inside the page's own range */
  const rt = new WebGLRenderTarget(8, 8, { type: HalfFloatType, samples: 4, generateMipmaps: true, minFilter: LinearMipmapLinearFilter, magFilter: LinearFilter });
  rt.depthTexture = new DepthTexture(8, 8);
  const inkM = new ShaderMaterial({ depthTest: false, depthWrite: false, fog: false, uniforms: { t: { value: rt.texture }, dp: { value: rt.depthTexture }, px: { value: new Vector2(1, 1) }, foc: { value: 52 }, k: { value: 1 }, nt: { value: 0 } },
    vertexShader: 'varying vec2 u;void main(){u=uv;gl_Position=vec4(position.xy,0.,1.);}',
    fragmentShader: `varying vec2 u;uniform sampler2D t,dp;uniform vec2 px;uniform float foc,k,nt;
      float h(vec2 p){p=fract(p*vec2(123.34,456.21));p+=dot(p,p+45.32);return fract(p.x*p.y);}
      float n2(vec2 p){vec2 i=floor(p),f=fract(p);f=f*f*(3.-2.*f);return mix(mix(h(i),h(i+vec2(1,0)),f.x),mix(h(i+vec2(0,1)),h(i+vec2(1,1)),f.x),f.y);}
      vec3 c1(vec3 c){c=min(c,vec3(12.));return c/(1.+c);} vec3 c2(vec3 c){return c/max(1.-c,vec3(.02));}
      void main(){
        float z=texture2D(dp,u).r,d=.5*420./(420.-z*419.5);
        float far=smoothstep(foc+8.,foc+95.,d),near=smoothstep(foc-14.,foc-34.,d);
        /* four overlapping patches; keep the calmest */
        float R=${mobile ? '2' : '3'}.;vec2 st=px*k*(1.+.9*far+.6*near);vec3 best=vec3(0.),sum=vec3(0.);float bv=1e9,ws=0.;
        for(int q=0;q<4;q++){vec2 o=vec2(q==0||q==2?-1.:0.,q<2?-1.:0.);vec3 m=vec3(0.),s=vec3(0.);float c=0.;
          for(float y=0.;y<=${mobile ? '2' : '3'}.;y++)for(float x=0.;x<=${mobile ? '2' : '3'}.;x++){vec3 a=c1(texture2D(t,u+(vec2(x,y)+o*R)*st).rgb);m+=a;s+=a*a;c++;}
          m/=c;s=abs(s/c-m*m);float v=s.r+s.g+s.b,w=1./(1e-4+v*v*9e3+v*3.);sum+=m*w;ws+=w;}
        vec3 c=sum/ws,src=c1(texture2D(t,u).rgb);c=mix(c,src,.22);
        vec3 b2=c1(textureLod(t,u,2.5).rgb),b4=c1(textureLod(t,u,4.6).rgb),b5=c1(textureLod(t,u,5.6).rgb);
        c=mix(c,b2,.5*far+.25*near);c+=max(b4*.6+b5*.5-c*.55,0.)*.26;
        /* wash: tone down the colour, tint the darks blue and the lights like paper */
        float l=dot(c,vec3(.3,.55,.15));c=mix(vec3(l),c,.84);c=mix(c*vec3(.86,1.,1.13)+vec3(.0025,.007,.012),c*vec3(1.03,1.,.95),smoothstep(.02,.45,l));
        /* fibre and pooled pigment */
        vec2 p=u/px/k;float g=n2(p*vec2(.012,.016))*.6+n2(p*.05)*.25+n2(p*vec2(.5,.09))*.15;c*=.9+.2*g;
        vec2 e=u*2.-1.;float vg=smoothstep(.55,1.5,length(e*vec2(.95,1.)));c=mix(c,vec3(.0052,.0115,.019)+c*.18,vg*.75);
        gl_FragColor=vec4(c2(c),1.);
        #include <tonemapping_fragment>
        #include <colorspace_fragment>
      }` });
  const inkS = new Scene(), inkC = new OrthographicCamera(-1, 1, 1, -1, 0, 1); { const q = new Mesh(new PlaneGeometry(2, 2), inkM); q.frustumCulled = false; inkS.add(q); }

  const add = o => { scene.add(o); return o; };
  const dot = (() => { const c = document.createElement('canvas'); c.width = c.height = 64; const x = c.getContext('2d');
    const g = x.createRadialGradient(32, 32, 0, 32, 32, 32); g.addColorStop(0, 'rgba(255,255,255,1)'); g.addColorStop(.3, 'rgba(255,255,255,.4)'); g.addColorStop(1, 'rgba(255,255,255,0)');
    x.fillStyle = g; x.fillRect(0, 0, 64, 64); const t = new CanvasTexture(c); t.colorSpace = SRGBColorSpace; return t; })();
  const glow = (c, op, fog = true) => new MeshBasicMaterial({ color: c, transparent: true, opacity: op, blending: AdditiveBlending, depthWrite: false, side: DoubleSide, fog });
  const halo = (c, w, h) => { const s = new Sprite(new SpriteMaterial({ map: dot, color: c, transparent: true, opacity: 0, blending: AdditiveBlending, depthWrite: false })); s.scale.set(w, h, 1); return s; };
  const std = (c, rough = .85, o = {}) => new MeshStandardMaterial({ color: c, roughness: rough, metalness: 0, ...o });
  const az = k => k * Math.PI / 4;                      /* face k: 0 = north, clockwise */
  const P = (a, r, y) => new Vector3(r * Math.sin(a), y, -r * Math.cos(a));
  const faceW = 2 * R * Math.sin(Math.PI / 8), apo = R * Math.cos(Math.PI / 8);
  const shade = (m, c = true, r = true) => { m.castShadow = c; m.receiveShadow = r; return m; };
  const NOISE = `
    float h21(vec2 p){p=fract(p*vec2(123.34,456.21));p+=dot(p,p+45.32);return fract(p.x*p.y);}
    float vn(vec2 p){vec2 i=floor(p),f=fract(p);f=f*f*(3.-2.*f);return mix(mix(h21(i),h21(i+vec2(1,0)),f.x),mix(h21(i+vec2(0,1)),h21(i+vec2(1,1)),f.x),f.y);}
    float fbm(vec2 p){float a=.5,s=0.;for(int i=0;i<4;i++){s+=a*vn(p);p=p*2.03+17.1;a*=.5;}return s;}`;

  /* ---- sky: one shared set of values; dome, sea and basin all read it ---- */
  const U = { sunDir: { value: new Vector3(0, 1, 0) }, sunCol: { value: new Color() }, zen: { value: new Color() }, hor: { value: new Color() },
    night: { value: 0 }, cover: { value: .3 }, time: { value: 0 }, drift: { value: new Vector2() }, sunOn: { value: 1 } };
  const dome = add(new Mesh(new SphereGeometry(300, 32, 20), new ShaderMaterial({ uniforms: U, side: BackSide, depthWrite: false, fog: false,
    vertexShader: 'varying vec3 d;void main(){d=normalize(position);gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.);}',
    fragmentShader: `varying vec3 d;uniform vec3 sunDir,sunCol,zen,hor;uniform float night,cover,time,sunOn;uniform vec2 drift;${NOISE}
      void main(){vec3 n=normalize(d);float y=max(n.y,0.);vec3 c=mix(hor,zen,pow(smoothstep(-.02,.27,y),.6));
      float s=max(dot(n,sunDir),0.);c+=sunCol*sunOn*(pow(s,6.)*.14+pow(s,60.)*.35+smoothstep(.9992,.9997,s)*5.);
      vec2 q=n.xz/(y+.16);float cl=fbm(q*1.1+drift);cl=smoothstep(.62-cover*.34,.95-cover*.2,cl)*smoothstep(.0,.16,y);
      vec3 cc=mix(hor*1.25,zen*.75,.35)+sunCol*sunOn*pow(s,4.)*.35;c=mix(c,cc,cl*.72);
      vec2 g=floor(n.xz/(y+.4)*130.);float st=step(.9965,h21(g))*h21(g+7.);c+=vec3(.75,.85,1.)*st*night*(1.-cl)*smoothstep(.02,.2,y)*(.6+.4*sin(time*1.3+st*90.));
      gl_FragColor=vec4(c,1.);
      #include <tonemapping_fragment>
      #include <colorspace_fragment>
      }` })));
  dome.renderOrder = -10; dome.frustumCulled = false;

  /* ---- land: a terrace, hills to the north, the ground falling away to the sea in the south; contour lines as on a survey ---- */
  const h2 = (x, y) => { const s = Math.sin(x * 127.1 + y * 311.7) * 43758.5453; return s - Math.floor(s); };
  const vn = (x, y) => { const i = Math.floor(x), j = Math.floor(y); let f = x - i, g = y - j; f = f * f * (3 - 2 * f); g = g * g * (3 - 2 * g);
    return MathUtils.lerp(MathUtils.lerp(h2(i, j), h2(i + 1, j), f), MathUtils.lerp(h2(i, j + 1), h2(i + 1, j + 1), f), g); };
  const fbm = (x, y) => vn(x, y) * .5 + vn(x * 2.1 + 9, y * 2.1 + 3) * .27 + vn(x * 4.3 + 5, y * 4.3 + 8) * .14 + vn(x * 8.7, y * 8.7 + 4) * .07;
  const ss = MathUtils.smoothstep;
  const landY = (x, z) => { const r = Math.hypot(x, z), out = ss(r, 17, 60), far = ss(r, 62, 175);
    const n = fbm(x * .028 + 40, z * .028 + 12), m = fbm(x * .013 + 7, z * .013 + 31), sea = ss(z + .25 * x, 16, 66);
    return GY + out * (n - .42) * 7 + far * (1 - sea) * Math.pow(m, 1.4) * 70 - sea * (5.5 + out * 9) + far * sea * ss(Math.abs(x) - z * .55, 20, 110) * m * 46; };
  { const NR = mobile ? 70 : 100, NA = mobile ? 110 : 160, p = [], ix = [];
    for (let j = 0; j <= NR; j++) { const r = .05 + 225 * Math.pow(j / NR, 1.7); for (let i = 0; i < NA; i++) { const a = i / NA * Math.PI * 2, x = r * Math.sin(a), z = -r * Math.cos(a); p.push(x, landY(x, z), z); } }
    for (let j = 0; j < NR; j++) for (let i = 0; i < NA; i++) { const a = j * NA + i, b = j * NA + (i + 1) % NA, c = a + NA, d = b + NA; ix.push(a, b, c, b, d, c); }
    const g = new BufferGeometry(); g.setAttribute('position', new Float32BufferAttribute(p, 3)); g.setIndex(ix); g.computeVertexNormals();
    const m = std('#4b5550', 1, { side: DoubleSide });
    m.onBeforeCompile = s => {
      s.vertexShader = s.vertexShader.replace('#include <common>', '#include <common>\nvarying vec3 vW;').replace('#include <begin_vertex>', '#include <begin_vertex>\nvW=position;');
      s.fragmentShader = s.fragmentShader.replace('#include <common>', `#include <common>\nvarying vec3 vW;${NOISE}`).replace('#include <color_fragment>', `#include <color_fragment>
        float gr=fbm(vW.xz*.9)*.6+vn(vW.xz*5.)*.4;diffuseColor.rgb*=.8+.3*gr;diffuseColor.rgb=mix(diffuseColor.rgb,vec3(.10,.115,.12),smoothstep(-2.,-5.5,vW.y)*.8);`)
        .replace('#include <opaque_fragment>', `float cy=vW.y/.6,fw=fwidth(cy);float ln=(1.-smoothstep(0.,1.4,abs(fract(cy-.5)-.5)/max(fw,1e-4)))*smoothstep(.5,.12,fw);
        outgoingLight+=vec3(.42,.6,.7)*ln*.13;\n#include <opaque_fragment>`); };
    add(shade(new Mesh(g, m), false, true)); }

  /* water: a flat surface shaded from the same sky */
  const waterMat = (basin) => new ShaderMaterial({ fog: false, transparent: false,
    uniforms: { ...U, fogC: { value: scene.fog.color }, rp: { value: Array.from({ length: 10 }, () => new Vector3(0, 0, -9)) }, lit: { value: new Color() }, now: { value: 0 } },
    vertexShader: 'varying vec3 w;void main(){vec4 q=modelMatrix*vec4(position,1.);w=q.xyz;gl_Position=projectionMatrix*viewMatrix*q;}',
    fragmentShader: `varying vec3 w;uniform vec3 sunDir,sunCol,zen,hor,fogC,lit;uniform float time,sunOn,now;uniform vec3 rp[10];${NOISE}
      void main(){vec3 v=normalize(cameraPosition-w);float dist=length(cameraPosition-w);vec2 g=vec2(0.);
      ${basin ? `for(int i=0;i<10;i++){float a=now-rp[i].z;if(a<0.||a>2.6)continue;vec2 q=w.xz-rp[i].xy;float l=length(q)+1e-3,f=l-a*1.25;g+=q/l*cos(f*11.)*exp(-f*f*9.)*(1.-a/2.6)*.42;}`
        : `vec2 p=w.xz;float e=.35;vec2 o1=vec2(time*.35,time*.2),o2=vec2(-time*.22,time*.3);
           float a=vn(p*.55+o1)+.5*vn(p*1.5+o2),bx=vn((p+vec2(e,0.))*.55+o1)+.5*vn((p+vec2(e,0.))*1.5+o2),bz=vn((p+vec2(0.,e))*.55+o1)+.5*vn((p+vec2(0.,e))*1.5+o2);
           g=vec2(bx-a,bz-a)/e*.32*smoothstep(220.,40.,dist)*.42;`}
      vec3 n=normalize(vec3(-g.x,1.,-g.y));vec3 r=reflect(-v,n);float fr=.03+.97*pow(1.-max(dot(n,v),0.),5.);
      vec3 sky=mix(hor,zen,pow(smoothstep(-.02,.27,max(r.y,0.)),.6));float s=max(dot(r,sunDir),0.);
      sky+=sunCol*sunOn*(pow(s,10.)*.25+pow(s,${basin ? '220.' : '420.'})*${basin ? '6.' : '9.'});
      vec3 c=mix(vec3(.012,.026,.036)+zen*.12,sky,${basin ? 'max(fr,.32)' : 'fr'});
      ${basin ? 'c+=lit*(.10+2.2*length(g));' : 'c=mix(c,fogC,smoothstep(70.,250.,dist));'}
      gl_FragColor=vec4(c,1.);
      #include <tonemapping_fragment>
      #include <colorspace_fragment>
      }` });
  const sea = add(new Mesh(new CircleGeometry(290, 48), waterMat(false))); sea.rotation.x = -Math.PI / 2; sea.position.y = -4.6;

  /* boulders and the path up from the southwest */
  const D = new Object3D();
  const inst = (geo, mat, list, parent = scene) => { const m = new InstancedMesh(geo, mat, list.length); list.forEach((q, i) => { D.position.set(q[0], q[1], q[2]); D.scale.set(q[3], q[4], q[5]); D.rotation.set(q[6] || 0, q[7] || 0, q[8] || 0, 'YXZ'); D.updateMatrix(); m.setMatrixAt(i, D.matrix); }); parent.add(shade(m)); return m; };
  const stone = std('#8b8a86', .9), floorM = std('#6d7073', .8), timber = std('#84705c', .85), bronze = std('#7c6440', .42, { metalness: .55 });
  { const L = []; for (let i = 0; i < 26; i++) { const a = h2(i, 3) * 6.28, r = 17 + h2(i, 9) * 26; if (Math.abs(Math.atan2(Math.sin(a - az(5)), Math.cos(a - az(5)))) < .3) continue; const x = r * Math.sin(a), z = -r * Math.cos(a), s = .4 + 1.5 * h2(i, 5) ** 2; L.push([x, landY(x, z) + s * .12, z, s * 1.3, s * .7, s, h2(i, 1), h2(i, 2) * 6, 0]); }
    inst(new IcosahedronGeometry(1, 1), std('#5d6260', 1, { flatShading: true }), L);
    const W = []; for (let i = 0; i < 15; i++) { const r = 12.4 + i * 1.75, a = az(5) + Math.sin(i * .35) * .05, q = P(a, r, 0); W.push([q.x, landY(q.x, q.z) + .1, q.z, 2.5 - h2(i, 4) * .5, .22, 1.25, 0, -a, 0]); }
    inst(new BoxGeometry(1, 1, 1), stone, W); }

  /* ---- the building ---- */
  const bodyStart = scene.children.length, box = new BoxGeometry(1, 1, 1);
  const octCyl = (r, h, y, m) => { const c = new Mesh(new CylinderGeometry(r, r, h, 8, 1, false, Math.PI / 8), m); c.position.y = y; return add(shade(c)); };
  octCyl(R + 1.5, .5, -.75, stone); octCyl(R + .7, .5, -.25, stone);
  const floor = add(shade(new Mesh(new CircleGeometry(R - .2, 8, Math.PI / 8), floorM), false, true)); floor.rotation.x = -Math.PI / 2; floor.position.y = .012;
  { const jl = []; for (let i = 1; i < 5; i++) { const r = 3.2 + i * 1.45; for (let k = 0; k < 8; k++) { const a = P(az(k) + Math.PI / 8, r, .022), b = P(az(k + 1) + Math.PI / 8, r, .022); jl.push(a.x, a.y, a.z, b.x, b.y, b.z); } }
    for (let k = 0; k < 16; k++) { const a = P(k * Math.PI / 8, 3.2, .022), b = P(k * Math.PI / 8, 9, .022); jl.push(a.x, a.y, a.z, b.x, b.y, b.z); }
    const g = new BufferGeometry(); g.setAttribute('position', new Float32BufferAttribute(jl, 3)); add(new LineSegments(g, new LineBasicMaterial({ color: '#000', transparent: true, opacity: .28, depthWrite: false }))); }
  /* a frame of posts, eaves, crown, rafters and purlins */
  { const L = [], beam = (a, b, w, h) => { const m = a.clone().add(b).multiplyScalar(.5), d = b.clone().sub(a), l = d.length(); L.push([m.x, m.y, m.z, w, h, l, -Math.asin(d.y / l), Math.atan2(d.x, d.z), 0]); };
    const c = (k, r, y) => P(az(k) + Math.PI / 8, r, y);
    for (let k = 0; k < 8; k++) { const q = c(k, R, H / 2); L.push([q.x, q.y, q.z, .5, H, .5, 0, -(az(k) + Math.PI / 8), 0]);
      beam(c(k, R + .15, H + .1), c(k + 1, R + .15, H + .1), .5, .55); beam(c(k, SKY, TOP), c(k + 1, SKY, TOP), .3, .5); beam(c(k, R + .9, H - .2), c(k, SKY, TOP), .3, .42);
      for (let j = 1; j < 5; j++) { const u = j / 5; beam(c(k, R + .9, H - .2).lerp(c(k + 1, R + .9, H - .2), u), c(k, SKY, TOP).lerp(c(k + 1, SKY, TOP), u), .12, .26); }
      for (let j = 1; j < 6; j++) { const u = j / 6; beam(c(k, R + .9, H - .2).lerp(c(k, SKY, TOP), u), c(k + 1, R + .9, H - .2).lerp(c(k + 1, SKY, TOP), u), .07, .09); } }
    inst(box, timber, L); }
  /* the roof: glass to the eye, closed to the sun */
  const roofG = new CylinderGeometry(SKY, R + .9, TOP - H + .2, 8, 1, true, Math.PI / 8);
  const roof = add(new Mesh(roofG, std('#86a7b8', .25, { transparent: true, opacity: .1, side: DoubleSide, depthWrite: false }))); roof.position.y = (TOP + H - .2) / 2;
  const roofS = add(new Mesh(roofG, new MeshBasicMaterial({ colorWrite: false, depthWrite: false, side: DoubleSide }))); roofS.position.copy(roof.position); roofS.castShadow = true;

  /* eight walls. Wind faces are standing fins with the chambers behind them; 坎 艮 are closed stone; 離 is cut by five slits; 坤 is the door */
  const walls = [], WH = H - .2;
  for (let k = 0; k < 8; k++) {
    const g = new Group(), c = P(az(k), apo, 0); g.position.copy(c); g.rotation.y = -az(k); add(g);
    const wind = [2, 3, 6, 7].includes(k), mat = wind ? timber.clone() : stone.clone(); mat.transparent = true; mat.emissiveIntensity = 0;
    const L = [], W = faceW - .4;
    if (wind) { const n = 23; for (let i = 0; i < n; i++) L.push([-W / 2 + (i + .5) * W / n, WH / 2, 0, .1, WH, .5]); L.push([0, .3, 0, W, .6, .4]); L.push([0, WH * .62, .1, W, .16, .2]); }
    else if (k === 4) { const gap = .2, sp = 1.22, y0 = 1.2, y1 = WH - 1.3; let x = -W / 2; for (let i = 0; i <= 5; i++) { const xe = i < 5 ? (i - 2) * sp - gap / 2 : W / 2; L.push([(x + xe) / 2, WH / 2, 0, xe - x, WH, .55]); if (i < 5) { L.push([(i - 2) * sp, y0 / 2, 0, gap, y0, .5]); L.push([(i - 2) * sp, (WH + y1) / 2, 0, gap, WH - y1, .5]); } x = xe + gap; } }
    else if (k === 5) { const dw = 2.9, dh = 5; [-1, 1].forEach(s => L.push([s * (dw / 2 + (W - dw) / 4), WH / 2, 0, (W - dw) / 2, WH, .55])); L.push([0, (WH + dh) / 2, 0, dw, WH - dh, .55]); }
    else L.push([0, WH / 2, 0, W, WH, .55]);
    const m = inst(box, mat, L, g); walls.push({ k, g, m, mat, wind, n: new Vector3(Math.sin(az(k)), 0, -Math.cos(az(k))), o: 1 });
  }
  /* sympathetic strings on the north side */
  { const p = []; for (let i = 0; i < 24; i++) { const x = -3 + i * 6 / 23; p.push(x, 1.2, 0, x, 1.2 + 7.6 - i * .16, 0); } const g = new BufferGeometry(); g.setAttribute('position', new Float32BufferAttribute(p, 3)); const s = new LineSegments(g, new LineBasicMaterial({ color: '#d9c48e', transparent: true, opacity: .4 })); s.position.set(0, 0, .8); walls[0].g.add(s); walls[0].str = s; }

  /* chambers behind the fins: one tube per colour note, length from pitch */
  const tubes = [];
  O.S.forEach((s, si) => O.VM.col[si].forEach((n, j) => {
    if (n.sh) return; const len = Math.min(WH - 2, 2000 / n.f), a = az(s.face), t = (j - 1) * 2.1;
    const m = shade(new Mesh(new CylinderGeometry(.3, .3, len, 20), bronze.clone())); m.material.emissive = SEAS[si].clone(); m.material.emissiveIntensity = 0;
    const c = P(a, apo - 1.1, 1 + len / 2); m.position.set(c.x + t * Math.cos(a), c.y, c.z + t * Math.sin(a)); add(m);
    const hl = add(halo(SEAS[si], 2.4, len * 1.7)); hl.position.copy(m.position); tubes.push({ n, g: m, hl, si });
  }));
  /* the pedal: A 110 as a sunlit and a shaded chamber, A 55 as light under the listening bench */
  const pedalTubes = [az(4), az(0)].map((a, i) => { const len = WH - 2.6, m = shade(new Mesh(new CylinderGeometry(.62, .62, len, 28), bronze.clone())); m.material.emissive = TEAL.clone(); m.material.emissiveIntensity = 0;
    m.position.copy(P(a, R * .74, len / 2 + .5)); add(m); const hl = add(halo(TEAL, 4.4, len * 1.5)); hl.position.copy(m.position); return { g: m, hl, sunlit: i === 0 }; });
  add(shade(new Mesh(new LatheGeometry([[5.2, 0], [5.2, .82], [6.05, .82], [6.05, 0]].map(q => new Vector2(q[0], q[1])), 72), std('#9a958b', .8, { side: DoubleSide }))));
  const groundRing = add(new Mesh(new RingGeometry(6.05, 7.5, 96), glow(TEAL, .2))); groundRing.rotation.x = -Math.PI / 2; groundRing.position.y = .05;
  { const q = groundRing.geometry.attributes, c = []; for (let i = 0; i < q.position.count; i++) { const v = Math.hypot(q.position.getX(i), q.position.getY(i)) < 6.5 ? 1 : 0; c.push(v, v, v); } groundRing.geometry.setAttribute('color', new Float32BufferAttribute(c, 3)); groundRing.material.vertexColors = true; }
  /* two listeners on the bench, one at the door: the scale of the room */
  { const cloth = std('#33383d', .95), v = a => a.map(q => new Vector2(q[0], q[1])), sit = new LatheGeometry(v([[.66, 0], [.66, .2], [.54, .46], [.45, .85], [.44, 1.15], [.32, 1.38], [.1, 1.46]]), 16), sta = new LatheGeometry(v([[.3, 0], [.3, .9], [.33, 1.7], [.4, 2.45], [.33, 2.68], [.1, 2.8]]), 16), hd = new SphereGeometry(.21, 14, 10), h0 = (q, y) => { const h = shade(new Mesh(hd, cloth)); h.scale.y = 1.2; h.position.set(q.x, q.y + y, q.z); add(h); };
    [[P(1.15, 5.6, .82), sit, 1.66], [P(4.9, 5.6, .82), sit, 1.66], [P(az(5) - .06, 11.6, -.5), sta, 3.0]].forEach(([q, g, y]) => { const b = shade(new Mesh(g, cloth)); b.position.copy(q); b.scale.set(1, 1, .72); b.rotation.y = -Math.atan2(q.x, -q.z); add(b); h0(q, y); }); }

  /* the chord in the air: each sounding note a band of light, height by pitch, lobes by its place in the A series */
  const yOf = f => 1.7 + Math.log(f / 55) / Math.log(16) * (H - 2.6), RING_N = 144, rings = [];
  { const ix = []; for (let i = 0; i < RING_N; i++) { const a = i * 2, b = ((i + 1) % RING_N) * 2; ix.push(a, b, a + 1, b, b + 1, a + 1); }
    const mk = (src, col, ped) => { const g = new BufferGeometry(); g.setAttribute('position', new Float32BufferAttribute(new Float32Array(RING_N * 6), 3)); g.setIndex(ix); const l = new Mesh(g, glow(col, 0)); l.frustumCulled = false; add(l); rings.push({ src, l, ped, lob: Math.max(2, Math.round(src.f / 55)), ph: Math.random() * 6 }); };
    O.VM.ped.forEach(p => mk(p, TEAL, true)); O.VM.col.forEach((arr, si) => arr.forEach(n => mk(n, SEAS[si], false))); }

  /* skywell: a basin below, nine glass bars hung at their fall heights */
  const bmat = waterMat(true), basin = add(new Mesh(new CircleGeometry(2.7, 64), bmat)); basin.rotation.x = -Math.PI / 2; basin.position.y = .06;
  add(shade(new Mesh(new LatheGeometry([[2.68, 0], [2.68, .22], [3.02, .22], [3.02, 0]].map(q => new Vector2(q[0], q[1])), 64), std('#77797a', .6, { side: DoubleSide }))));
  const GLF = [330, 440, 495, 550, 605, 660, 715, 770, 880], thr = [];
  const bars = GLF.map((f, i) => { const y = H - .4 - i * .86, len = 1.75 * 440 / f, a = i * 2 * Math.PI / 9 + .3, c = P(a, 1.6, y);
    const m = new Mesh(new BoxGeometry(.1, len, .62), new MeshStandardMaterial({ color: '#cfe6ee', roughness: .12, metalness: .1, transparent: true, opacity: .42, emissive: WARM.clone(), emissiveIntensity: .05, depthWrite: false })); m.position.copy(c); m.rotation.y = -a; add(m);
    thr.push(c.x, y + len / 2, c.z, c.x, TOP - .2, c.z); const hl = add(halo(WARM, 2.4, len * 2)); hl.position.copy(c); return { f, m, hl, hit: 0, c }; });
  { const g = new BufferGeometry(); g.setAttribute('position', new Float32BufferAttribute(thr, 3)); add(new LineSegments(g, new LineBasicMaterial({ color: BONE, transparent: true, opacity: .16, depthWrite: false }))); }
  let ripI = 0;

  /* blades of sun: the air lit between each south slit and the floor */
  const BL = 5, blp = new Float32Array(BL * 12), blc = new Float32Array(BL * 12), bladeG = new BufferGeometry();
  bladeG.setAttribute('position', new Float32BufferAttribute(blp, 3)); bladeG.setAttribute('color', new Float32BufferAttribute(blc, 3));
  blp.fill(0); { const ix = []; for (let i = 0; i < BL; i++) ix.push(i * 4, i * 4 + 1, i * 4 + 2, i * 4 + 1, i * 4 + 3, i * 4 + 2); bladeG.setIndex(ix); }
  const blade = add(new Mesh(bladeG, glow(WARM, 0))); blade.material.vertexColors = true; blade.frustumCulled = false;
  const bodyEnd = scene.children.length;

  /* rain: streaks that slant with the wind, stop at the roof, and fall through the skywell to the glass */
  const RN = mobile ? 420 : 900, rq = new Float32Array(RN * 4), rp = new Float32Array(RN * 6), rainG = new BufferGeometry();
  const reseed = (i, y) => { const a = Math.random() * 6.28, r = i < RN * .16 ? Math.random() * SKY * .9 : R * .4 + Math.sqrt(Math.random()) * 32; rq[i * 4] = r * Math.sin(a); rq[i * 4 + 1] = y; rq[i * 4 + 2] = -r * Math.cos(a); rq[i * 4 + 3] = 24 + Math.random() * 12; };
  for (let i = 0; i < RN; i++) reseed(i, Math.random() * 30);
  rainG.setAttribute('position', new Float32BufferAttribute(rp, 3)); const rpos = rainG.attributes.position.array;
  const rainM = new LineBasicMaterial({ color: '#b9d2de', transparent: true, opacity: 0, depthWrite: false }); { const l = add(new LineSegments(rainG, rainM)); l.frustumCulled = false; }

  /* wind: streamlines that part around the hall, and enter it at the face in season */
  const WN = mobile ? 70 : 140, WS = 12, wo = [], windG = new BufferGeometry();
  windG.setAttribute('position', new Float32BufferAttribute(new Float32Array(WN * WS * 6), 3)); windG.setAttribute('color', new Float32BufferAttribute(new Float32Array(WN * WS * 6), 3));
  const wseed = o => { o.lat = (Math.random() * 2 - 1) * 26; if (Math.random() < .22) o.lat = (Math.random() * 2 - 1) * faceW * .42; o.y = .4 + Math.pow(Math.random(), 1.3) * 17; o.v = .7 + Math.random() * .6; o.ph = Math.random() * 6.28; o.len = 6 + Math.random() * 10; return o; };
  for (let i = 0; i < WN; i++) { const o = wseed({}); o.u = Math.random() * 90 - 45; wo.push(o); }
  const windM = new LineBasicMaterial({ vertexColors: true, transparent: true, opacity: .5, blending: AdditiveBlending, depthWrite: false }); { const l = add(new LineSegments(windG, windM)); l.frustumCulled = false; }
  const wpos = windG.attributes.position.array, wcol = windG.attributes.color.array;

  /* light: sun with shadows, a cool sky, the room's own glow */
  const hemi = add(new HemisphereLight('#8fb0c4', '#2a2824', .6)), sun = add(new DirectionalLight('#fff', 2)); add(sun.target);
  const moon = add(new DirectionalLight('#7f9fc4', .25)); moon.position.set(-30, 40, -20);
  sun.castShadow = true; sun.shadow.mapSize.setScalar(mobile ? 1024 : 2048); { const c = sun.shadow.camera; c.left = c.bottom = -19; c.right = c.top = 19; c.near = 5; c.far = 110; } sun.shadow.radius = 5; sun.shadow.intensity = .8; sun.shadow.bias = -.0006; sun.shadow.normalBias = .04;
  const inA = add(new PointLight(TEAL, 0, 26, 1.3)), inB = add(new PointLight(WARM, 0, 24, 1.3)); inA.position.set(0, 3.2, 0); inB.position.set(0, 8.4, 0);

  /* trigram labels */
  const TRI = ['坎', '艮', '震', '巽', '離', '坤', '兌', '乾'];
  const draw = (x, t) => { x.clearRect(0, 0, 128, 128); x.font = "500 78px 'Noto Serif TC', serif"; x.textAlign = 'center'; x.textBaseline = 'middle'; x.fillStyle = '#e8e5dc'; x.fillText(t, 64, 70); };
  const labelS = new Scene(), labels = TRI.map((t, k) => { const c = document.createElement('canvas'); c.width = c.height = 128; draw(c.getContext('2d'), t); const tex = new CanvasTexture(c); tex.colorSpace = SRGBColorSpace;
    const s = new Sprite(new SpriteMaterial({ map: tex, transparent: true, opacity: .5, depthWrite: false, fog: false, toneMapped: false })); s.position.copy(P(az(k), R + 3.6, .7)); s.scale.setScalar(mobile ? 2.1 : 1.6); labelS.add(s); return { s, k, c, tex }; });
  if (document.fonts && document.fonts.ready) document.fonts.ready.then(() => labels.forEach(L => { draw(L.c.getContext('2d'), TRI[L.k]); L.tex.needsUpdate = true; }));

  /* camera: slow orbit; drag to turn; each passage leans the view toward its part */
  const VIEW = {
    top: [-.62, .3, 52], origin: [-.79, .2, 44], wall: [null, .16, 44], pedal: [null, .3, 42], seasons: [null, .34, 50],
    rain: [null, .74, 44], light: [-.35, .5, 44], silence: [null, .26, 60], listen: [null, .56, 46], method: [null, .4, 52], next: [null, .3, 54]
  };
  let camA = -.62, camE = .3, camD = 52, drag = null, lastUser = -99, spin = 0, zoom = 1;
  const full = () => document.body.classList.contains('full');
  const pts = new Map(); let pinch0 = 0, zoom0 = 1;
  host.addEventListener('wheel', e => { if (!full()) return; e.preventDefault(); zoom = MathUtils.clamp(zoom * Math.exp(e.deltaY * .0012), .4, 1.6); lastUser = performance.now() / 1000; }, { passive: false });
  host.addEventListener('pointerdown', e => { pts.set(e.pointerId, [e.clientX, e.clientY]);
    if (pts.size === 2) { const [a, b] = [...pts.values()]; pinch0 = Math.hypot(a[0] - b[0], a[1] - b[1]); zoom0 = zoom; drag = null; }
    else { drag = { x: e.clientX, y: e.clientY, a: camA, e: camE }; } host.setPointerCapture(e.pointerId); });
  host.addEventListener('pointermove', e => { if (pts.has(e.pointerId)) pts.set(e.pointerId, [e.clientX, e.clientY]);
    if (pts.size === 2 && pinch0) { const [a, b] = [...pts.values()]; zoom = MathUtils.clamp(zoom0 * pinch0 / Math.max(20, Math.hypot(a[0] - b[0], a[1] - b[1])), .4, 1.6); lastUser = performance.now() / 1000; return; }
    if (!drag) return; camA = drag.a - (e.clientX - drag.x) * .008; camE = MathUtils.clamp(drag.e + (e.clientY - drag.y) * .006, .05, 1.25); lastUser = performance.now() / 1000; });
  const end = e => { pts.delete(e.pointerId); if (pts.size < 2) pinch0 = 0; drag = null; }; host.addEventListener('pointerup', end); host.addEventListener('pointercancel', end);

  function size() {
    const r = host.getBoundingClientRect(); if (!r.width) return;
    renderer.setSize(r.width, r.height, false); { const w = Math.max(2, Math.round(r.width * pr)), h = Math.max(2, Math.round(r.height * pr)); rt.setSize(w, h); inkM.uniforms.px.value.set(1 / w, 1 / h); inkM.uniforms.k.value = Math.max(.7, pr * .85); } camera.aspect = r.width / r.height; camera.updateProjectionMatrix();
  }
  new ResizeObserver(size).observe(host); size();

  const look = new Vector3();
  host.addEventListener('webglcontextlost', e => { e.preventDefault(); document.documentElement.classList.remove('has3d'); });
  /* time: hour held from the scrubber (null = flowing), day of year eased toward the season on show */
  let lastCur = -1, curT = 0, HOLD = null, doy = 80, hourNow = 15.4, sunState = {}, SECTION = false, mapT = 0;
  const secPlane = new Plane(), secArr = [secPlane];
  /* sound map: a small canvas on the floor of the listening ring */
  const MS = 72, mc = document.createElement('canvas'); mc.width = mc.height = MS; const mx = mc.getContext('2d'), mimg = mx.createImageData(MS, MS);
  const mtex = new CanvasTexture(mc); mtex.colorSpace = SRGBColorSpace;
  const MR = R * .86;
  const mapMesh = new Mesh(new CircleGeometry(MR, 64), new MeshBasicMaterial({ map: mtex, transparent: true, opacity: .5, blending: AdditiveBlending, depthWrite: false }));
  mapMesh.rotation.x = -Math.PI / 2; mapMesh.position.y = .03; add(mapMesh);
  const srcs = () => { const L = []; tubes.forEach(T => { const l = T.n.L || 0; if (l > .01) L.push([T.g.position.x, T.g.position.z, l, SEAS[T.si]]); });
    const pl = (O.VM.ped[1].L || 0) * .6; pedalTubes.forEach(p => { if (pl > .01) L.push([p.g.position.x, p.g.position.z, pl, TEAL]); }); return L; };
  function drawMap() {
    const L = srcs(), d = mimg.data, pedal = (O.VM.ped[0].L || 0) * .12;
    for (let j = 0; j < MS; j++) for (let i = 0; i < MS; i++) {
      const x = (i / (MS - 1) * 2 - 1) * MR, z = (j / (MS - 1) * 2 - 1) * MR, o = (j * MS + i) * 4, rr = Math.hypot(x, z);
      if (rr > MR) { d[o + 3] = 0; continue; }
      let r = pedal * 142, g = pedal * 199, b = pedal * 184, a = pedal;
      for (const s of L) { const q = s[2] / (1 + ((x - s[0]) ** 2 + (z - s[1]) ** 2) / 9); r += q * s[3].r * 255; g += q * s[3].g * 255; b += q * s[3].b * 255; a += q; }
      const edge = Math.min(1, (MR - rr) / 1.5);
      d[o] = Math.min(255, r); d[o + 1] = Math.min(255, g); d[o + 2] = Math.min(255, b); d[o + 3] = Math.min(255, a * 150 * edge);
    }
    mx.putImageData(mimg, 0, 0); mtex.needsUpdate = true;
  }
  /* the section cuts only the building, never the land or the weather */
  renderer.localClippingEnabled = true;
  [...scene.children.slice(bodyStart, bodyEnd), mapMesh].forEach(b => b.traverse(o => { if (o.material) o.material.clippingPlanes = secArr; }));
  secPlane.constant = 1e6;
  window.OMT3D = { hold: h => { HOLD = h; }, hour: () => hourNow, sun: () => sunState, section: on => { SECTION = !!on; } };
  let visible = true;
  new IntersectionObserver(es => { visible = es[0].isIntersecting; }).observe(host);
  let t0 = performance.now() / 1000, prev = t0, slowN = 0, slowT = 0;
  const seen = new WeakSet(), sDir = new Vector3(), lastS = new Vector3(), camDir = new Vector3(), tmp = new Vector3(), rgb = (h) => new Color(h);
  const K = { nz: rgb('#070d18'), nh: rgb('#16243a'), dz: rgb('#2c4d68'), dh: rgb('#86a3b2'), uz: rgb('#2a3d5c'), uh: rgb('#b98463'), gz: rgb('#33434f'), gh: rgb('#5c6f79') };
  const sunHi = rgb('#fff0d8'), sunLo = rgb('#f7b88c'), warmL = new Color();

  function frame() {
    requestAnimationFrame(frame);
    if (!visible || document.hidden || host.offsetParent === null) { prev = performance.now() / 1000; return; }
    const now = performance.now() / 1000, raw = now - prev, dt = Math.min(.05, raw), t = now - t0; prev = now;
    /* if a device cannot keep up, draw fewer pixels rather than drop frames */
    if (!HQ && t > 2.5) { slowT += raw; if (++slowN === 45) { if (slowT / 45 > .03 && pr > .75) { pr = Math.max(.75, pr * .82); renderer.setPixelRatio(pr); size(); } slowN = 0; slowT = 0; } }
    const VM = O.VM, cur = O.cur(), S = O.S[cur], G = O.GU(), gw = G.w, gg = G.G, ra = O.rainArc();
    const focus = O.focus(), hi = O.hi(), ease = q => Math.min(1, dt * q);

    /* camera */
    const v = full() ? VIEW.top : (VIEW[focus] || VIEW.top), userHold = now - lastUser < (full() ? 12 : 6);
    if (!userHold && !drag) {
      spin += dt * (full() ? .02 : .03);
      let ta = v[0] === null ? az(S.face) + Math.PI + .35 + Math.sin(spin) * .5 : v[0];
      if (full() || ['top', 'listen', 'next', 'method', 'silence'].includes(focus)) ta = -.62 + Math.sin(spin * .8) * 1.1;
      if (focus === 'wall' && !full()) ta = az(S.face) + .5 + Math.sin(spin) * .3;
      const da = Math.atan2(Math.sin(ta - camA), Math.cos(ta - camA)); camA += MathUtils.clamp(da * ease(.5), -.35 * dt, .35 * dt);
      camE += (v[1] - camE) * ease(.6); camD += (v[2] - camD) * ease(.6);
    }
    look.set(0, focus === 'rain' ? 4.6 : 5.6, 0); if (!full()) zoom += (1 - zoom) * ease(.8); const cd = camD * zoom * (camera.aspect < 1 ? 1.12 : 1);
    camera.position.set(look.x + cd * Math.cos(camE) * Math.sin(camA), look.y + cd * Math.sin(camE), look.z - cd * Math.cos(camE) * Math.cos(camA));
    camera.position.y = Math.max(camera.position.y, landY(camera.position.x, camera.position.z) + 2);
    camera.lookAt(look); camDir.set(Math.sin(camA), 0, -Math.cos(camA));

    /* sun: the real path for a latitude and a date. The date follows the season on show; a day passes in two minutes
       (or the hour is held on the scrubber in full view). Elevation and bearing from the standard solar formulas. */
    if (cur !== lastCur) { lastCur = cur; curT = now; }
    const LAT = O.lat * Math.PI / 180, DOY0 = [80, 172, 266, 355];
    doy += ((DOY0[cur] + 40 * Math.min(1, (now - curT) / 40) - doy + 548) % 365 - 183) * ease(.5); doy = (doy + 365) % 365;
    const hr = HOLD !== null ? HOLD : (15.4 + t * 24 / 120) % 24; hourNow = hr;
    const decl = 23.44 * Math.PI / 180 * Math.sin(2 * Math.PI * (284 + doy) / 365), ha = (hr - 12) * 15 * Math.PI / 180;
    const sinE = Math.sin(LAT) * Math.sin(decl) + Math.cos(LAT) * Math.cos(decl) * Math.cos(ha), elev = Math.asin(sinE);
    let sa = Math.acos(MathUtils.clamp((Math.sin(decl) - Math.sin(elev) * Math.sin(LAT)) / (Math.cos(elev) * Math.cos(LAT)), -1, 1));
    if (ha > 0) sa = 2 * Math.PI - sa;
    sunState = { elev, sa, doy, hr };
    const sunOn = O.sun(), se = sinE, up = Math.max(0, se), day = ss(se, -.06, .28), dusk = Math.max(0, 1 - Math.abs(se - .02) * 5), night = ss(-se, -.02, .22);
    const rainOn = O.rain(), rlev = rainOn ? Math.max(ra, focus === 'rain' ? .6 : 0) * Math.min(1, S.rain * 1.4) : 0, wet = U.cover.value;
    sDir.copy(P(sa, Math.cos(elev), Math.sin(elev)));
    U.sunDir.value.copy(sDir); U.time.value = t % 1000; U.night.value = night; U.sunOn.value += ((sunOn ? 1 - (focus === 'light' ? .2 : .75) * rlev : .12) - U.sunOn.value) * ease(1);
    U.cover.value += ((.25 + .75 * Math.max(rlev, (gw - .4) * .5)) - U.cover.value) * ease(.5);
    U.zen.value.copy(K.nz).lerp(K.dz, day).lerp(K.uz, dusk * .7).lerp(K.gz, day * rlev * .6); U.hor.value.copy(K.nh).lerp(K.dh, day).lerp(K.uh, dusk * .55 * (sunOn ? 1 : .4)).lerp(K.gh, day * rlev * .6);
    U.sunCol.value.copy(sunLo).lerp(sunHi, ss(se, .05, .5)).multiplyScalar(ss(se, -.12, .06));
    const wa0 = az(S.face); U.drift.value.x += Math.sin(wa0) * (.004 + .02 * gw) * dt; U.drift.value.y -= Math.cos(wa0) * (.004 + .02 * gw) * dt;
    scene.fog.color.copy(U.hor.value).lerp(U.zen.value, .12); scene.fog.near = 44 - 14 * rlev; scene.fog.far = 200 - 60 * rlev;
    sun.position.copy(sDir).multiplyScalar(55); sun.color.copy(U.sunCol.value); sun.intensity = 3.1 * ss(se, 0, .12) * U.sunOn.value;
    hemi.color.copy(U.zen.value).lerp(U.hor.value, .5).lerp(BONE, .12); hemi.intensity = 1.1 + 1.7 * day + 1.1 * dusk; hemi.groundColor.set('#26231f').multiplyScalar(.4 + .8 * day); moon.intensity = 1.2 * night;
    if (lastS.distanceToSquared(sDir) > .00004) { lastS.copy(sDir); renderer.shadowMap.needsUpdate = true; }
    /* wet stone darkens and shines */
    floorM.roughness = .82 - .42 * wet; stone.roughness = .9 - .3 * wet;

    /* walls: whichever stand between the eye and the room are drawn thin */
    walls.forEach(W => { const f = W.n.dot(camDir), act = W.k === S.face, h = W.k === hi, near = act && focus === 'wall' && !full() ? 0 : ss(f, .25, .7);
      W.o += (1 - near * (W.wind ? .5 : .86) - W.o) * ease(3); W.mat.opacity = W.o; W.mat.depthWrite = W.o > .6; W.m.renderOrder = W.o > .6 ? 0 : 5;
      W.mat.emissive.copy(h ? WARM : SEAS[cur]); const e = h ? .07 : act ? .015 + .05 * gg * gw : 0; W.mat.emissiveIntensity += (e - W.mat.emissiveIntensity) * ease(3); });
    if (walls[0].str) walls[0].str.material.opacity = .16 + .5 * Math.min(1, (VM.ped[1].L || 0) * .6 + rlev * .4);

    /* tubes and pedal follow their levels */
    let mix = 0; const dark = .55 + .45 * night;
    tubes.forEach(T => { const L = Math.min(1, T.n.L || 0); mix += L; T.g.material.emissiveIntensity = .02 + .55 * L; T.hl.material.opacity = Math.min(.5, .6 * L) * dark; });
    const L1 = VM.ped[1].L || 0, L0 = VM.ped[0].L || 0, pf = focus === 'pedal' ? 1.7 : 1;
    pedalTubes.forEach(p => { const q = (p.sunlit && sunOn ? 1.2 : 1) * pf; p.g.material.emissiveIntensity = (.02 + .17 * L1) * q; p.hl.material.opacity = Math.min(.4, .2 * L1 * q) * dark; });
    groundRing.material.opacity = (.12 + .55 * L0) * pf * (1 + .06 * Math.sin(t * 1.1));
    inA.color.copy(TEAL).lerp(SEAS[cur], .45); inA.intensity += ((9 + 26 * L0 + 14 * Math.min(1.5, mix)) * (.45 + .75 * night + .3 * dusk) - inA.intensity) * ease(2);

    /* chord bands */
    rings.forEach(Rg => {
      const L = Math.min(1, (Rg.src.L || 0) * (Rg.ped ? .8 : 1.6)); Rg.l.visible = L > .01; if (!Rg.l.visible) return;
      const y0 = yOf(Rg.src.f), r0 = Rg.ped ? 4.7 : 4.1, amp = (.08 + .5 * L) * (.6 + .8 * gg), sp = t * (.25 + .06 * Rg.lob) + Rg.ph, a = Rg.l.geometry.attributes.position.array, w = Rg.ped ? .05 + .07 * L : .04 + .16 * L;
      for (let i = 0; i < RING_N; i++) { const th = i / RING_N * Math.PI * 2, b = Rg.lob * th + sp, rr = r0 + amp * Math.sin(b) * Math.sin(t * (.7 + .05 * Rg.lob) + Rg.ph), y = y0 + amp * .35 * Math.cos(b), ww = w * (.55 + .45 * Math.sin(b * .5 + t)), x = rr * Math.cos(th), z = rr * Math.sin(th), j = i * 6;
        a[j] = x; a[j + 1] = y - ww; a[j + 2] = z; a[j + 3] = x; a[j + 4] = y + ww; a[j + 5] = z; }
      Rg.l.geometry.attributes.position.needsUpdate = true; Rg.l.material.opacity = (.1 + .7 * L) * (Rg.ped && focus === 'pedal' ? 1.4 : 1) * (1 - .25 * day);
    });

    /* glass: each drop wakes its bar and rings the water below */
    bmat.uniforms.now.value = t;
    VM.strikes.forEach(s => { if (seen.has(s) || s.t > now) return; seen.add(s);
      let b = bars[0]; bars.forEach(q => { if (Math.abs(q.f - s.f) < Math.abs(b.f - s.f)) b = q; });
      b.hit = Math.max(b.hit, Math.min(1, .45 + s.gain * 6)); bmat.uniforms.rp.value[ripI++ % 10].set(b.c.x + (Math.random() - .5) * .5, b.c.z + (Math.random() - .5) * .5, t); });
    let gl = 0; bars.forEach(b => { b.hit *= Math.exp(-dt * 1.7); gl += b.hit; b.m.material.emissiveIntensity = .05 + 1.7 * b.hit; b.m.material.opacity = .4 + .4 * b.hit; b.hl.material.opacity = .75 * b.hit * dark; });
    inB.intensity += ((2 + 13 * Math.min(2.4, gl)) * (.5 + .6 * night) - inB.intensity) * ease(5);
    bmat.uniforms.lit.value.copy(inA.color).multiplyScalar(.35 * (.4 + L0)).add(warmL.copy(WARM).multiplyScalar(.16 * Math.min(2, gl)));

    /* rain */
    rainM.opacity += ((rlev > .02 ? .14 + .3 * rlev : 0) - rainM.opacity) * ease(2);
    const rn = Math.floor(RN * Math.min(1, .15 + rlev)), wx = -Math.sin(wa0) * gw * 7, wz = Math.cos(wa0) * gw * 7;
    if (rainM.opacity > .005) { for (let i = 0; i < RN; i++) { const q = i * 4, j = i * 6; if (i >= rn) { rpos[j + 1] = rpos[j + 4] = -90; continue; }
      const vy = rq[q + 3], ins = i < RN * .16, k = ins ? .12 : 1; rq[q + 1] -= vy * dt; rq[q] += wx * k * dt; rq[q + 2] += wz * k * dt; const r = Math.hypot(rq[q], rq[q + 2]);
      const fl = ins && r < SKY ? .1 : r < R + .9 ? H + (R + .9 - r) / (R + .9 - SKY) * (TOP - H) : GY; if (rq[q + 1] < fl) { reseed(i, 26 + Math.random() * 8); }
      const l = .035; rpos[j] = rq[q]; rpos[j + 1] = rq[q + 1]; rpos[j + 2] = rq[q + 2]; rpos[j + 3] = rq[q] - wx * k * l; rpos[j + 4] = rq[q + 1] + vy * l; rpos[j + 5] = rq[q + 2] - wz * k * l; }
      rainG.attributes.position.needsUpdate = true; }

    /* wind: along-stream u, cross-stream lat; the hall pushes the lines aside and up */
    const dx = -Math.sin(wa0), dz = Math.cos(wa0), px = Math.cos(wa0), pz = Math.sin(wa0), sp = 5 + 20 * gw, A2 = 128, wc = tmp.set(.55, .78, .92);
    for (let i = 0; i < WN; i++) { const o = wo[i]; o.u += dt * sp * o.v; const ent = Math.abs(o.lat) < faceW * .45 && o.y < H - 1; if (o.u > (ent ? -apo + 4 : 48)) { wseed(o); o.u = -48 - Math.random() * 6; }
      const seg = o.len * (.6 + gw) / WS; let X0, Y0, Z0, B0;
      for (let s = 0; s <= WS; s++) { const u = o.u - s * seg, fo = Math.exp(-u * u / 210), over = o.y > H ? 1 : 0; let lat = o.lat, y = o.y + Math.sin(u * .16 + o.ph) * (.15 + .5 * gg);
        if (!ent) { if (over) y += fo * 4.4; else lat = Math.sign(lat || 1) * Math.sqrt(lat * lat + A2 * fo); }
        lat += Math.sin(u * .11 + o.ph * 2) * .6; const x = dx * u + px * lat, z = dz * u + pz * lat, gy = landY(x, z) + .5; if (Math.hypot(x, z) > R + 2 && y < gy) y = gy;
        const e = Math.min(1, (48 - Math.abs(u)) / 14) * ss(Math.hypot(x - camera.position.x, y - camera.position.y, z - camera.position.z), 22, 46), b = Math.max(0, e) * Math.sin(Math.PI * Math.min(1, (s + .3) / (WS + .6))) * (ent ? 1.5 : .85);
        if (s) { const j = (i * WS + s - 1) * 6; wpos[j] = X0; wpos[j + 1] = Y0; wpos[j + 2] = Z0; wpos[j + 3] = x; wpos[j + 4] = y; wpos[j + 5] = z; wcol[j] = wc.x * B0; wcol[j + 1] = wc.y * B0; wcol[j + 2] = wc.z * B0; wcol[j + 3] = wc.x * b; wcol[j + 4] = wc.y * b; wcol[j + 5] = wc.z * b; }
        X0 = x; Y0 = y; Z0 = z; B0 = b; } }
    windG.attributes.position.needsUpdate = windG.attributes.color.needsUpdate = true; windM.opacity = (.05 + .26 * gw + .1 * gg) * (1 - .35 * day) * (focus === 'silence' ? .3 : 1);

    /* blades of sun: only while the sun stands south of the wall and high enough to clear it */
    const front = sDir.z, lit = U.sunOn.value > .2 && se > .03 && front > .06, bp = bladeG.attributes.position.array, bc = bladeG.attributes.color.array;
    if (lit) for (let i = 0; i < BL; i++) { const x = -(i - 2) * 1.22, z = apo - .2; [1.2, WH - 1.3].forEach((y, q) => { const room = (2 * apo - .6) / front, l = Math.min(y / se, room), j = (i * 4 + q) * 3, e = (i * 4 + 2 + q) * 3;
      bp[j] = x; bp[j + 1] = y; bp[j + 2] = z; bp[e] = x - sDir.x * l; bp[e + 1] = y - se * l; bp[e + 2] = z - front * l; bc[j] = bc[j + 1] = bc[j + 2] = 1; bc[e] = bc[e + 1] = bc[e + 2] = .25; }); }
    if (lit) bladeG.attributes.position.needsUpdate = bladeG.attributes.color.needsUpdate = true;
    blade.material.color.copy(U.sunCol.value); blade.material.opacity += ((lit ? .24 * Math.min(1, front * 2) * U.sunOn.value * (focus === 'light' ? 1.7 : 1) : 0) - blade.material.opacity) * ease(4);

    /* sound map: where each sounding chamber is heard on the floor of the listening ring */
    if (now - mapT > .2) { mapT = now; drawMap(); }
    mapMesh.material.opacity = (focus === 'listen' ? .95 : .4) * (O.playing() ? 1 : .4);

    /* section: in full view the near half can be cut away to look inside */
    secPlane.normal.set(-camDir.x, 0, -camDir.z); secPlane.constant = SECTION && full() ? .6 : 1e6;

    labels.forEach(L => { const act = L.k === S.face, h = L.k === hi; const back = 1 - .72 * ss(-(Math.sin(az(L.k)) * camDir.x - Math.cos(az(L.k)) * camDir.z), .1, .7); L.s.material.opacity = (h ? 1 : act ? .95 : L.k === 4 ? .75 : .55) * back;
      L.s.material.color.copy(h ? WARM : act ? TEAL : L.k === 4 ? WARM : BONE); });

    inkM.uniforms.foc.value = cd; renderer.setRenderTarget(rt); renderer.render(scene, camera); renderer.setRenderTarget(null); renderer.render(inkS, inkC); renderer.autoClear = false; renderer.render(labelS, camera); renderer.autoClear = true;
  }
  { const v0 = VIEW[O.focus()] || VIEW.top; camE = v0[1]; camD = v0[2]; if (v0[0] !== null) camA = v0[0]; else if (O.focus() !== 'top') camA = az(O.S[O.cur()].face) + Math.PI + .35; }
  host.style.opacity = '0'; host.style.transition = 'opacity 1.4s ease';
  requestAnimationFrame(() => requestAnimationFrame(() => { host.style.opacity = '1'; }));
  requestAnimationFrame(frame);
  window.OMT.has3d = true;
  document.documentElement.classList.add('has3d');
}
