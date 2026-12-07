function verify(){
 const N=29, CAP=2, tol=1e-7, limit=.25;
 const fold=(a,b)=>[a[0]+b[0],Math.min(a[1],a[0]+b[1]),a[2]+b[2]];
 const leaf=w=>[w,Math.min(0,w),Math.abs(w)];
 const eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
 const assert=(x,m)=>{if(!x)throw Error(m)};
 let assoc=0,mask=0,word=0,phase=0,gaussian=0,rot=0;
 for(let a=-8;a<8;a++)for(let b=-8;b<8;b++)for(let c=-8;c<8;c++){assert(eq(fold(fold(leaf(a),leaf(b)),leaf(c)),fold(leaf(a),fold(leaf(b),leaf(c)))),"fold");assoc++;}
 for(let w=0;w<16;w++)for(let v=0;v<16;v++)for(let f=0;f<16;f++){
  const shift=f?Math.log2(f&-f):0;
  let expected=0;for(let i=0;i<4;i++)expected|=(((f>>i)&1)?((v<<shift)>>i)&1:(w>>i)&1)<<i;
  assert(((w^((w^(v*(f&-f)))&f))&15)===expected,"mask");mask++;
 }
 for(let f=0;f<8;f++)for(let q=0;q<8;q++){
  const bits=Array.from({length:26},(_,i)=>i%3===0?1:0).concat(Array.from({length:3},(_,i)=>(f>>i)&1),Array.from({length:3},(_,i)=>(q>>i)&1));
  const packed=bits.reduce((w,b,i)=>(w|(b<<i))>>>0,0);
  assert(bits.every((b,i)=>((packed>>>i)&1)===b),"word");word++;
 }
 for(let a=0;a<2;a++)for(let b=0;b<2;b++)for(let c=0;c<2;c++)for(let d=0;d<2;d++){
  assert(eq([(a&c)^(b&d),(a&d)^(b&c)],[(a*c+b*d)%2,(a*d+b*c)%2]),"gf2");phase++;
 }
 for(let d=0;d<=256;d++){const g=Math.exp(-.5*(d/(256*.35))**2);assert(g>0&&g<=1&& (d===0||g<Math.exp(-.5*((d-1)/(256*.35))**2)),"gaussian");gaussian++;}
 for(let a=-8;a<=8;a++)for(let b=-8;b<=8;b++){const r=Math.hypot(a,b),c=r?a/r:1,s=r?b/r:0;assert(Math.abs(c*a+s*b-r)<1e-12&&Math.abs(-s*a+c*b)<1e-12&&Math.abs(c*c+s*s-1)<1e-12,"givens");rot++;}
 let handoffs=0,updates=0,blocked=0,jobs=0,maxQueue=0,maxStep=0,frames=0;
 for(let seed=1;seed<=20;seed++){
  let st=seed;const rng=()=>{st=(Math.imul(st,1664525)+1013904223)>>>0;return st/4294967296};
  const inputs=Array.from({length:12},(_,id)=>({id,hop:0,weights:Array.from({length:26},()=>Math.floor(rng()*16)-8),frame:Array.from({length:3},()=>Math.floor(rng()*2)),acc:[0,0,0],halo:0,trace:[]}));
  const qs=Array.from({length:N+1},()=>[]),cells=Array(N).fill(null),out=[],seen=Array.from({length:N},()=>new Set());let sent=0,ticks=0;
  while(out.length<inputs.length){
   assert(++ticks<1000000,"liveness");let ready=[];
   if(sent<inputs.length&&qs[0].length<CAP)ready.push(-1);
   if(qs[N].length)ready.push(N);
   for(let i=0;i<N;i++){if(!cells[i]&&qs[i].length)ready.push(i);else if(cells[i]&&(!cells[i].done||qs[i+1].length<CAP))ready.push(i);else if(cells[i]?.done)blocked++;}
   assert(ready.length,"deadlock");const i=ready[Math.floor(rng()*ready.length)];
   if(i===-1)qs[0].push(inputs[sent++]);else if(i===N)out.push(qs[N].shift());else if(!cells[i]){const p=qs[i].shift();assert(p.hop===i&&!seen[i].has(p.id),"admission");seen[i].add(p.id);cells[i]={p,x:0,done:i>=26};}
   else{const a=cells[i],p=a.p;if(a.done){const next={...p,hop:i+1,trace:p.trace.concat(i)};if(i<26){next.acc=fold(p.acc,leaf(p.weights[i]));next.halo=a.x;}else frames++;qs[i+1].push(next);cells[i]=null;handoffs++;}
    else{const F=x=>Math.tanh(.6*x+.3*p.halo+.1*p.weights[i]);const r=F(a.x)-a.x,d=Math.sign(r)*Math.min(limit,Math.abs(r)/(1+.85*Math.abs(r)));a.x+=d;updates++;maxStep=Math.max(maxStep,Math.abs(d));if(Math.abs(F(a.x)-a.x)<=tol)a.done=true;}}
   maxQueue=Math.max(maxQueue,...qs.map(q=>q.length));
  }
  assert(!cells.some(Boolean)&&qs.every(q=>!q.length),"quiescence");assert(new Set(out.map(p=>p.id)).size===inputs.length,"unique");
  for(const p of out){const inp=inputs[p.id];let s=0,m=0,a=0;for(const w of inp.weights){s+=w;m=Math.min(s,m);a+=Math.abs(w);}assert(eq(p.acc,[s,m,a])&&eq(p.frame,inp.frame)&&eq(p.trace,Array.from({length:N},(_,i)=>i)),"endpoint");}
  jobs+=out.length;
 }
 assert(maxQueue<=CAP&&maxStep<=limit+1e-12&&handoffs===jobs*N&&frames===jobs*3,"bounds");
 return {assoc,mask,word,phase,gaussian,rot,schedules:20,jobs,handoffs,frames,updates,blocked,maxQueue,maxStep};
}
console.log(JSON.stringify(verify(),null,2));
