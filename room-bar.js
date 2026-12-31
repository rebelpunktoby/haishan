/* One bar for every room: same height, same ratio. The hairline under it behaves like its room. */
(function(){
  var me=document.currentScript, id=me.getAttribute('data-room');
  var R={engine:['聲','Engine','#E8B676'],breath:['息','Breath','#E39AAA'],site:['殿','Site','#7FC3E8'],motion:['身','Motion','#F2906F'],now:['此','Now','#E8D47A']}[id];
  if(!R) return;
  var $=function(s,r){return (r||document).querySelector(s);};
  var el=function(t,c,h){var e=document.createElement(t);if(c)e.className=c;if(h!=null)e.innerHTML=h;return e;};
  var back=function(){var a=el('a','rb-back','←');a.href='/#omt';a.setAttribute('aria-label','Back to OMT');a.title='Back';return a;};
  var mark=function(){var a=el('a','rb-mark','<b lang="zh-Hant">'+R[0]+(id==='now'?'刻':'境')+'</b><span>'+R[1]+'</span>');a.href='#';
    a.addEventListener('click',function(e){e.preventDefault();window.scrollTo({top:0,behavior:matchMedia('(prefers-reduced-motion: reduce)').matches?'auto':'smooth'});});return a;};

  var bar, left=el('div','rb-l'), right=el('div','rb-r'), beta=el('span','rb-beta','β');
  if(id==='engine'){
    bar=$('header.mast'); var k=$('.omt-knob',bar); k.classList.add('rb-back'); left.append(k,mark()); right.append(beta,$('#langToggle',bar));
  }else if(id==='breath'){
    bar=el('header'); document.body.prepend(bar);
    var home=$('a.home'); home.classList.add('rb-back'); left.append(home,mark()); right.append($('#bLang'));
  }else if(id==='site'){
    bar=$('header > .wrap').parentNode; var b=$('.back',bar); b.classList.add('rb-back'); b.innerHTML='←';
    left.append(b,mark()); right.append(beta,$('#totop',bar),$('#lang',bar));
  }else if(id==='motion'){
    bar=$('header.site'); var k=$('.omt-knob',bar); k.classList.add('rb-back'); left.append(k,mark()); right.append(beta,$('#langBtn',bar));
  }else{
    bar=$('body > header'); left.append(back(),mark()); right.append($('#lang',bar));
  }
  bar.textContent=''; bar.classList.add('rbar','rb-'+id);
  var line=el('i','rb-line'); line.setAttribute('aria-hidden','true');
  if(id==='engine'){ for(var i=0;i<12;i++) line.append(el('u')); }
  bar.append(left,right,line);

  var light=id==='breath';
  var css=el('style');
  css.textContent=
  'header.rbar{--hue:'+R[2]+';--fg:'+(light?'#17181C':'#ECEAF4')+';--dim:'+(light?'#6B6C72':'#8F8CA8')+';--edge:'+(light?'rgba(23,24,28,.14)':'rgba(236,234,244,.14)')+';'+
   'display:flex;align-items:center;justify-content:space-between;box-sizing:border-box;height:56px;min-height:56px;margin:0;padding:0 clamp(14px,3.2vw,36px);gap:12px;width:100%;max-width:none;border:0;z-index:20}'+
  (id==='breath'?'header.rbar{position:sticky;top:0;background:color-mix(in srgb,var(--bg) 96%,transparent)}':'')+
  (id==='site'||id==='motion'?'header.rbar{position:sticky;top:0}':'')+
  (id==='now'?'header.rbar{position:sticky!important;top:0;background:color-mix(in srgb,#0E0F17 94%,transparent)}':'')+
  (id==='engine'||id==='now'?'header.rbar{position:relative;flex:none}':'')+
  '.rbar .rb-l,.rbar .rb-r{display:flex;align-items:center;gap:14px;margin:0;min-width:0}'+
  '.rbar .rb-back,.rbar .rb-r button{position:static!important;display:inline-flex;align-items:center;justify-content:center;box-sizing:border-box;width:32px;height:32px;min-width:32px;min-height:0;margin:0;padding:0;border-radius:50%;border:1px solid var(--edge);background:transparent;color:var(--fg);font:400 13px/1 "Sometype Mono",ui-monospace,monospace;letter-spacing:0;text-decoration:none;text-transform:none;cursor:pointer;flex:none}'+
  '.rbar .rb-r button[hidden],.rbar #totop:not(.show):not(.on){display:none}'+
  '.rbar .rb-back:hover,.rbar .rb-r button:hover{border-color:var(--hue);color:var(--fg)}'+
  '.rbar .rb-mark{display:flex;align-items:baseline;gap:10px;text-decoration:none;color:var(--fg);white-space:nowrap;margin:0}'+
  '.rbar .rb-mark b{font:400 17px/1 "Noto Serif TC","Songti TC",serif;letter-spacing:.2em;color:'+(light?'color-mix(in srgb,var(--hue) 55%,#17181C)':'var(--hue)')+'}'+
  '.rbar .rb-mark span{font:300 15px/1 Fraunces,Georgia,serif;letter-spacing:.02em;color:var(--fg);text-transform:none}'+
  '.rbar .rb-beta{font:400 11px/1 "Sometype Mono",monospace;color:var(--dim)}'+
  '.rbar .rb-line{position:absolute;left:0;right:0;bottom:0;height:1px;background:var(--edge);display:block;pointer-events:none}'+
  /* engine: twelve 時辰 · breath: in 4, out 6 · site: a row of brackets · motion: a body crossing · now: four hues */
  '.rb-engine .rb-line{display:flex;justify-content:space-between;align-items:flex-end;padding:0 clamp(14px,3.2vw,36px)}'+
  '.rb-engine .rb-line u{width:1px;height:5px;background:var(--edge);transition:height .8s,background .8s}.rb-engine .rb-line u.on{height:12px;background:var(--hue)}'+
  '.rb-breath .rb-line::after{content:"";position:absolute;inset:0;background:var(--hue);height:2px;top:-1px;transform-origin:left;animation:rbBreath 10s ease-in-out infinite}'+
  '@keyframes rbBreath{0%,100%{transform:scaleX(.08)}40%{transform:scaleX(1)}}'+
  '.rb-site .rb-line::after{content:"";position:absolute;left:0;right:0;top:1px;height:5px;opacity:.45;background:repeating-linear-gradient(90deg,var(--hue) 0 1px,transparent 1px 9px,var(--hue) 9px 10px,transparent 10px 56px)}'+
  '.rb-motion .rb-line::after{content:"";position:absolute;top:-2px;width:5px;height:5px;border-radius:50%;background:var(--hue);animation:rbWalk 26s ease-in-out infinite alternate}'+
  '@keyframes rbWalk{0%{left:3%}22%{left:31%}38%{left:24%}64%{left:70%}80%{left:58%}100%{left:96%}}'+
  '.rb-now .rb-line{background:linear-gradient(90deg,transparent,#E8B676 18%,#E39AAA 40%,#7FC3E8 62%,#F2906F 82%,transparent);opacity:.6}'+
  '@media(prefers-reduced-motion:reduce){.rb-line::after{animation:none!important}}'+
  /* one title ratio across the rooms */
  ({breath:'header.pg h1{font-size:clamp(36px,4vw,54px)}header.pg{padding-top:clamp(28px,5vh,56px)!important}',
    site:'.hero .han,.han{font-size:clamp(40px,4.4vw,58px)!important}',
    motion:'.intro .han{font-size:clamp(40px,4.4vw,58px)!important}',
    now:'main h1,h1{font-size:clamp(2.6rem,1.6rem + 3.2vw,4.4rem)!important}',
    engine:'.veil-line .flow>span:nth-child(1){font-size:clamp(2.2rem,1.6rem + 2vw,3.4rem)!important}.veil-line .flow>span:nth-child(3){font-size:clamp(.8rem,.72rem + .35vw,1rem)!important}'}[id]);
  document.head.append(css);

  if(id==='engine'){
    var ZHI='子丑寅卯辰巳午未申酉戌亥', hour=document.getElementById('moHour'), ticks=line.children;
    var lit=function(){var i=ZHI.indexOf((hour&&hour.textContent||'').charAt(0));if(i<0)i=Math.floor(((new Date().getHours()+1)%24)/2);for(var k=0;k<12;k++)ticks[k].classList.toggle('on',k===i);};
    lit(); if(hour) new MutationObserver(lit).observe(hour,{childList:true,characterData:true,subtree:true});
  }
})();
