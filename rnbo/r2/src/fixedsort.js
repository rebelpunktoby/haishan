// fixedsort.js — one sort for every JS engine. The web conductor shuffles with sort(() => r() - 0.5); how often a
// comparator is called differs between engines (Chrome, Safari, Node, Max), so the same seed picked different colours.
// The planner installs this so R2 decides the same way in any host. (The web itself still varies by browser.)
// the same insertion sort in every JS engine, so a random comparator draws in the same order
(function(){ Array.prototype.sort = function(cmp){ cmp = cmp || ((a,b)=>String(a)<String(b)?-1:String(a)>String(b)?1:0);
  for (let i=1;i<this.length;i++){ const x=this[i]; let j=i-1; while(j>=0 && cmp(this[j],x)>0){ this[j+1]=this[j]; j--; } this[j+1]=x; } return this; }; })();
