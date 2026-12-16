// Renders a 24 s tour of the voice (still → slow → fast → storm → stop, with strikes) to a WAV. Run sim.py first.
// node omt/rnbo/tools/demo.js [out.wav] [world: ground|water|fire|wind|all]
const {tick,params}=require('./voice_sim.js'),fs=require('fs');const SR=48000,T=24,N=SR*T,buf=Buffer.alloc(44+N*4);
const out=process.argv[2]||'omt-voice-demo.wav',world=process.argv[3]||'all';
const sm=(a,b,x)=>{x=Math.min(1,Math.max(0,(x-a)/(b-a)));return x*x*(3-2*x)};let hit=0,nextHit=6,dc=0,pk=0;
for(let i=0;i<N;i++){const t=i/SR;
 const fol=t<5?0:t<10?.25+.15*Math.sin(t*2):t<18?.7+.3*Math.sin(t*5):Math.max(0,1-(t-18)/2.5);
 const storm=sm(13,15,t)*(1-sm(18,19,t));if(t>=nextHit){hit++;nextHit+=t<10?2.2:t<18?.9:99}
 const still=t<5?Math.min(1,t/3):t>21?Math.min(1,(t-21)/2):0;
 const W=world==='all'?{ground:1,water:sm(9,11,t)*.7,fire:sm(14,15,t)*.6,wind:0}:{ground:0,water:0,fire:0,wind:0,[world]:1};
 const q={energy:Math.min(1,fol*1.6+storm*.8),follow:fol,form:Math.min(1,fol*.8),still,height:.4+.4*sm(8,16,t),pan:Math.sin(t*.4)*.6,storm,edge:.5,room:.7,pulse:90,root:55,...W,level:Math.min(1,t/1.5),hit,hitamt:.8};
 const [a,b]=tick(...params.map(k=>q[k]));dc+=a+b;pk=Math.max(pk,Math.abs(a),Math.abs(b));
 buf.writeInt16LE(Math.round(a*32767),44+i*4);buf.writeInt16LE(Math.round(b*32767),46+i*4)}
const h=(o,s)=>buf.write(s,o);h(0,'RIFF');buf.writeUInt32LE(36+N*4,4);h(8,'WAVE');h(12,'fmt ');buf.writeUInt32LE(16,16);buf.writeUInt16LE(1,20);buf.writeUInt16LE(2,22);buf.writeUInt32LE(SR,24);buf.writeUInt32LE(SR*4,28);buf.writeUInt16LE(4,32);buf.writeUInt16LE(16,34);h(36,'data');buf.writeUInt32LE(N*4,40);
fs.writeFileSync(out,buf);console.log(out,'peak',(20*Math.log10(pk)).toFixed(1),'dB  DC',(dc/N/2).toExponential(1));
