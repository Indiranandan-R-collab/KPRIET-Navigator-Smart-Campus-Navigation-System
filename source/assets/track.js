// KPRIET position filter. State: s = metres walked along the route, k = step length, bx/by = the GPS error right now.
// Steps move s, GPS corrects s and learns its own error, corridor corners / stairs / QR codes pin s to a known point,
// and every correction also teaches the real step length.
const Track=(()=>{
const KX=109259,KY=110615,wrap=d=>((d+540)%360+360)%360-180,rad=Math.PI/180;
const mean=a=>Math.atan2(a.reduce((q,v)=>q+Math.sin(v*rad),0),a.reduce((q,v)=>q+Math.cos(v*rad),0))/rad;
function create(segs,stride,strideSd,sd,old,now){
 const o=segs[0].a,XY=c=>[(c[0]-o[0])*KX,(c[1]-o[1])*KY];
 let X=[0,stride,0,0],P=[[sd*sd,0,0,0],[0,strideSd*strideSd,0,0],[0,0,9,0],[0,0,0,9]];
 let stage=0,dir=1,pend=0,lost=0,moved=[{t:0,s:0}],hist=[],since=9,lastFix=now,lastStep=0,far=0;
 // heading = gyro angle + off. The gyro is immune to steel and wiring; off comes from the compass and then from the corridors themselves.
 let lastC=null,yaw=0,comp=null,off=null,sure=0,yh=[];
 if(old){const q=old.dump();yaw=q.yaw;comp=q.comp;off=q.off;sure=q.sure;yh=q.yh;lastStep=q.lastStep;
  const f=Math.exp(-(now-q.lastFix)/90000);X[2]=q.X[2]*f;X[3]=q.X[3]*f;P[2][2]=q.P[2][2]*f*f+9*(1-f*f);P[3][3]=q.P[3][3]*f*f+9*(1-f*f);
  X[1]=q.X[1];P[1][1]=q.P[1][1]}
 const lo=()=>{const g=segs.find(q=>q.stage===stage);return g?g.s0:0};
 const hi=()=>{let e=lo();for(const g of segs)if(g.stage===stage)e=g.s0+g.len;return e};
 const seg=s=>{let r=null;for(const g of segs)if(g.stage===stage){r=g;if(s<=g.s0+g.len)break}return r};
 const at=s=>{const g=seg(s),t=Math.max(0,Math.min(1,(s-g.s0)/g.len)),a=XY(g.a),b=XY(g.b);return{x:a[0]+(b[0]-a[0])*t,y:a[1]+(b[1]-a[1])*t,u:[(b[0]-a[0])/g.len,(b[1]-a[1])/g.len],g}};
 // corners: compare the direction 1.5 m before and after every bend
 const corners=[];
 for(let i=0;i+1<segs.length;i++){const a=segs[i],b=segs[i+1];if(a.stage!==b.stage)continue;
  let j=i,k=i+1;while(j>0&&segs[j-1].stage===a.stage&&b.s0-segs[j].s0<1.5)j--;while(k+1<segs.length&&segs[k+1].stage===a.stage&&segs[k].s0+segs[k].len-b.s0<1.5)k++;
  const turn=wrap(segs[k].br-segs[j].br),c={s:b.s0,turn,pre:segs[j].br,post:segs[k].br,stage:a.stage},l=corners[corners.length-1];
  if(Math.abs(turn)<40||Math.abs(turn)>140)continue;
  if(l&&l.stage===c.stage&&c.s-l.s<1.5){if(Math.abs(turn)>Math.abs(l.turn))corners[corners.length-1]=c}else corners.push(c)}
 // a small kink in the drawn path (left then right within 2 m) is not a turn you make when walking
 for(let i=0;i+1<corners.length;i++)if(corners[i].stage===corners[i+1].stage&&corners[i+1].s-corners[i].s<2.2&&Math.abs(corners[i].turn+corners[i+1].turn)<36){corners.splice(i,2);i--}
 const clamp=()=>{X[0]=Math.max(lo(),Math.min(hi(),X[0]));X[1]=Math.max(.35,Math.min(1.1,X[1]));P[0][0]=Math.min(P[0][0],900)};
 function update(H,z,h,R){const PH=[0,1,2,3].map(i=>H.reduce((q,v,j)=>q+P[i][j]*v,0)),S=H.reduce((q,v,i)=>q+v*PH[i],0),e=z-h,n=Math.abs(e)/Math.sqrt(S+R);
  if(n>3)R=(S+R)*(n/3)*(n/3)*2-S;const K=PH.map(v=>v/(S+R));
  for(let i=0;i<4;i++)X[i]+=K[i]*e;P=P.map((r,i)=>r.map((v,j)=>v-K[i]*PH[j]));for(let i=0;i<4;i++)P[i][i]=Math.max(P[i][i],1e-6)}
 const lock=(s,R)=>{update([1,0,0,0],s,X[0],R);X[0]=s;P[0][0]=Math.max(P[0][0],R*.6)};      // known point: learn from the difference, then go there
 function move(n,q){X[0]+=X[1]*n;for(let j=0;j<4;j++)P[0][j]+=n*P[1][j];for(let i=0;i<4;i++)P[i][0]+=n*P[i][1];P[0][0]+=q;P[1][1]+=4e-6}
 const log=t=>{moved.push({t,s:X[0]});if(moved.length>60)moved.shift()};
 const past=t=>{let s=moved[0].s;for(const m of moved){if(m.t>t)break;s=m.s}return s};
 const hd=()=>off===null?(comp===null?0:comp):yaw+off;
 return{
  get stage(){return stage},get stride(){return X[1]},get strideSd(){return Math.sqrt(P[1][1])},get sd(){return Math.sqrt(P[0][0])},
  get s(){return X[0]},get sure(){return sure},get wrong(){return dir<0},get heading(){return(hd()%360+360)%360},get idle(){return lastStep},corners,
  dump:()=>({X,P,yaw,comp,off,sure,yh,lastFix,lastStep}),
  setStride(k,sdv){X[1]=k;P[1]=[0,sdv*sdv,0,0];for(let i=0;i<4;i++)if(i!==1)P[i][1]=0},
  pin(s,sdv){lock(s,sdv*sdv);clamp();moved.forEach(m=>m.s=X[0])},
  next(st,s,v=.36){stage=st;X[0]=s;P[0]=[v,0,0,0];for(let i=1;i<4;i++)P[i][0]=0;hist=[];dir=1;pend=0;moved=[{t:0,s}]},
  reset(){off=null;sure=0;yh=[];hist=[]},      // sensors restarted: the gyro has a new zero
  // returns true when a turn of the body has just locked the position to a corner
  turn(c,y,t){comp=c;yaw=y;yh.push({t,y});if(yh.length>130)yh.shift();if(off===null)off=wrap(c-y);
   else if(sure<1)off+=.1*wrap(c-y-off);
   if(hist.length<2||t-lastStep>2500||t-yh[0].t<450)return false;
   const ref=mean(hist.slice(-4,-1).map(q=>q.y).concat(hist.length<3?[hist[0].y]:[])),rec=yh.filter(q=>q.t>=t-450),d=wrap(y-ref);
   if(Math.abs(d)<50||rec.some(q=>Math.abs(wrap(q.y-y))>18))return false;      // must hold the new direction for about half a second
   const gate=Math.max(5,Math.min(8,3*this.sd)),near=corners.filter(q=>q.stage===stage&&Math.abs(q.s-X[0])<gate&&Math.abs(wrap(d-dir*q.turn))<35).sort((p,q)=>Math.abs(p.s-X[0])-Math.abs(q.s-X[0]))[0];
   if(!near||(near===lastC&&since<4))return false;
   lock(near.s+dir*.3,.25);clamp();lastC=near;since=0;hist=[{y,H:y+off},{y,H:y+off}];pend=0;
   off-=.7*wrap(y+off-(dir>0?near.post:near.pre+180));sure+=2;log(t);return true},
  // direction to draw: small hand movements beside the path are ignored, a real turn of the phone shows at once
  face(){const g=seg(X[0]),h=hd();if(!g||sure<2)return(h%360+360)%360;const b=dir>0?g.br:g.br+180,e=wrap(h-b),m=Math.abs(e),k=m<6?0:m<18?(m-6)*1.5:m;return((b+Math.sign(e)*k)%360+360)%360},
  step(t){lastStep=t;if(!seg(X[0]))return;let y=yaw;for(const q of yh){if(q.t>t)break;y=q.y}
   const H=y+(off===null?0:off),g=seg(X[0]),i=segs.indexOf(g),nx=segs[i+1],pv=segs[i-1],near=Math.max(4,Math.min(10,2*this.sd));
   const fw=[g.br],bw=[g.br+180];
   for(let j=i+1;j<segs.length&&segs[j].stage===stage&&segs[j].s0-X[0]<near;j++)fw.push(segs[j].br);
   for(let j=i-1;j>=0&&segs[j].stage===stage&&X[0]-segs[j].s0-segs[j].len<near;j--){bw.push(segs[j].br+180);fw.push(segs[j].br)}
   const best=l=>l.map(b=>wrap(H-b)).reduce((a,b)=>Math.abs(b)<Math.abs(a)?b:a);
   const eF=best(fw),eB=best(bw),F=Math.abs(eF),B=Math.abs(eB);
   let want=dir;if(B<60&&F>75&&wrap(H-g.br)*wrap(H-g.br)>9025)want=-1;else if(F<75)want=1;
   const st=X[1],drift=.0036+(Math.min(F,B)>60?.12*st*st:0);
   if(want!==dir){if(++pend>=2){dir=want;move(dir*pend,drift*2);pend=0}}      // two steps agree: turn round, no distance lost
   else{const n=1+pend;pend=0;move(dir*n,drift*n)}
   const e=dir>0?eF:eB;hist.push({y,H});if(hist.length>8)hist.shift();since++;
   const last=hist.slice(-3),flat=last.length===3&&last.every(q=>Math.abs(wrap(q.y-y))<20);
   if(!pend&&off!==null&&flat){if(Math.abs(e)<45){off-=.12*e;sure++}
    else if(sure<4&&dir>0&&Math.abs(e)<110){off-=e;sure=1}}      // compass badly off indoors: trust the corridor instead
   // a real turn of the body = a corner of the corridor: lock on to it
   if(hist.length>=5&&since>=4){const n=hist.length,a=[hist[n-5].y,hist[n-4].y],b=[hist[n-2].y,hist[n-1].y],d=wrap(mean(b)-mean(a));
    if(Math.abs(wrap(a[0]-a[1]))<25&&Math.abs(wrap(b[0]-b[1]))<25&&Math.abs(d)>45&&Math.abs(d)<135){
     const sT=X[0]-dir*1.75*X[1],gate=Math.max(4,Math.min(15,3*this.sd));
     const c=corners.filter(q=>q.stage===stage&&Math.abs(wrap(d-dir*q.turn))<35&&Math.abs(q.s-sT)<gate).sort((p,q)=>Math.abs(p.s-sT)-Math.abs(q.s-sT));
     if(c.length&&(c.length<2||Math.abs(c[1].s-sT)-Math.abs(c[0].s-sT)>1.5)){lock(c[0].s+dir*1.75*X[1],.36);since=0;
      const to=dir>0?c[0].post:c[0].pre+180;off-=.7*wrap(mean(b)+off-to);sure+=2}}}
   clamp();log(t)},
  // GPS fix: a = accuracy in metres reported by the phone, t = when the satellites measured it
  gps(lon,lat,a,t,brg,spd){if(!seg(X[0]))return'';const dt=Math.max(0,Math.min(60,(t-lastFix)/1000));lastFix=Math.max(t,lastFix);
   const b0=Math.max(1.5,Math.min(8,.6*a)),f=Math.exp(-dt/90);
   for(let i=2;i<4;i++){X[i]*=f;for(let j=0;j<4;j++){P[i][j]*=f;P[j][i]*=f}P[i][i]+=b0*b0*(1-f*f)}
   const p=[(lon-o[0])*KX,(lat-o[1])*KY];
   if(spd>.7&&brg>=0&&a<20){const g=seg(X[0]);if(off!==null&&spd>1)off+=.25*wrap(brg-yaw-off);
    if(t-lastStep>6000){const n=Math.cos((brg-g.br)*rad)*spd*Math.min(dt,2)/X[1];move(n,.15);clamp();log(t)}}      // no step sensor: move by GPS speed
   // completely elsewhere on the route for 4 fixes: jump there
   let q=null;for(const g of segs)if(g.stage===stage){const A=XY(g.a),B=XY(g.b),x=B[0]-A[0],y=B[1]-A[1],w=Math.max(0,Math.min(1,((p[0]-A[0])*x+(p[1]-A[1])*y)/(x*x+y*y))),d=Math.hypot(p[0]-A[0]-w*x,p[1]-A[1]-w*y);if(!q||d<q.d)q={d,s:g.s0+w*g.len}}
   if(q.d<Math.max(12,a*1.5)&&Math.abs(q.s-X[0])>Math.max(18,2.5*a,4*this.sd)){if(++far>=4){far=0;X[0]=q.s;X[2]=X[3]=0;P=[[a*a,0,0,0],[0,P[1][1],0,0],[0,0,b0*b0,0],[0,0,0,b0*b0]];moved=[{t:0,s:q.s}];return'jump'}}
   else far=0;
   const w=at(X[0]),u=w.u,lag=X[0]-past(t),R=Math.max(.8,.4*a)**2;
   update([u[0],0,1,0],p[0]+u[0]*lag,w.x+X[2],R);
   update([u[1],0,0,1],p[1]+u[1]*lag,w.y+X[3]+u[1]*0,R);clamp();return''},
  // where to draw the arrow: wait at a corner until the body has really turned
  show(){if(dir>0&&sure>=3)for(const c of corners){if(c.stage!==stage)continue;const over=X[0]-c.s;
    if(over>0&&over<Math.max(2.5,Math.min(6,2.5*this.sd))&&since>4&&Math.abs(wrap(hd()-c.pre))<35&&Math.abs(wrap(hd()-c.post))>45)return c.s}
   return X[0]},
 }}
return{create,wrap}})();
if(typeof module!=='undefined')module.exports=Track;
