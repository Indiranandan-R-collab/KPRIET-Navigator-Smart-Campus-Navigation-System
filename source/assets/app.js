const $=id=>document.getElementById(id),ll=c=>[c[1],c[0]];
const map=L.map('map',{maxZoom:22,zoomControl:false,attributionControl:false,preferCanvas:true,fadeAnimation:false,center:[11.0775,77.1415],zoom:17});View.attach(map);
L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png',{maxZoom:22,maxNativeZoom:19,keepBuffer:1,updateWhenIdle:true}).addTo(map);
const ring=DATA.boundary.features[0].geometry.coordinates[0];
L.polygon((Array.isArray(ring[0][0])?ring[0]:ring).map(ll),{color:'#1757c2',weight:2,fill:false}).addTo(map);
const layer=L.layerGroup().addTo(map);let floor=0,route=null,me=null;
const label=p=>p.name+' ('+R.floorName(p.floor)+')';
const gate0=R.places.find(p=>p.name==='Gate 01');
R.places.forEach(p=>p.ok=!!R.find(gate0.id,p.id));      // stairs of blocks without a drawn path are shown, but cannot be chosen
const list=R.places.filter(p=>p.ok&&!/junction/i.test(p.category)).sort((a,b)=>label(a).localeCompare(label(b)));
for(const s of ['from','to'])list.forEach(p=>$(s).add(new Option(label(p),p.id)));
const gate=list.find(p=>p.name==='Gate 01');$('from').value=gate.id;
function draw(){
 layer.clearLayers();
 L.polygon(DATA.building.map(ll),{color:'#10243e',weight:2,fillColor:'#dfe6ef',fillOpacity:.6,interactive:false}).addTo(layer);
 DATA.rooms.filter(r=>r.floor===floor).forEach(r=>{const out=r.name==='Floor outline';
  const g=L.polygon(r.ring.map(ll),{color:'#10243e',weight:out?3:2,fillColor:/WC/.test(r.name)?'#cfe3ff':/Stairs|Lift/.test(r.name)?'#ffe3a8':'#fff',fillOpacity:out?.5:1,interactive:false}).addTo(layer);
  if(!out&&map.getZoom()>=20&&(route||!R.places.some(p=>p.floor===floor&&R.M(p.c,[r.ring.reduce((a,c)=>a+c[0]/4,0),r.ring.reduce((a,c)=>a+c[1]/4,0)])<2))){const mid=r.ring.reduce((a,c)=>[a[0]+c[0]/4,a[1]+c[1]/4],[0,0]),dot=R.places.some(p=>p.floor===floor&&R.M(p.c,mid)<2);g.bindTooltip('<span'+(dot?' class="dn"':'')+'>'+r.name.replace(/&/g,'&amp;')+'</span>',{permanent:true,direction:'center',className:'rn'})}});
 R.places.filter(p=>!route&&p.floor===floor).forEach(p=>{const m=L.circleMarker(ll(p.c),{radius:p.ok?6:4,color:'#fff',weight:2,fillColor:p.ok?'#1757c2':'#8b97a8',fillOpacity:1}).addTo(layer);
  m.bindTooltip('<span>'+p.name+'</span>',{permanent:true,direction:'center',className:'pl'});
  m.on('click',()=>{if(live)return;if(!p.ok){$('nav').textContent=p.name+': no walking path is drawn to it yet.';return}if(/junction/i.test(p.category))return;$('to').value=p.id;$('nav').textContent='To: '+label(p)+'. Tap Show route.'})});
 if(route){const P=route.pts;for(let i=1;i<P.length;i++)if(P[i].f===floor&&P[i-1].f===floor)
   {L.polyline([ll(P[i-1].c),ll(P[i].c)],{color:'#d6246e',weight:5}).addTo(layer);arrows(P[i-1].c,P[i].c)}
  [[P[0],route.from],[P[P.length-1],dest.name]].forEach(([p,n])=>{if(p.f===floor)L.circleMarker(ll(p.c),{radius:7,color:'#fff',weight:2,fillColor:'#1757c2',fillOpacity:1,interactive:false}).addTo(layer).bindTooltip('<span>'+n+'</span>',{permanent:true,direction:'center',className:'pl'})})}
 [...$('floors').children].forEach((x,i)=>x.className=i===floor?'on':'');
}
[0,1,2].forEach(f=>{const x=document.createElement('button');x.textContent=R.floorName(f);x.onclick=()=>{floor=f;draw()};$('floors').append(x)});
function fit(){const c=route?route.pts.filter(p=>p.f===floor).map(p=>ll(p.c)):[];
 if(c.length>1){View.fit(c);ui()}}
function go(){
 const from=$('from').value,to=list.find(p=>p.id===$('to').value);
 if(from==='me'){const n=me&&R.nearest(+$('myf').value,me);
  if(!n||n.d>60){$('out').textContent=n?'You are '+Math.round(n.d)+' m from the nearest mapped path. Choose a starting place instead.':'Waiting for GPS. Try again in a few seconds.';return}
  startSd=Math.max(2,Math.min(15,(acc||8)*.7));route=R.findFrom(n,to.id,$('lift').checked)}
 else{startSd=from==='qr'?.5:3;route=R.find(from==='qr'?anchor.id:from,to.id,$('lift').checked)}
 $('out').innerHTML='';
 if(!route){$('out').textContent='No route found. Try turning off “Use lift”.';draw();return}
 const h=document.createElement('p');h.innerHTML='<b>'+Math.round(route.flat)+' m walk, about '+Math.max(1,Math.round(route.flat/72))+' min</b>';$('out').append(h);
 R.directions(route,to.name).forEach(s=>{const e=document.createElement('p');e.textContent=s.text+(s.dist?' for '+Math.round(s.dist)+' m':'');
  e.onclick=()=>{floor=s.floor;draw();fit()};$('out').append(e)});
 const src=list.find(p=>p.id===(from==='qr'?anchor.id:from));route.from=src?src.name:'My location';
 intro='Route to '+to.name+', '+Math.round(route.flat)+' metres. ';said='';dest=to;floor=route.pts[0].f;draw();startLive();
}
$('go').onclick=()=>{steps=0;go();dbg()};
$('q').oninput=()=>{const t=$('q').value.trim().toLowerCase();$('hits').innerHTML='';if(!t)return;
 list.filter(p=>label(p).toLowerCase().includes(t)).slice(0,4).forEach(p=>{const x=document.createElement('button');x.textContent=label(p);
  x.onclick=()=>{$('to').value=p.id;$('q').value='';$('hits').innerHTML='';floor=p.floor;draw();View.look(p.c,21);ui()};$('hits').append(x)})};
// ---- smooth rendering: the arrow glides along the path itself and the map turns under it, every screen refresh ----
let disp=null,tgt=null,tgtDeg=0,shownDeg=0,raf=0,lastT=0,key=null,rest=[0,0];
const sp={x:0,v:0},sx={x:0,v:0},sy={x:0,v:0},sa={x:0,v:0},dirF=View.direction();
function ensureMe(c){if(!disp){disp=c.slice();key=null}}
function showMe(c){tgt=c;ensureMe(c);kick()}
function setDeg(d){tgtDeg=dirF.push(d,Date.now());kick()}
function dropMe(){disp=null;tgt=null;View.clear()}
function kick(){if(!raf)raf=requestAnimationFrame(frame)}
function along(s){const g=segs.filter(q=>q.stage===stage);if(!g.length)return tgt;let q=g[0];for(const k of g){q=k;if(s<=k.s0+k.len)break}const t=Math.max(0,Math.min(1,(s-q.s0)/q.len));return[q.a[0]+(q.b[0]-q.a[0])*t,q.a[1]+(q.b[1]-q.a[1])*t]}
function frame(ts){raf=0;if(!disp||!tgt)return;const now=ts||performance.now(),dt=lastT?Math.min(.1,(now-lastT)/1000):.016;lastT=now;
 const k=live?segs[0].a+'|'+segs.length+'|'+total+'|'+stage:'free';
 if(k!==key){key=k;if(live){sp.x=pos;sp.v=0;const b=along(pos);rest=[disp[0]-b[0],disp[1]-b[1]];if(R.M(disp,b)>12)rest=[0,0]}else{sx.x=disp[0];sy.x=disp[1];sx.v=sy.v=0;rest=[0,0]}}
 let gap;
 if(live){if(Math.abs(pos-sp.x)>15)sp.x=pos;View.spring(sp,pos,.2,dt);const b=along(sp.x),f=Math.exp(-4*dt);rest=[rest[0]*f,rest[1]*f];disp=[b[0]+rest[0],b[1]+rest[1]];gap=Math.abs(pos-sp.x)+Math.hypot(...rest)*1e5}
 else{if(R.M(disp,tgt)>30){sx.x=tgt[0];sy.x=tgt[1]}disp=[View.spring(sx,tgt[0],.7,dt),View.spring(sy,tgt[1],.7,dt)];gap=R.M(disp,tgt)}
 const e=View.wrap(tgtDeg-sa.x);View.spring(sa,sa.x+e,.16,dt);sa.x=(sa.x%360+360)%360;shownDeg=sa.x;
 const busy=View.frame(disp,shownDeg,dt);
 if(gap>.03||Math.abs(e)>.15||Math.abs(sa.v)>.5||busy)raf=requestAnimationFrame(frame);else lastT=0}
// ---- camera modes: follow (arrow fixed, map turns) or free (you dragged the map) ----
let userZoom=false;
function ui(){$('ctr').style.display=View.follow||!me?'none':'block';$('mode').textContent=View.headUp?'▲ Phone up':'N North up'}
function followMe(z){View.mode(true);if(disp)View.centre(disp,z);else if(me)View.centre(me,z);ui();kick()}
const zoomFor=()=>floor>0||(me&&inBuilding(me[0],me[1]))?21:19;
map.on('dragstart',()=>{View.mode(false);ui()});map.on('zoomend',()=>{draw();View.redraw();kick()});
$('mapbox').addEventListener('touchstart',e=>{if(e.touches.length>1)userZoom=true},true);
$('ctr').onclick=()=>{userZoom=false;if(live&&disp){const f=curFloor();if(floor!==f){floor=f;draw()}}followMe(me?zoomFor():undefined)};
$('mode').onclick=()=>{View.mode(View.follow,!View.headUp);try{localStorage.setItem('kpriet_north',View.headUp?'':'1')}catch(e){}ui();kick()};
let startSd=3,T=null,dest=null,acc=null,heading=0,ring2=null;
const bearing=(a,b)=>Math.atan2((b[0]-a[0])*109259,(b[1]-a[1])*110615)*180/Math.PI;
const arrow=(deg,size,color)=>L.divIcon({className:'ar',iconSize:[size,size],html:'<svg width="'+size+'" height="'+size+'" viewBox="0 0 20 20" style="transform:rotate('+deg+'deg)"><path d="M10 1L18 18L10 14L2 18Z" fill="'+color+'" stroke="#fff" stroke-width="1.5"/></svg>'});
function arrows(a,b){const n=Math.floor(R.M(a,b)/(floor||R.M(a,b)<25?6:20))||(R.M(a,b)>2?1:0);
 for(let i=1;i<=n;i++){const t=i/(n+1),c=[a[0]+(b[0]-a[0])*t,a[1]+(b[1]-a[1])*t];
  L.marker(ll(c),{icon:arrow(bearing(a,b),14,'#d6246e'),interactive:false}).addTo(layer)}}
// ---- live tracking: steps + compass move you along the route, GPS corrects it outdoors ----
let parked=-1;   // step count at arrival: stay at the door until you walk away
let live=false,segs=[],verts=[],total=0,pos=0,stage=0,wait=null,wrong=0;
function build(){segs=[];verts=[];let s0=0;stage=0;const P=route.pts;
 for(let i=1;i<P.length;i++){
  if(P[i].f!==P[i-1].f){const v=R.via(route.ids[i-1],route.ids[i]);verts.push({s:s0,lift:v.lift,name:v.name,to:P[i].f,c:P[i-1].c,c2:P[i].c});continue}
  const len=R.M(P[i-1].c,P[i].c);if(len<0.05)continue;
  segs.push({a:P[i-1].c,b:P[i].c,f:P[i].f,len,s0,stage:verts.length,br:bearing(P[i-1].c,P[i].c)});s0+=len}
 total=s0;pos=0;wait=null;wrong=0;T=segs.length?Track.create(segs,parseFloat($('stride').value)||.65,strideSd,startSd,T,Date.now()):null;if(T&&lastTurn)T.turn(...lastTurn,Date.now())}
function segIdx(){let k=-1;for(let i=0;i<segs.length;i++){if(segs[i].stage!==stage)continue;if(k<0)k=i;if(pos<=segs[i].s0+segs[i].len)return i}return k<0?segs.length-1:(segs.slice(k).findIndex(g=>g.stage!==stage)<0?segs.length-1:k+segs.slice(k).findIndex(g=>g.stage!==stage)-1)}
function limit(){return stage<verts.length?verts[stage].s:total}
function holdIfVertical(){if(!wait&&stage<verts.length&&pos>=limit()-0.01){pos=limit();const w=wait={n:0,up:verts[stage].to>curFloor()?1:-1,p0:baseP()};T.pin(pos,.6);if(verts[stage].lift&&!hasBaro())setTimeout(()=>{if(wait===w)cross()},6000)}}
function refresh(){
 const has=segs.some(q=>q.stage===stage);let g,curF,at;
 if(has){const k=segIdx();g=segs[k];const t=Math.max(0,Math.min(1,(pos-g.s0)/g.len));
  me=[g.a[0]+(g.b[0]-g.a[0])*t,g.a[1]+(g.b[1]-g.a[1])*t];curF=g.f;at=k}
 else{g=segs.find(q=>q.stage>stage)||segs[segs.length-1];at=segs.indexOf(g)-1;
  me=stage>0?verts[stage-1].c2:verts[0].c;curF=stage>0?verts[stage-1].to:route.pts[0].f}
 holdIfVertical();
 if(floor!==curF){floor=curF;draw()}$('myf').value=curF;
 if(ring2){ring2.remove();ring2=null}
 showMe(me);setDeg(heading);
 let next='',toTurn=0;const c=T.corners.find(q=>q.stage===stage&&q.s>=pos-.01);
 if(c){next=c.turn>0?'turn right':'turn left';toTurn=c.s-pos}
 if(!next&&stage<verts.length){const v=verts[stage];next='take '+(v.lift?'the lift':v.name)+' to '+R.floorName(v.to);toTurn=v.s-pos}
 const left=total-pos;
 if(wait)$('nav').textContent='Take '+(verts[stage].lift?'the lift':verts[stage].name)+' to '+R.floorName(verts[stage].to)+(verts[stage].lift?' (wait a few seconds…)':'. Walk up the stairs, or tap here when you are there.');
 else if(stage>=verts.length&&left<(next?0.8:2)){pos=total;me=dest.c;showMe(me);$('nav').textContent='You have arrived at '+dest.name;live=false;parked=steps}
 else $('nav').textContent=Math.round(left)+' m left. '+(!next?'Go straight':toTurn<=3?next[0].toUpperCase()+next.slice(1)+' now':'In '+Math.round(toTurn)+' m '+next)+(wrong>=3?'. Wrong way? Turn around.':'');
}
function startLive(){build();if(!segs.length){live=false;$('nav').textContent='You are already at '+dest.name;return}live=true;parked=-1;lastMove=0;userZoom=false;wait=null;document.body.classList.add('nav');$('out').classList.remove('open');View.size();refresh();followMe(zoomFor());Android.startGps()}
// leave navigation: the next route can start from where you are now
$('end').onclick=()=>{const f=route?curFloor():floor;if(T)acc=Math.max(2,T.sd)/.7;live=false;wait=null;route=null;parked=steps;document.body.classList.remove('nav');$('myf').value=f;floor=f;
 if(me){let o=$('from').querySelector('[value=me]');if(!o){$('from').add(new Option('','me'),0);o=$('from').querySelector('[value=me]')}o.text='My current position';$('from').value='me'}
 $('out').innerHTML='';$('nav').textContent='Choose a destination and tap Show route.';View.size();draw();followMe()};
$('steps').onclick=()=>{$('out').classList.toggle('open')};
function cross(){if(!wait)return;wait=null;stage++;T.next(stage,verts[stage-1].s,hasBaro()||verts[stage-1].lift?.36:4);      // stair steps are only a guess without a barometer
 pos=verts[stage-1].s;floor=verts[stage-1].to;crossed=Date.now();draw();refresh()}
$('nav').onclick=cross;
let steps=0;
$('stride').onchange=()=>{const v=parseFloat($('stride').value);if(v>=.3&&v<=2){strideSd=.06;if(T)T.setStride(v,.06)}};
let strideSd=.12,crossed=0;
const curFloor=()=>stage>0?verts[stage-1].to:route.pts[0].f;
// ---- air pressure (phones with a barometer) tells when you have really changed floor: about 0.42 hPa per floor ----
let press=[];const hasBaro=()=>press.length>3&&Date.now()-press[press.length-1].t<4000,pNow=()=>press[press.length-1].p;
const pAt=ago=>{const t=Date.now()-ago;let p=press[0].p;for(const q of press){if(q.t>t)break;p=q.p}return p};
const baseP=()=>hasBaro()?pAt(6000):0;
window.onPress=p=>{press.push({t:Date.now(),p});if(press.length>80)press.shift();if(!live||!T||!hasBaro())return;
 if(wait){if(!wait.p0)wait.p0=pNow();const up=(wait.p0-pNow())*wait.up,more=!segs.some(q=>q.stage===stage+1);
  if(more?up>.36:up>.28&&(Math.abs(pNow()-pAt(2500))<.05||up>.6)){const base=wait.p0,u=wait.up;cross();if(wait)wait.p0=base-u*.42}}
 else if(stage<verts.length&&limit()-pos<Math.max(6,Math.min(12,3*T.sd))){const u=verts[stage].to>curFloor()?1:-1,p0=pAt(8000);
  if((p0-pNow())*u>.2){pos=limit();T.pin(pos,.3);refresh();if(wait)wait.p0=p0}}};
let dbgT=0;
function dbg(){if(Date.now()-dbgT<250)return;dbgT=Date.now();$('dbg').textContent=(live&&T?'position ±'+Math.max(.5,T.sd).toFixed(1)+' m  ':'')+(Date.now()-lastGood<4000?'GPS ±'+Math.round(acc)+' m  ':'steps mode  ')+'steps '+steps+(T?'  step '+T.stride.toFixed(2)+' m':'')+'  facing '+Math.round(live&&T?T.heading:heading)+'°'+(live&&segs.length?'  route '+Math.round(segs[segIdx()].br)+'°':'')}
function moved(){pos=T.show();if(View.follow&&!userZoom&&me&&map.getZoom()!==zoomFor())View.centre(disp||me,zoomFor());heading=T.face();wrong=T.wrong?3:0;refresh();dbg()}
let lastStepT=0,lastMove=0;
window.onStep=(age=0)=>{if(calMode){calSteps++;$('calBtn').textContent='Stop ('+calSteps+')';return}steps++;lastStepT=lastMove=Date.now();if(!live||!T){dbg();return}
 if(wait){if(!verts[stage].lift&&!hasBaro()&&++wait.n>=20)cross();dbg();return}
 if(!segs.some(q=>q.stage===stage)){refresh();return}
 if(hasBaro()&&Date.now()-crossed<15000&&Math.abs(pNow()-pAt(2500))>.07){dbg();return}      // still on the stairs
 T.step(Date.now()-age);moved();learn();
 back=live&&T&&T.wrong?back+1:0;if(back>=6)newWay()};
let back=0,away=0;
function newWay(){if(wait||Date.now()-lastRR<10000||!me)return;const f=curFloor(),n=R.nearest(f,me);if(!n||n.d>60)return;
 const r=R.findFrom(n,dest.id,$('lift').checked);if(!r)return;const q=r.pts.find(p=>p.f===f&&R.M(r.pts[0].c,p.c)>1.5);
 if(!q||Math.abs(View.wrap(bearing(r.pts[0].c,q.c)-T.heading))>80)return;      // only way is back: keep saying turn around
 lastRR=Date.now();back=0;$('myf').value=f;if(!$('from').querySelector('[value=me]'))$('from').add(new Option('My location (live GPS)','me'),0);$('from').value='me';
 go();intro='Rerouting. '+intro;said=''}
// after arrival GPS keeps watching: walk away outdoors and you are guided back
function watchArrival(lon,lat,a,spd){if(live||!route||parked<0||!dest)return false;
 const gone=a<=25&&!inBuilding(lon,lat)&&(steps-parked>=10||spd>1.5)&&R.M([lon,lat],dest.c)>Math.max(20,a*1.5);
 away=gone?away+1:0;if(away<3||Date.now()-lastRR<10000)return false;
 const n=R.nearest(0,[lon,lat]);if(!n||n.d>60)return false;away=0;lastRR=Date.now();acc=a;T=null;reroute(lon,lat);return true}
// keep the learnt step length for next time
function learn(){if(T.strideSd<.05&&steps%10===0){strideSd=Math.max(.04,T.strideSd);const v=T.stride.toFixed(2);if(document.activeElement!==$('stride'))$('stride').value=v;try{localStorage.setItem('kpriet_stride',v)}catch(e){}}}
// standing still right at the destination counts as arrived
setInterval(()=>{if(live&&T&&!wait&&stage>=verts.length&&lastMove&&Date.now()-Math.max(lastStepT,lastMove)>4000&&total-pos<Math.max(2.5,Math.min(4,1.5*T.sd))){pos=total;refresh()}},1000);
let offc=0,lastRR=0;
function reroute(lon,lat){me=[lon,lat];$('myf').value=0;if(!$('from').querySelector('[value=me]'))$('from').add(new Option('My location (live GPS)','me'),0);$('from').value='me';go();intro='Rerouting. '+intro;said=''}
// Outdoors GPS corrects the position. Inside the building outline GPS is ignored: steps, corners, stairs and QR codes decide.
const bring=DATA.building;
function inBuilding(lon,lat){let c=false;for(let i=0,j=bring.length-1;i<bring.length;j=i++){const[xi,yi]=bring[i],[xj,yj]=bring[j];
 if((yi>lat)!==(yj>lat)&&lon<(xj-xi)*(lat-yi)/(yj-yi)+xi)c=!c}return c}
let lastGood=0;
const still=spd=>Date.now()-lastStepT>4000&&!(spd>1.5);
function gpsFix(lon,lat,a,brg,spd,t){acc=a;if(wait||a>25||!T||!me)return;let best=1e9;
 for(const g of segs){if(g.stage!==stage||g.f!==0)continue;
  const x=(g.b[0]-g.a[0])*109259,y=(g.b[1]-g.a[1])*110615,px=(lon-g.a[0])*109259,py=(lat-g.a[1])*110615;
  const w=Math.max(0,Math.min(1,(px*x+py*y)/(x*x+y*y||1)));best=Math.min(best,Math.hypot(px-w*x,py-w*y))}
 if(best>1e8||still(spd))return;                                              // upper floors: no GPS
 if(inBuilding(me[0],me[1])&&(a>8||inBuilding(lon,lat)))return;   // inside the building: steps, corners and QR decide
 if(best>Math.max(15,a*1.5)){if(++offc>=3&&Date.now()-lastRR>10000){lastRR=Date.now();offc=0;T=null;reroute(lon,lat)}return}
 offc=0;if(spd>.7)lastMove=Date.now();T.gps(lon,lat,a,t,brg,spd);lastGood=Date.now();moved()}
let lastTurn=null;
window.onSensorReset=()=>{lastTurn=null;if(T)T.reset()};
let rawY=null,rawT=0;
window.onHeading=(d,y=d)=>{const t=Date.now();
 if(rawY!==null&&t-rawT<200&&Math.abs(View.wrap(y-rawY))>60){rawT=0;return}rawY=y;rawT=t;      // one wild sensor reading: ignore it
 lastTurn=[d,y];
 if(T&&(live||T.sure>=2)){if(T.turn(d,y,t)&&live&&!wait)moved();heading=live?T.face():T.heading;setDeg(heading);dbg();return}   // after a walk the corrected gyro stays better than the compass
 if(t-hdgT<3000)return;heading=d;setDeg(heading);dbg()};
let hdgT=0,kf=null;
// Kalman filter: blends each new fix with the previous estimate according to accuracy
function smooth(lat,lon,a,spd){const t=Date.now(),walking=spd>.6||t-lastStepT<3000;
 if(!kf||t-kf.t>30000){kf={lat,lon,v:a*a,t};return{lat,lon,acc:a}}
 kf.v+=Math.max(0,(t-kf.t)/1000)*(walking?4:.15);kf.t=t;const K=kf.v/(kf.v+a*a);   // standing still: average the fixes
 kf.lat+=K*(lat-kf.lat);kf.lon+=K*(lon-kf.lon);kf.v=Math.max((1-K)*kf.v,(a*.35)**2);return{lat:kf.lat,lon:kf.lon,acc:Math.max(a*.6,Math.sqrt(kf.v))}}
// snap to the nearest outdoor path when it is within the GPS error (like Google's snap-to-road)
const roads=DATA.paths.features.filter(f=>f.properties.floor===0).flatMap(f=>f.geometry.coordinates.slice(1).map((c,i)=>[f.geometry.coordinates[i],c]));
function snap(lon,lat,a){let best=null;
 for(const[p,q]of roads){const x=(q[0]-p[0])*109259,y=(q[1]-p[1])*110615,px=(lon-p[0])*109259,py=(lat-p[1])*110615;
  const t=Math.max(0,Math.min(1,(px*x+py*y)/(x*x+y*y||1))),d=Math.hypot(px-t*x,py-t*y);
  if(!best||d<best.d)best={d,c:[p[0]+(q[0]-p[0])*t,p[1]+(q[1]-p[1])*t]}}
 return best&&best.d<=Math.max(5,Math.min(a,15))?best.c:[lon,lat]}
const fixOk=View.gate();
window.onLoc=(lat,lon,a,brg,spd,prov,age=0)=>{
 if(!fixOk(lat,lon,a,Date.now()-age))return;
 if(watchArrival(lon,lat,a,spd))return;
 if(live){gpsFix(lon,lat,a,brg,spd,Date.now()-age);return}
 if(spd>1&&brg>=0&&a<25){heading=brg;hdgT=Date.now();setDeg(heading)} // moving: use direction of travel like Google Maps
 if(anchor||(parked>=0&&steps-parked<20))return;if(me&&still(spd)&&!(a<acc*.6))return;const first=!me,k=smooth(lat,lon,a,spd);
 me=snap(k.lon,k.lat,k.acc);acc=k.acc;
 if(first){ensureMe(me);
  ring2=L.circle(ll(me),{radius:acc,weight:1,color:'#12a150',fillOpacity:.08,interactive:false}).addTo(map);
  $('from').add(new Option('My location (live GPS)','me'),0);$('from').value='me'}
 showMe(me);setDeg(heading);ring2&&ring2.setLatLng(ll(me)).setRadius(acc);
 if(first)followMe(19);
 if(!route)$('nav').textContent='GPS ±'+Math.round(acc)+' m ('+prov+')'+(acc>15?'. Move into open sky for a better fix.':'')};
window.onGpsError=m=>{$('nav').textContent=m};
$('gps').onclick=()=>{parked=-1;if(anchor){anchor=null;me=null;dropMe();const o=$('from').querySelector('[value=qr]');if(o)o.remove()}if(me)followMe(Math.max(map.getZoom(),19));else $('nav').textContent='Waiting for GPS…';Android.startGps()};
// ---- QR scan: sets an exact start point (GPS cannot do this indoors) ----
let stream=null,scanning=false,anchor=null;
function stopScan(){scanning=false;if(stream)stream.getTracks().forEach(t=>t.stop());stream=null;$('scan').style.display='none'}
function atPlace(p){const pd=dest&&route?dest:null;
 if(live&&T&&!wait)for(const g of segs)if(g.stage===stage&&g.f===p.floor){const d=R.M(g.a,p.c),e=R.M(p.c,g.b);if(d+e-g.len<.5&&Math.abs(g.s0+d-T.s)<20){T.pin(g.s0+d,.4);break}}
anchor=p;me=[p.c[0],p.c[1]];acc=1;route=null;live=false;floor=p.floor;$('myf').value=p.floor;
 if(!$('from').querySelector('[value=qr]'))$('from').add(new Option('','qr'),0);
 const o=$('from').querySelector('[value=qr]');o.text='I am here: '+label(p);$('from').value='qr';
 dropMe();if(ring2){ring2.remove();ring2=null}
 showMe(me);setDeg(heading);
 draw();userZoom=false;followMe(21);$('out').innerHTML='';
 $('nav').textContent='You are at '+label(p)+'. Now choose your destination in “To” and tap Show route.';if(pd){$('to').value=pd.id;go()}else $('to').focus();Android.startGps()}
function tick(){if(!scanning)return;const v=$('vid');
 if(v.readyState>=2&&v.videoWidth){const c=document.createElement('canvas'),k=Math.min(1,640/v.videoWidth);c.width=v.videoWidth*k;c.height=v.videoHeight*k;
  const x=c.getContext('2d');x.drawImage(v,0,0,c.width,c.height);const d=x.getImageData(0,0,c.width,c.height),r=jsQR(d.data,c.width,c.height);
  if(r){const m=/^KPRIET:(\d+)$/.exec(r.data),p=m&&(R.places.find(q=>q.fid===+m[1])||R.places.find(q=>q.fid===DATA.oldQr[m[1]]));
   if(p){stopScan();atPlace(p);return}$('smsg').textContent=m?'This old QR code is not on the new map. Print the new codes.':'That is not a KPRIET location QR. Try another.'}}
 setTimeout(tick,150)}
$('qr2').onclick=()=>$('qr').onclick();
$('qr').onclick=async()=>{try{stream=await navigator.mediaDevices.getUserMedia({video:{facingMode:'environment'}});
  $('vid').srcObject=stream;await $('vid').play();$('scan').style.display='flex';$('smsg').textContent='Point the camera at a KPRIET location QR code';scanning=true;tick()}
 catch(e){$('nav').textContent='Camera not available. Allow Camera permission for this app.'}};
$('sx').onclick=stopScan;
try{if(localStorage.getItem('kpriet_north'))View.mode(true,false)}catch(e){}
View.fit(R.places.map(p=>ll(p.c)));ui();
draw();

let calMode = false, calSteps = 0;

// Load saved custom step length on startup
const savedStride = parseFloat(localStorage.getItem('kpriet_stride'));
if (savedStride >= 0.3 && savedStride <= 2.0) {
  $('stride').value = savedStride.toFixed(2);strideSd=.06;
}

// Manual Save button so user can type any exact step length in metres
$('saveStride').onclick = () => {
  const v = parseFloat($('stride').value);
  if (!v || v < 0.3 || v > 2.0) {
    $('nav').textContent = 'Enter a step length between 0.30 m and 2.00 m.';
    return;
  }
  localStorage.setItem('kpriet_stride', v.toFixed(2));
  $('stride').value = v.toFixed(2);strideSd=.05;if(T)T.setStride(v,.05);
  $('nav').textContent = 'Saved custom step length: ' + v.toFixed(2) + ' m';
};

// Auto-Calibrate button (walk a known distance, e.g., 10 m)
$('calBtn').onclick = () => {
  if (!calMode) {
    calMode = true;
    calSteps = 0;
    $('calBtn').textContent = 'Stop (0)';
    $('calBtn').className = 'on';
    $('nav').textContent = 'Calibration: walk 10 m normally, then tap Stop.';
  } else {
    calMode = false;
    $('calBtn').textContent = 'Calibrate';
    $('calBtn').className = '';
    if (calSteps < 3) {
      $('nav').textContent = 'Need at least 3 steps to calibrate.';
      return;
    }
    const dist = parseFloat(prompt('How many metres did you walk?', '10'));
    if (!dist || dist <= 0) return;
    const stride = Math.max(0.3, Math.min(2.0, dist / calSteps));
    localStorage.setItem('kpriet_stride', stride.toFixed(2));
    $('stride').value = stride.toFixed(2);strideSd=.04;if(T)T.setStride(stride,.04);
    $('nav').textContent = 'Saved step length: ' + stride.toFixed(2) + ' m (' + calSteps + ' steps)';
  }
};

// ---- voice: speaks turns, floor changes and arrival from the navigation bar text ----
let intro='',said='',lastDist=0;
function say(t){if(t&&window.Android&&Android.speak)Android.speak(t.replace(/(\d+) m\b/g,'$1 metres').replace(/\bWC\b/g,'washroom').replace(/\b(II|III|IV)\b/g,r=>({II:'second year',III:'third year',IV:'fourth year'})[r]))}
function announce(){
 const t=$('nav').textContent;let key='',text='',m;
 if((m=/^\d+ m left\. (?:In (\d+) m (.+?)|(Turn .+?|Take .+?) now|Go straight)(\. Wrong way\? Turn around\.)?$/.exec(t))){
  if(m[3]){m[1]=0;m[2]=m[3][0].toLowerCase()+m[3].slice(1)}
  if(m[4]){key='wrong';text='Wrong way. Turn around.'}
  else if(!m[2]){key='straight';text='Go straight.'}
  else{const d=+m[1],near=d<=4;
   // the same kind of turn again further ahead counts as a new instruction
   if(d>lastDist+5&&said==='now:'+m[2])said='';
   lastDist=d;key=(near?'now:':'soon:')+m[2];
   if(near?/^take /.test(m[2]):said==='now:'+m[2])return;
   text=near?m[2]+' now.':'In '+d+' m, '+m[2]+'.'}}
 else if(/^(Take |You have arrived|You are at )/.test(t)){key=t;text=t.split(/[.(]/)[0]+'.'}
 else return;
 if(key===said&&!intro)return;
 said=key;
 if($('voice').checked)say(intro+text);
 intro='';
}
new MutationObserver(announce).observe($('nav'),{childList:true,characterData:true,subtree:true});
$('speak2').onclick=()=>$('speak').onclick();
$('speak').onclick=()=>say($('nav').textContent.replace(/ \(wait.*?\)/,'')||'Choose a destination and tap Show route.');
