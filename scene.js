/* Three grounds, one structure. A fresh visit or reload draws a different one from last time;
   coming back from a room keeps the one you were in. ?scene=sea|rain|sand forces it. */
(function(){
  var ALL=['sea','rain','sand'],NAME={sea:'山海',rain:'雨',sand:'沙'},h=document.documentElement,s=null;
  function get(st,k){try{return st.getItem(k)}catch(_){return null}}
  function set(st,k,v){try{st.setItem(k,v)}catch(_){}}
  var m=/[?&]scene=(sea|rain|sand)/.exec(location.search),nav=(performance.getEntriesByType('navigation')[0]||{}).type;
  var inside=nav==='back_forward'||(nav!=='reload'&&document.referrer.indexOf(location.origin)===0);
  if(m)s=m[1];else if(inside)s=get(sessionStorage,'scene');
  if(ALL.indexOf(s)<0){var last=get(localStorage,'scene'),rest=ALL.filter(function(x){return x!==last});s=rest[Math.floor(Math.random()*rest.length)]}
  function keep(){set(sessionStorage,'scene',s);set(localStorage,'scene',s);h.setAttribute('data-scene',s)}
  keep();

  /* grounds: night, work, omt, stage, other. Everything else in a section is mixed from its ground. */
  var G={rain:['#0F1820','#1B2C40','#0F3033','#272A4E','#9FB4C0'],sand:['#1B1512','#38221D','#212E21','#4E2015','#C6B096']};
  var L={rain:[['rgba(94,146,196,.26)','rgba(160,190,214,.18)','#9CCBEB'],['rgba(70,164,170,.26)','rgba(150,190,214,.14)','#8FE3D2'],['rgba(124,128,214,.28)','rgba(150,180,230,.20)','#B9C6F4'],['rgba(214,232,240,.62)','rgba(86,128,160,.40)']],
         sand:[['rgba(200,112,84,.26)','rgba(226,170,96,.24)','#E8B48C'],['rgba(140,164,92,.22)','rgba(214,180,100,.18)','#CFDB9A'],['rgba(226,110,62,.28)','rgba(236,170,96,.24)','#F6BE8E'],['rgba(246,220,186,.62)','rgba(178,112,86,.36)']]};
  function mix(c,p){return 'color-mix(in srgb,'+c+','+'#fff '+p+'%)'}
  var css='';
  Object.keys(G).forEach(function(k){
    var g=G[k],l=L[k],R='html[data-scene="'+k+'"]';
    css+=R+'{--g-night:'+g[0]+';--g-plum:'+g[1]+';--g-pine:'+g[2]+';--g-umber:'+g[3]+';--g-paper:'+g[4]+';--ink:'+g[0]+';--ink-2:'+mix(g[0],4)+'}';
    [['#work',1,0],['#omt',2,1],['#stage',3,2]].forEach(function(x){var c=g[x[1]],q=l[x[2]];
      css+=R+' section.block'+x[0]+'{--light:'+q[0]+';--light2:'+q[1]+';--rc:'+q[2]+';--line:'+mix(c,13)+';--line-2:'+mix(c,21)+';--haze:'+mix(c,72)+';--faint:'+mix(c,54)+';--ink-2:'+mix(c,7)+'}'});
    css+=R+' section.block.other::before{background:radial-gradient(ellipse 60% 70% at 88% 12%,'+l[3][0]+',transparent 72%),radial-gradient(ellipse 70% 70% at 4% 100%,'+l[3][1]+',transparent 72%)}';
  });
  css+='html[data-scene] .interlude{background:linear-gradient(180deg,var(--g-plum) 0,color-mix(in srgb,var(--g-plum),var(--g-pine)) 48%,var(--g-pine) 100%)}';
  [['work','plum'],['omt','pine'],['stage','umber'],['contact','night'],['night','night'],['other','paper']].forEach(function(x){
    css+='html[data-scene]:not([data-scene="sea"]) body[data-room="'+x[0]+'"] header.nav.scrolled{background:color-mix(in srgb,var(--g-'+x[1]+') 95%,transparent);border-color:color-mix(in srgb,var(--g-'+x[1]+'),'+(x[0]==='other'?'#000':'#fff')+' 16%)}'});
  css+='.scene-pick{display:inline-flex;gap:.2rem;align-items:center}.scene-pick button{all:unset;cursor:pointer;padding:.35rem .55rem;font-family:var(--zh-font);font-size:.8rem;letter-spacing:.1em;color:var(--faint);opacity:.6;transition:opacity .4s}'+
    '.scene-pick button[aria-pressed="true"]{opacity:1;color:var(--haze);border-bottom:1px solid currentColor}.scene-pick button:hover,.scene-pick button:focus-visible{opacity:1}';
  var st=document.createElement('style');st.textContent=css;document.head.appendChild(st);

  /* seams: each ground has its own horizon. [into Other work, into Contact], back to front */
  var D={"rain":[["M-60 41C-17 45 113 63 200 63C287 63 373 41 460 41C547 41 633 63 720 63C807 63 893 41 980 41C1067 41 1153 63 1240 63C1327 63 1457 45 1500 41","M-60 83C-28 80 70 65 135 65C200 65 265 83 330 83C395 83 460 65 525 65C590 65 655 83 720 83C785 83 850 65 915 65C980 65 1045 83 1110 83C1175 83 1240 65 1305 65C1370 65 1468 80 1500 83","M-60 93C-34 95 44 103 96 103C148 103 200 93 252 93C304 93 356 103 408 103C460 103 512 93 564 93C616 93 668 103 720 103C772 103 824 93 876 93C928 93 980 103 1032 103C1084 103 1136 93 1188 93C1240 93 1292 103 1344 103C1396 103 1474 95 1500 93"],["M-60 57C-28 54 70 39 135 39C200 39 265 57 330 57C395 57 460 39 525 39C590 39 655 57 720 57C785 57 850 39 915 39C980 39 1045 57 1110 57C1175 57 1240 39 1305 39C1370 39 1468 54 1500 57","M-60 64C-34 67 44 80 96 80C148 80 200 64 252 64C304 64 356 80 408 80C460 80 512 64 564 64C616 64 668 80 720 80C772 80 824 64 876 64C928 64 980 80 1032 80C1084 80 1136 64 1188 64C1240 64 1292 80 1344 80C1396 80 1474 67 1500 64","M-60 102C-38 101 27 94 70 94C113 94 157 102 200 102C243 102 287 94 330 94C373 94 417 102 460 102C503 102 547 94 590 94C633 94 677 102 720 102C763 102 807 94 850 94C893 94 937 102 980 102C1023 102 1067 94 1110 94C1153 94 1197 102 1240 102C1283 102 1327 94 1370 94C1413 94 1478 101 1500 102"]],"sand":[["M-60 86C-7 75 180 27 260 22C340 17 327 45 420 54C513 63 703 80 820 74C937 68 1045 22 1120 18C1195 14 1207 42 1270 50C1333 58 1462 63 1500 66","M-60 66C-20 69 77 89 180 84C283 79 470 41 560 38C650 35 637 58 720 66C803 74 953 90 1060 88C1167 86 1287 55 1360 52C1433 49 1477 67 1500 70","M-60 104C13 99 270 75 380 74C490 73 507 92 600 96C693 100 833 103 940 100C1047 97 1147 78 1240 78C1333 78 1457 96 1500 100"],["M-60 34C-17 39 103 58 200 66C297 74 410 89 520 82C630 75 778 29 860 24C942 19 930 43 1010 52C1090 61 1258 78 1340 78C1422 78 1473 55 1500 50","M-60 84C7 78 247 50 340 48C433 46 413 63 500 70C587 77 747 95 860 92C973 89 1097 53 1180 50C1263 47 1307 70 1360 72C1413 74 1477 65 1500 64","M-60 94C-10 96 127 107 240 104C353 101 527 78 620 76C713 74 713 89 800 94C887 99 1050 105 1140 104C1230 103 1280 87 1340 86C1400 85 1473 96 1500 98"]]};
  function ready(){
    var R=[].slice.call(document.querySelectorAll('.ridge')),base=R.map(function(r){return [].map.call(r.querySelectorAll('svg'),function(v){return v.querySelector('path').getAttribute('d')})});
    function draw(){R.forEach(function(r,i){[].forEach.call(r.querySelectorAll('svg'),function(v,j){var p=v.querySelectorAll('path');
      if(s==='sea'){p[0].setAttribute('d',base[i][j]);if(p[1])p[1].setAttribute('d',base[i][j].replace(/V260H.*$/,''))}
      else{var d=D[s][i][j];p[0].setAttribute('d',d+'V260H-60Z');if(p[1])p[1].setAttribute('d',d)}})})}
    draw();
    var row=document.querySelector('.foot-row');if(!row)return;
    var box=document.createElement('span');box.className='scene-pick';box.setAttribute('role','group');box.setAttribute('aria-label','Scenery');
    ALL.forEach(function(k){var b=document.createElement('button');b.type='button';b.textContent=NAME[k];b.setAttribute('aria-pressed',k===s);
      b.onclick=function(){s=k;keep();draw();[].forEach.call(box.children,function(c,i){c.setAttribute('aria-pressed',ALL[i]===s)})};box.appendChild(b)});
    row.insertBefore(box,row.lastElementChild);
  }
  if(document.readyState==='loading')addEventListener('DOMContentLoaded',ready);else ready();
})();
