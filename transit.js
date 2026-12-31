/* Between pages: the next room spreads from where you touched it; going home draws it back there.
   Loaded in <head> without defer so it is ready before the first frame. Browsers without
   cross-document view transitions (e.g. Firefox) simply navigate as before. */
(function(){
  var st=document.createElement('style');
  st.textContent='@media (prefers-reduced-motion:no-preference){'+
   '@view-transition{navigation:auto}'+
   '@property --tr{syntax:"<length>";inherits:false;initial-value:0px}'+
   '::view-transition-old(root),::view-transition-new(root){animation:none;mix-blend-mode:normal}'+
   '::view-transition-new(root){-webkit-mask-image:radial-gradient(circle at var(--tx,50%) var(--ty,50%),#000 calc(var(--tr) - 26vmax),transparent var(--tr));mask-image:radial-gradient(circle at var(--tx,50%) var(--ty,50%),#000 calc(var(--tr) - 26vmax),transparent var(--tr));animation:trOpen 1.15s cubic-bezier(.45,.05,.25,1) both}'+
   '::view-transition-old(root){animation:trDim 1.15s ease both}'+
   'html[data-tr="home"]::view-transition-old(root){z-index:2;-webkit-mask-image:radial-gradient(circle at var(--tx,50%) var(--ty,50%),#000 calc(var(--tr) - 26vmax),transparent var(--tr));mask-image:radial-gradient(circle at var(--tx,50%) var(--ty,50%),#000 calc(var(--tr) - 26vmax),transparent var(--tr));animation:trClose .9s cubic-bezier(.45,.05,.25,1) both}'+
   'html[data-tr="home"]::view-transition-new(root){-webkit-mask-image:none;mask-image:none;animation:none}'+
   '@keyframes trOpen{from{--tr:0px}to{--tr:175vmax}}'+
   '@keyframes trClose{from{--tr:175vmax}to{--tr:0px}}'+
   '@keyframes trDim{to{filter:brightness(.55) blur(3px)}}'+
  '}';
  document.head.appendChild(st);
  var KEY='tr-point';
  /* remember where the room was opened from */
  addEventListener('click',function(e){
    var a=e.target.closest&&e.target.closest('a[href]');
    if(e.target.closest&&e.target.closest('.rb-back'))try{sessionStorage.setItem('tr-tap',Date.now())}catch(_){}
    if(!a||a.target==='_blank'||a.origin!==location.origin||location.pathname!=='/'||a.pathname==='/')return;
    var r=a.getBoundingClientRect(),x=e.clientX||r.left+r.width/2,y=e.clientY||r.top+r.height/2;
    try{sessionStorage.setItem(KEY,Math.round(x)+','+Math.round(y))}catch(_){}
  },true);
  addEventListener('pagereveal',function(e){
    var vt=e.viewTransition;if(!vt)return;
    var act=window.navigation&&navigation.activation;
    /* back/forward gestures already animate on phones */
    vt.ready.catch(function(){});
    var tapped=0;try{tapped=Date.now()-sessionStorage.getItem('tr-tap')<4000;sessionStorage.removeItem('tr-tap')}catch(_){}
    if(act&&act.navigationType==='traverse'&&!tapped&&matchMedia('(pointer:coarse)').matches){vt.skipTransition();return}
    var h=document.documentElement,p=null;try{p=sessionStorage.getItem(KEY)}catch(_){}
    p=p?p.split(','):null;
    if(p){h.style.setProperty('--tx',p[0]+'px');h.style.setProperty('--ty',p[1]+'px')}
    if(location.pathname==='/'){
      h.setAttribute('data-tr','home');
      /* arrive already in place, and draw the room back into the card it came from */
      var was=h.style.scrollBehavior;h.style.scrollBehavior='auto';
      var t=location.hash&&document.getElementById(location.hash.slice(1));if(t)t.scrollIntoView();
      /* what you were looking at should already be there, not fading in again */
      var sec=t&&(t.closest('section')||t);
      if(sec){sec.classList.add('lit');sec.querySelectorAll('[data-reveal]').forEach(function(el){el.style.transition='none';el.classList.add('in');requestAnimationFrame(function(){requestAnimationFrame(function(){el.style.transition=''})})})}
      var from=act&&act.from&&act.from.url?new URL(act.from.url).pathname.replace(/index\.html$/,''):'';
      var card=from&&document.querySelector('.orm[href="'+from+'"] .orm-win');
      if(card){var r=card.getBoundingClientRect();if(r.bottom<0||r.top>innerHeight){card.scrollIntoView({block:'center'});r=card.getBoundingClientRect()}
        h.style.setProperty('--tx',(r.left+r.width/2)+'px');h.style.setProperty('--ty',(r.top+r.height/2)+'px')}
      h.style.scrollBehavior=was;
    }
    vt.finished.finally(function(){h.removeAttribute('data-tr')});
  });
})();
