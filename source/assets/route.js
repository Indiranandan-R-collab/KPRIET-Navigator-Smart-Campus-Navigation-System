const R=(()=>{
const M=(a,b)=>Math.hypot((a[0]-b[0])*109259,(a[1]-b[1])*110615); // metres at 11°N
const nodes={},adj={},key=(f,c)=>f+'|'+c[0].toFixed(7)+','+c[1].toFixed(7);
const node=(f,c)=>{const k=key(f,c);if(!nodes[k]){nodes[k]={f,c};adj[k]=[]}return k};
const link=(a,b,w,via)=>{adj[a].push({to:b,w,via});adj[b].push({to:a,w,via})};
const P=DATA.paths.features;
P.forEach(p=>p.geometry.coordinates.forEach(c=>node(p.properties.floor,c)));
// split segments wherever another path on the same floor touches them
P.forEach(p=>{const f=p.properties.floor,cs=p.geometry.coordinates;
 for(let i=1;i<cs.length;i++){const a=cs[i-1],b=cs[i],L=M(a,b),on=[];
  for(const k in nodes){const n=nodes[k];if(n.f!==f)continue;const x=M(a,n.c),y=M(n.c,b);if(x+y-L<0.02)on.push([x,k])}
  on.sort((u,v)=>u[0]-v[0]);
  for(let j=1;j<on.length;j++)link(on[j-1][1],on[j][1],on[j][0]-on[j-1][0])}});
const places=DATA.places.features.map(x=>({...x.properties,c:x.geometry.coordinates,id:node(x.properties.floor,x.geometry.coordinates)}));
// stairs and lift: same connection_id on adjacent floors (costs are assumed)
places.forEach(a=>places.forEach(b=>{if(a.connection_id&&a.connection_id===b.connection_id&&b.floor===a.floor+1){
 const lift=a.category==='lift';link(a.id,b.id,lift?12:8,{lift,name:a.name})}}));
function find(from,to,noStairs){
 const d={[from]:0},prev={},q=new Set([from]),done=new Set();
 while(q.size){let u;for(const k of q)if(u===undefined||d[k]<d[u])u=k;q.delete(u);done.add(u);if(u===to)break;
  for(const e of adj[u]){if(done.has(e.to)||(noStairs&&e.via&&!e.via.lift))continue;const n=d[u]+e.w;
   if(!(e.to in d)||n<d[e.to]){d[e.to]=n;prev[e.to]={u,e};q.add(e.to)}}}
 if(!(to in d))return null;
 const steps=[],ids=[to];let flat=0;
 for(let k=to;k!==from;k=prev[k].u){ids.unshift(prev[k].u);if(!prev[k].e.via)flat+=prev[k].e.w}
 return {ids,flat,pts:ids.map(k=>nodes[k])};
}
// route from any point: start on the nearest path itself, not at the nearest path corner
function nearest(f,p){let b=null;for(const k in adj){if(nodes[k].f!==f)continue;for(const e of adj[k]){if(e.via)continue;const A=nodes[k].c,B=nodes[e.to].c;
 const x=(B[0]-A[0])*109259,y=(B[1]-A[1])*110615,px=(p[0]-A[0])*109259,py=(p[1]-A[1])*110615,t=Math.max(0,Math.min(1,(px*x+py*y)/(x*x+y*y||1))),d=Math.hypot(px-t*x,py-t*y);
 if(!b||d<b.d)b={d,a:k,b:e.to,c:[A[0]+(B[0]-A[0])*t,A[1]+(B[1]-A[1])*t]}}}return b}
function findFrom(n,to,noStairs){let best=null;for(const k of [n.a,n.b]){const r=find(k,to,noStairs);if(!r)continue;const d=M(n.c,nodes[k].c),v=r.pts.slice(1).filter((p,i)=>p.f!==r.pts[i].f).length*8;
 if(!best||r.flat+d+v<best.w)best={w:r.flat+d+v,flat:r.flat+d,ids:['@me',...r.ids],pts:[{f:nodes[k].f,c:n.c},...r.pts]}}return best}
function directions(r0,dest){
 const br=(a,b)=>Math.atan2((b[0]-a[0])*109259,(b[1]-a[1])*110615)*180/Math.PI,r={ids:r0.ids.slice(),pts:r0.pts.slice()},p=r.pts,out=[];
 // leave out small kinks: left then right within 2 m is walking straight on
 for(let i=1;i+2<p.length;i++){const [a,b,c,d]=p.slice(i-1,i+3);if(a.f!==d.f||b.f!==a.f||c.f!==a.f||M(b.c,c.c)>=2.2)continue;
  const w=x=>((x+540)%360+360)%360-180,h=br(b.c,c.c);if(M(a.c,b.c)>1.5&&M(c.c,d.c)>1.5&&Math.abs(w(h-br(a.c,b.c)))>35&&Math.abs(w(br(c.c,d.c)-br(a.c,b.c)))<36){p.splice(i,2);r.ids.splice(i,2);i--}}
 let text='Start walking',dist=0,head=null,floor=p[0].f;
 const push=()=>{if(dist>0.5)out.push({text,dist,floor});dist=0};
 for(let i=1;i<p.length;i++){
  if(p[i].f!==p[i-1].f){push();const v=adj[r.ids[i-1]].find(e=>e.to===r.ids[i]).via;
   let j=i;while(j+1<p.length&&p[j+1].f!==p[j].f)j++;
   out.push({text:'Take '+v.name+(p[j].f>p[i-1].f?' up':' down')+' to '+floorName(p[j].f),floor:p[i-1].f});
   i=j;floor=p[i].f;head=null;text='Leave the '+(v.lift?'lift':'stairs')+' and walk';continue}
  const L=M(p[i-1].c,p[i].c);if(L<0.3)continue;const h=br(p[i-1].c,p[i].c);
  if(head!==null){const t=((h-head+540)%360)-180;
   if(Math.abs(t)>40){push();text=Math.abs(t)>150?'Turn back':'Turn '+(t>0?'right':'left')}}
  head=h;dist+=L}
 push();out.push({text:'You have arrived at '+dest,floor});return out;
}
const floorName=f=>['Ground floor','First floor','Second floor'][f];
const via=(a,b)=>adj[a].find(e=>e.to===b).via;
return {places,nodes,via,find,nearest,findFrom,directions,floorName,M};
})();
if(typeof module!=='undefined')module.exports=R;
