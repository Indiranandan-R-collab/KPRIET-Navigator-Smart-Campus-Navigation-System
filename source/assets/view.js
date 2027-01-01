// Camera and motion filters. The map turns under the arrow, so the arrow tip always points to the top (camera end) of the phone.
// The map is a square bigger than the window; every frame only moves and turns that square, which the phone's graphics chip does smoothly.
const View=(()=>{
const box=document.getElementById('mapbox'),el=document.getElementById('map'),meEl=document.getElementById('me'),svg=meEl.firstElementChild,MARGIN=140,rad=Math.PI/180;
const wrap=d=>((d+540)%360+360)%360-180;
let W=0,H=0,S=0,A={x:0,y:0},map=null,theta=0,extra=0,pivot={x:0,y:0},labelAt=1e9;
function size(){W=box.clientWidth||360;H=box.clientHeight||300;A={x:W/2,y:H*.6};S=2*Math.ceil(Math.hypot(W/2,H*.6)+MARGIN);el.style.width=el.style.height=S+'px';
 if(map){map.invalidateSize({animate:false,pan:false});}}
size();
// ---- filters ----
// critically damped spring: reaches the target smoothly, never overshoots, never jerks
function spring(o,target,time,dt){const w=2/time,x=o.x-target,e=Math.exp(-w*dt),q=(o.v+w*x)*dt;o.v=(o.v-w*q)*e;o.x=target+(x+q)*e;return o.x}
// One-Euro filter for the direction: very steady when the phone is still, quick when it really turns.
function direction(){let y=null,dv=0,t0=0;return{reset(){y=null},push(d,t){
  if(y===null||t-t0>1500){y=d;dv=0;t0=t;return y}
  const dt=(t-t0)/1000;if(dt<.004)return y;const e=wrap(d-y);
  t0=t;
  const al=c=>1/(1+1/(6.2832*c*dt));dv+=al(1)*(e/dt-dv);y=((y+al(.9+.035*Math.abs(dv))*e)%360+360)%360;return y}}}
// GPS outlier gate: a fix that would need running faster than 4 m/s is dropped, unless it repeats
function gate(){let l=null,bad=0;return(lat,lon,a,t)=>{if(l&&t-l.t<20000){const d=Math.hypot((lon-l.lon)*109259,(lat-l.lat)*110615);
  if(d>4*Math.max(1,(t-l.t)/1000)+.8*(a+l.a)&&++bad<4)return false}
  bad=0;l={lat,lon,a,t};return true}}
// ---- geometry ----
const turn=(x,y,deg)=>{const c=Math.cos(deg*rad),s=Math.sin(deg*rad);return{x:x*c-y*s,y:x*s+y*c}};
const point=c=>{const p=map.project([c[1],c[0]]),o=map.getPixelOrigin(),q=map._getMapPanePos();return{x:p.x-o.x+q.x,y:p.y-o.y+q.y}};
const screen=p=>{const q=turn(p.x-pivot.x,p.y-pivot.y,-theta);return{x:A.x+q.x,y:A.y+q.y}};
function paint(c,deg){
 el.style.transform='translate('+A.x+'px,'+A.y+'px) rotate('+(-theta)+'deg) translate('+(-pivot.x)+'px,'+(-pivot.y)+'px)';
 if(Math.abs(wrap(theta-labelAt))>1.5||labelAt>999){labelAt=theta;el.style.setProperty('--r',theta+'deg')}      // names stay readable
 if(c){const q=follow?A:screen(point(c));meEl.style.display='block';meEl.style.transform='translate('+q.x+'px,'+q.y+'px)';svg.style.transform='rotate('+(deg-theta)+'deg)'}else meEl.style.display='none'}
let follow=true,headUp=true;
function attach(m){map=m;pivot={x:S/2,y:S/2};
 // touches arrive in screen directions, the map is turned: turn them back
 m.mouseEventToContainerPoint=e=>{const r=box.getBoundingClientRect(),q=turn(e.clientX-r.left-A.x,e.clientY-r.top-A.y,theta);return L.point(pivot.x+q.x,pivot.y+q.y)};
 const old=L.Draggable.prototype._onMove;
 L.Draggable.include({_onMove(e){if(!this._startPoint||(e.touches&&e.touches.length>1))return old.call(this,e);const t=e.touches?e.touches[0]:e,q=turn(t.clientX-this._startPoint.x,t.clientY-this._startPoint.y,theta);
  this._parentScale={x:1,y:1};const f={clientX:this._startPoint.x+q.x,clientY:this._startPoint.y+q.y};
  return old.call(this,{type:e.type,target:e.target,srcElement:e.srcElement,preventDefault:()=>e.cancelable&&e.preventDefault(),stopPropagation:()=>e.stopPropagation(),touches:e.touches?[f]:undefined,...f})}});
 box.addEventListener('touchstart',e=>{if(e.touches.length>1&&follow&&last)centre(last)},true);
 new ResizeObserver(()=>{if(box.clientWidth!==W||box.clientHeight!==H){size();if(last&&follow)centre(last);paint(last,lastDeg)}}).observe(box)}
let last=null,lastDeg=0;
function centre(c,z){map.setView([c[1],c[0]],z===undefined?map.getZoom():z,{animate:false});pivot=follow?point(c):{x:S/2,y:S/2}}
// one frame: c = arrow position, deg = direction of the phone. Returns true while the camera is still turning into place.
function frame(c,deg,dt){last=c;lastDeg=deg;
 if(follow){const want=headUp?deg:0;extra*=Math.exp(-7*dt);if(Math.abs(extra)<.05)extra=0;theta=want+extra;
  if(!map._animatingZoom){let p=point(c);if(Math.abs(p.x-S/2)>MARGIN*.7||Math.abs(p.y-S/2)>MARGIN*.7){map.panBy([Math.round(p.x-S/2),Math.round(p.y-S/2)],{animate:false});p=point(c)}pivot=p}}
 paint(c,deg);return follow&&extra!==0}
function mode(f,h){const before=theta;follow=f;if(h!==undefined)headUp=h;extra=wrap(before-(headUp?lastDeg:0));map.options.touchZoom=map.options.doubleClickZoom=f?'center':true}
return{size,spring,direction,gate,attach,frame,paint,mode,centre,point,wrap,get S(){return S},get theta(){return theta},get follow(){return follow},get headUp(){return headUp},get last(){return last},
 clear(){last=null;paint(null,0)},redraw(){paint(last,lastDeg)},
 // north-up overview of some points, inside the visible window
 fit(pts,maxZoom=21){follow=false;extra=0;theta=0;map.options.touchZoom=map.options.doubleClickZoom=true;pivot={x:S/2,y:S/2};const x=S/2-W/2+28;
  map.fitBounds(pts,{paddingTopLeft:[x,S/2-A.y+28],paddingBottomRight:[x,S/2-(H-A.y)+28],maxZoom,animate:false});paint(last,lastDeg)},
 look(c,z){follow=false;extra=0;theta=0;centre(c,z);paint(last,lastDeg)}}
})();
