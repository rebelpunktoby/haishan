# Run the codebox code as JavaScript, offline, to check stability and levels, and write a WAV to listen to.
import re
src=open('temple.codebox.txt').read()
params=re.findall(r'@param\(\{[^}]*\}\)\s*(\w+)\s*=\s*([-\d.]+);',src)
states=re.findall(r'@state\s+(\w+)\s*=\s*([-\d.]+);',src)
body=re.sub(r'@param\([^\n]*\n','',src); body=re.sub(r'@state[^\n]*\n','',body)
funcs=re.findall(r'function [^\n]*\n',body); body=re.sub(r'function [^\n]*\n','',body)
body=body.replace('samplerate()','SR')
js='const SR=48000;let '+', '.join(f'{n}={v}' for n,v in params)+';\nlet '+', '.join(f'{n}={v}' for n,v in states)+';\n'
js+='const {sin,cos,exp,pow,floor,tanh,log2}=Math;\n'+''.join(funcs)+'let out1=0,out2=0;\nfunction tick(){\n'+body+'\n}\n'
js+='''
const dur=56,N=SR*dur,L=new Float32Array(N),R=new Float32Array(N);let pk=0,sq=0,nan=0;const sec=[0,6,24,42,56],ss=[0,0,0,0],sn=[0,0,0,0];
for(let i=0;i<N;i++){const t=i/SR;
 // 0-6 still and dry; 6-24 wind rises 0->34 km/h with gusts (winter face); 24-42 rain rises to 16 mm/h at 24 km/h; 42-56 a 46 km/h storm, shutters close
 const gt=Math.max(0,Math.sin(2*Math.PI*t/5.3))**3;
 if(t<6){wind=0;gust=0;rain=0;}else if(t<24){wind=34*(t-6)/18;gust=gt;rain=0;}else if(t<42){wind=24;gust=gt*0.7;rain=Math.min(16,(t-24)*1.2);}else{wind=46;gust=gt;rain=6;}
 season=3; sundt=1.5; drift=0; gain=0.5;
 tick(); if(!isFinite(out1)||!isFinite(out2)){nan++;out1=out2=0;} L[i]=out1;R[i]=out2;pk=Math.max(pk,Math.abs(out1),Math.abs(out2));sq+=out1*out1;
 for(let k=0;k<4;k++) if(t>=sec[k]&&t<sec[k+1]){ss[k]+=out1*out1;sn[k]++;}}
console.log(JSON.stringify({sections:ss.map((v,k)=>+Math.sqrt(v/sn[k]).toFixed(4))}));
console.log(JSON.stringify({peak:+pk.toFixed(3),rms:+Math.sqrt(sq/N).toFixed(4),nan}));
const fs=require('fs');const b=Buffer.alloc(44+N*4);b.write('RIFF',0);b.writeUInt32LE(36+N*4,4);b.write('WAVEfmt ',8);b.writeUInt32LE(16,16);b.writeUInt16LE(1,20);b.writeUInt16LE(2,22);b.writeUInt32LE(SR,24);b.writeUInt32LE(SR*4,28);b.writeUInt16LE(4,32);b.writeUInt16LE(16,34);b.write('data',36);b.writeUInt32LE(N*4,40);
for(let i=0;i<N;i++){b.writeInt16LE(Math.round(Math.max(-1,Math.min(1,L[i]))*32767),44+i*4);b.writeInt16LE(Math.round(Math.max(-1,Math.min(1,R[i]))*32767),46+i*4);}fs.writeFileSync('temple_rnbo_preview.wav',b);
'''
open('sim.js','w').write(js)
