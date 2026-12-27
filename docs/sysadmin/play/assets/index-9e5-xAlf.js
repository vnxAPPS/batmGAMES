(function(){const n=document.createElement("link").relList;if(n&&n.supports&&n.supports("modulepreload"))return;for(const s of document.querySelectorAll('link[rel="modulepreload"]'))t(s);new MutationObserver(s=>{for(const o of s)if(o.type==="childList")for(const r of o.addedNodes)r.tagName==="LINK"&&r.rel==="modulepreload"&&t(r)}).observe(document,{childList:!0,subtree:!0});function e(s){const o={};return s.integrity&&(o.integrity=s.integrity),s.referrerPolicy&&(o.referrerPolicy=s.referrerPolicy),s.crossOrigin==="use-credentials"?o.credentials="include":s.crossOrigin==="anonymous"?o.credentials="omit":o.credentials="same-origin",o}function t(s){if(s.ep)return;s.ep=!0;const o=e(s);fetch(s.href,o)}})();const sn=Object.freeze([1,0,0,1,0,0]);function T(i,n){return[i[0]*n[0]+i[2]*n[1],i[1]*n[0]+i[3]*n[1],i[0]*n[2]+i[2]*n[3],i[1]*n[2]+i[3]*n[3],i[0]*n[4]+i[2]*n[5]+i[4],i[1]*n[4]+i[3]*n[5]+i[5]]}function H(i){const n=i[0]*i[3]-i[1]*i[2];if(!n)return null;const e=1/n;return[i[3]*e,-i[1]*e,-i[2]*e,i[0]*e,(i[2]*i[5]-i[3]*i[4])*e,(i[1]*i[4]-i[0]*i[5])*e]}function N(i,n,e){return[i[0]*n+i[2]*e+i[4],i[1]*n+i[3]*e+i[5]]}function an(i,n){if(!n)return null;const e=[N(i,n.x,n.y),N(i,n.x+n.w,n.y),N(i,n.x,n.y+n.h),N(i,n.x+n.w,n.y+n.h)];let t=1/0,s=1/0,o=-1/0,r=-1/0;for(const[l,a]of e)l<t&&(t=l),a<s&&(s=a),l>o&&(o=l),a>r&&(r=a);return{x:t,y:s,w:o-t,h:r-s}}function Gn(i,n){if(!i)return n;if(!n)return i;const e=Math.min(i.x,n.x),t=Math.min(i.y,n.y),s=Math.max(i.x+i.w,n.x+n.w),o=Math.max(i.y+i.h,n.y+n.h);return{x:e,y:t,w:s-e,h:o-t}}function on(i){return Math.max(Math.hypot(i[0],i[1]),Math.hypot(i[2],i[3]))}const G=Object.freeze([1,1,1,1,0,0,0,0]);function ce(i,n){return[i[0]*n[0],i[1]*n[1],i[2]*n[2],i[3]*n[3],i[0]*n[4]+i[4],i[1]*n[5]+i[5],i[2]*n[6]+i[6],i[3]*n[7]+i[7]]}function he(i){return i[0]===1&&i[1]===1&&i[2]===1&&i[4]===0&&i[5]===0&&i[6]===0&&i[7]===0}function B(i){return Math.max(0,Math.min(1,i[3]+i[7]/255))}class _n{constructor(){this.clear()}clear(){this.cmds=[],this.cur=null,this.fill=null,this.stroke=null,this.x=0,this.y=0,this.$bounds=null}$color(n,e){n=(+n||0)>>>0;const t=e===void 0?1:Math.max(0,Math.min(100,+e))/100;return`rgba(${n>>16&255},${n>>8&255},${n&255},${t})`}$start(){this.cur||(this.cur={fill:this.fill,stroke:this.stroke,path:[["M",this.x,this.y]]},this.cmds.push(this.cur))}beginFill(n,e){this.endFill(),this.fill=this.$color(n,e)}endFill(){this.cur=null,this.fill=null}lineStyle(n,e,t){this.cur=null,this.stroke=n==null?null:{w:Math.max(+n||0,1),c:this.$color(e,t)}}moveTo(n,e){this.x=+n||0,this.y=+e||0,this.cur=null,this.$grow(this.x,this.y)}lineTo(n,e){this.$start(),this.x=+n||0,this.y=+e||0,this.cur.path.push(["L",this.x,this.y]),this.$grow(this.x,this.y)}curveTo(n,e,t,s){this.$start(),this.x=+t||0,this.y=+s||0,this.cur.path.push(["Q",+n||0,+e||0,this.x,this.y]),this.$grow(+n||0,+e||0),this.$grow(this.x,this.y)}$grow(n,e){const t=this.$bounds;if(!t){this.$bounds={x0:n,y0:e,x1:n,y1:e};return}n<t.x0&&(t.x0=n),e<t.y0&&(t.y0=e),n>t.x1&&(t.x1=n),e>t.y1&&(t.y1=e)}bounds(){const n=this.$bounds;return n?{x:n.x0,y:n.y0,w:n.x1-n.x0,h:n.y1-n.y0}:null}$path(n){const e=new Path2D;for(const t of n.path)t[0]==="M"?e.moveTo(t[1],t[2]):t[0]==="L"?e.lineTo(t[1],t[2]):e.quadraticCurveTo(t[1],t[2],t[3],t[4]);return e}render(n){for(const e of this.cmds){const t=this.$path(e);e.fill&&(n.fillStyle=e.fill,n.fill(t)),e.stroke&&(n.strokeStyle=e.stroke.c,n.lineWidth=e.stroke.w,n.stroke(t))}}hit(n){const e=this.$bounds;if(!e)return!1;const[t,s]=n;if(t<e.x0||s<e.y0||t>e.x1||s>e.y1)return!1;const o=_n.$hitCtx||(_n.$hitCtx=new OffscreenCanvas(1,1).getContext("2d"));for(const r of this.cmds)if(r.fill&&o.isPointInPath(this.$path(r),t,s))return!0;return!1}}const Q=-16384;let me=0;class Y{constructor(n,e,t){this.$player=n,this.$def=e,this.$id=t,this.$parent=null,this.$depth=0,this.$name="",this.$m=sn.slice(),this.$cx=G.slice(),this.$visible=!0,this.$filters=null,this.$blend=0,this.$clipDepth=0,this.$ratio=0,this.$timeline=!1,this.$placeFrame=0,this.$scripted=!1,this.$removed=!1,this.$raw=this,this.$self=this,this.$rot=null}get _x(){return this.$m[4]}set _x(n){n=+n,isFinite(n)&&(this.$m[4]=n,this.$scripted=!0)}get _y(){return this.$m[5]}set _y(n){n=+n,isFinite(n)&&(this.$m[5]=n,this.$scripted=!0)}$decomp(){const n=this.$m,e=Math.hypot(n[0],n[1]),t=Math.hypot(n[2],n[3])*(n[0]*n[3]-n[1]*n[2]<0?-1:1),s=Math.atan2(n[1],n[0]),o=Math.atan2(-n[2],n[3])-s;return{sx:e,sy:t,rot:s,skew:o}}$recompose(n){const e=this.$m,t=Math.cos(n.rot),s=Math.sin(n.rot),o=Math.cos(n.rot+n.skew),r=Math.sin(n.rot+n.skew);e[0]=n.sx*t,e[1]=n.sx*s,e[2]=-n.sy*r,e[3]=n.sy*o,this.$scripted=!0}get _xscale(){return this.$decomp().sx*100}set _xscale(n){if(n=+n,!isFinite(n))return;const e=this.$decomp();e.sx=n/100,this.$recompose(e)}get _yscale(){return this.$decomp().sy*100}set _yscale(n){if(n=+n,!isFinite(n))return;const e=this.$decomp();e.sy=n/100,this.$recompose(e)}get _rotation(){return this.$decomp().rot*180/Math.PI}set _rotation(n){if(n=+n,!isFinite(n))return;n=(n%360+540)%360-180;const e=this.$decomp();e.rot=n*Math.PI/180,this.$recompose(e)}get _alpha(){return this.$cx[3]*100}set _alpha(n){n=+n,isFinite(n)&&(this.$cx=this.$cx.slice(),this.$cx[3]=n/100,this.$scripted=!0)}get _visible(){return this.$visible}set _visible(n){this.$visible=!!n}get _name(){return this.$name}set _name(n){this.$rename(String(n))}get _parent(){return this.$parent?this.$parent.$self:void 0}get _root(){return this.$player.root.$self}get _target(){const n=[];let e=this;for(;e&&e.$parent;)n.unshift(e.$name),e=e.$parent;return"/"+n.join("/")}get _width(){const n=this.$boundsIn(this.$parent?this.$m:sn);return n?n.w:0}set _width(n){if(n=+n,!isFinite(n))return;const e=this.$localBounds();if(!e||!e.w)return;const t=this.$decomp();t.sx=n/e.w*Math.sign(t.sx||1),this.$recompose(t)}get _height(){const n=this.$boundsIn(this.$parent?this.$m:sn);return n?n.h:0}set _height(n){if(n=+n,!isFinite(n))return;const e=this.$localBounds();if(!e||!e.h)return;const t=this.$decomp();t.sy=n/e.h*Math.sign(t.sy||1),this.$recompose(t)}get _xmouse(){return this.globalToLocalPt(this.$player.mouseX,this.$player.mouseY)[0]}get _ymouse(){return this.globalToLocalPt(this.$player.mouseX,this.$player.mouseY)[1]}toString(){const n=[];let e=this;for(;e&&e.$parent;)n.unshift(e.$name),e=e.$parent;return"_level0"+(n.length?"."+n.join("."):"")}$rename(n){this.$parent?this.$parent.$renameChild(this,n):this.$name=n}$worldMatrix(){let n=this.$m,e=this.$parent;for(;e;)n=T(e.$m,n),e=e.$parent;return n}$localBounds(){return null}$boundsIn(n){return an(n,this.$localBounds())}globalToLocalPt(n,e){const t=H(this.$worldMatrix());return t?N(t,n,e):[n,e]}localToGlobalPt(n,e){return N(this.$worldMatrix(),n,e)}$hitPoint(n,e){return!1}$applyPlace(n,e){n.m&&(e||!this.$scripted)&&(this.$m=n.m.slice()),n.cx&&(e||!this.$scripted)&&(this.$cx=n.cx.slice()),e&&!n.cx&&(this.$cx=G.slice()),n.r!==void 0&&(this.$ratio=n.r),n.f!==void 0&&(this.$filters=n.f),n.bm!==void 0&&(this.$blend=n.bm),n.cd!==void 0&&(this.$clipDepth=n.cd),n.vis!==void 0&&(this.$visible=!!n.vis)}$unload(){this.$removed=!0}}class rn extends Y{$localBounds(){const n=this.$def;return{x:n.x,y:n.y,w:n.w,h:n.h}}$hitPoint(n,e){const t=H(this.$worldMatrix());if(!t)return!1;const[s,o]=N(t,n,e),r=this.$def;return s<r.x||o<r.y||s>r.x+r.w||o>r.y+r.h?!1:this.$player.assets.shapeHit(this.$id,s-r.x,o-r.y)}}class Kn extends Y{$localBounds(){return{x:0,y:0,w:this.$def.w,h:this.$def.h}}}const pe={get(i,n,e){if(typeof n=="symbol"||n in i)return Reflect.get(i,n,e);const t=i.$byName.get(n);return t?t.$self:void 0},set(i,n,e,t){return typeof n=="symbol"||n in i?Reflect.set(i,n,e,t):(i[n]=e,!0)},has(i,n){return n in i||i.$byName.has(n)}};class S extends Y{constructor(n,e,t){super(n,e,t),this.$frame=0,this.$playing=!0,this.$children=[],this.$byName=new Map,this.$tl=new Map,this.$detached=new Set,this.$graphics=null,this.$mask=null,this.$maskOf=null,this.$clipActions=null,this.$enabled=!0,this.$stream=null,this.$createdTick=n.tick,this.$scope=null;const s=new Proxy(this,pe);return this.$self=s,s}get _currentframe(){return Math.max(1,this.$frame)}get _totalframes(){return this.$def.n||1}get _framesloaded(){return this.$def.n||1}get enabled(){return this.$enabled}set enabled(n){this.$enabled=!!n}get _droptarget(){return this.$player.dropTarget(this)}$sortChildren(){this.$children.sort((n,e)=>n.$depth-e.$depth)}$childAt(n){return this.$children.find(e=>e.$depth===n)}$addChild(n,e,t){n.$parent=this,n.$depth=e,n.$name=t;const s=this.$childAt(e);return s&&this.$removeChild(s),this.$children.push(n),this.$sortChildren(),t&&this.$byName.set(t,n),n}$removeChild(n){n&&n.$raw&&n.$raw!==n&&(n=n.$raw);const e=this.$children.indexOf(n);if(e>=0&&this.$children.splice(e,1),n.$name&&this.$byName.get(n.$name)===n){this.$byName.delete(n.$name);const t=this.$children.find(s=>s.$name===n.$name);t&&this.$byName.set(n.$name,t)}n.$unload(),n.$parent=null}$renameChild(n,e){n.$name&&this.$byName.get(n.$name)===n&&this.$byName.delete(n.$name),n.$name=e,e&&this.$byName.set(e,n)}$unload(){if(!this.$removed){this.$removed=!0,this.$player.sound.stopStream(this),this.$player.dispatchClipEvent(this,"unload"),typeof this.$self.onUnload=="function"&&this.$player.callHandler(this.$self,"onUnload");for(const n of this.$children)n.$unload()}}$init(){this.$gotoFrame(1,!0,!0)}$advance(){if(!this.$playing||this.$removed)return;const n=this.$def.n||1;if(n<=1){this.$frame===0&&this.$gotoFrame(1,!0,!0);return}let e=this.$frame+1;e>n&&(e=1),this.$gotoFrame(e,!0,!1,!0)}$labelFrame(n){if(typeof n=="number")return n;if(typeof n=="string"){const t=this.$def.labels&&this.$def.labels[n];if(t)return t;const s=Number(n);return!isNaN(s)&&n.trim()!==""?s:null}const e=Number(n);return isNaN(e)?null:e}$gotoFrame(n,e,t=!1,s=!1){const o=this.$def.n||1;let r=Math.floor(n);if(r>=1||(r=1),r>o&&(r=o),this.$playing=e,r===this.$frame&&!t)return;const l=this.$def.frames||[];let a,_;r>this.$frame&&!t?(a=this.$tl,_=this.$frame+1):(a=new Map,_=1);const c=[],p=[];for(let g=_;g<=r;g++){const w=l[g-1]||[];for(const f of w)switch(f[0]){case"p":{const k=f[1],h=a.get(k.d);if(k.c!==void 0&&(!k.mv||!h||h.c!==k.c)){const m=k.mv&&h?{...h}:{};a.set(k.d,Object.assign(m,k,{pf:g}))}else h&&a.set(k.d,Object.assign({...h},k,{c:h.c,pf:h.pf}));break}case"x":a.delete(f[1]);break;case"a":g===r&&c.push(f[1]);break;case"s":g===r&&p.push(f);break}}this.$tl=a;const d=this.$frame;this.$frame=r;const u=this.$reconcile(a);for(const g of p)this.$player.sound.startEvent(g[1],g[2],this);this.$player.sound.syncStream(this,d,s);for(const g of c)this.$player.queueFrameAction(this,r,g);for(const g of u)(g instanceof S||g.$raw instanceof S)&&g.$raw.$afterCreate()}$afterCreate(){this.$player.dispatchClipEvent(this,"load"),this.$init()}$reconcile(n){const e=[],t=this.$id;for(const s of this.$children.slice()){if(!s.$timeline)continue;const o=s.$depth-Q,r=n.get(o);(!r||r.c!==s.$id||r.pf!==s.$placeFrame)&&this.$removeChild(s)}for(const[s,o]of n){const r=s+Q;let l=this.$children.find(p=>p.$timeline&&p.$depth===r);if(l){l.$raw.$applyPlace(o,!1),o.n&&l.$name!==o.n&&this.$renameChild(l.$raw,o.n);continue}if(this.$detached.has(s+":"+o.pf))continue;const a=this.$player.instantiate(o.c);if(!a)continue;const _=a.$raw;_.$timeline=!0,_.$placeFrame=o.pf,_.$applyPlace(o,!0),this.$addChild(_,r,o.n||"instance"+ ++me),_.$createdTick=this.$player.tick;const c=this.$player.scripts.clips[t+":"+o.pf+":"+s];c&&(_.$clipActions=c,this.$player.dispatchClipEvent(_,"initialize")),e.push(a)}return e}play(){this.$playing=!0,this.$player.sound.resumeStream(this)}stop(){this.$playing=!1,this.$player.sound.pauseStream(this)}gotoAndPlay(n){const e=this.$labelFrame(n);e!==null&&this.$gotoFrame(e,!0)}gotoAndStop(n){const e=this.$labelFrame(n);e!==null&&this.$gotoFrame(e,!1)}nextFrame(){this.$gotoFrame(this.$frame+1,!1)}prevFrame(){this.$gotoFrame(this.$frame-1,!1)}getDepth(){return this.$depth}getNextHighestDepth(){let n=-1;for(const e of this.$children)e.$depth>n&&(n=e.$depth);return n+1}getInstanceAtDepth(n){const e=this.$childAt(n);return e?e.$self:void 0}swapDepths(n){const e=this.$parent;if(!e)return;let t,s=null;if(n&&typeof n=="object"){if(s=n.$raw,!s||s.$parent!==e)return;t=s.$depth}else{if(t=Math.floor(+n),!isFinite(t))return;s=e.$childAt(t)||null}if(s===this)return;const o=this.$depth;this.$timeline&&(e.$detached.add(o-Q+":"+this.$placeFrame),this.$timeline=!1),this.$depth=t,s&&(s.$timeline&&(e.$detached.add(s.$depth-Q+":"+s.$placeFrame),s.$timeline=!1),s.$depth=o),e.$sortChildren()}attachMovie(n,e,t,s){const o=this.$player.movie.exports[n];if(o===void 0)return;const r=this.$player.instantiate(o);if(!r)return;const l=r.$raw;return this.$addChild(l,Math.floor(+t)||0,String(e)),s&&typeof s=="object"&&Object.assign(r,s),l instanceof S&&l.$afterCreate(),r}createEmptyMovieClip(n,e){const t=new S(this.$player,{n:1,frames:[]},-1),s=t.$raw;return this.$addChild(s,Math.floor(+e)||0,String(n)),s.$frame=1,t}createTextField(n,e,t,s,o,r){const l=this.$player.makeTextField(null);return l.$m=[1,0,0,1,+t||0,+s||0],l.$w=+o||0,l.$h=+r||0,this.$addChild(l,Math.floor(+e)||0,String(n)),l}duplicateMovieClip(n,e,t){const s=this.$parent;if(!s)return;const o=this.$player.instantiate(this.$id);if(!o)return;const r=o.$raw;return r.$m=this.$m.slice(),r.$cx=this.$cx.slice(),r.$clipActions=this.$clipActions,s.$addChild(r,Math.floor(+e)||0,String(n)),t&&typeof t=="object"&&Object.assign(o,t),r instanceof S&&r.$afterCreate(),o}removeMovieClip(){const n=this.$raw||this;n.$parent&&n.$depth>=0&&n.$parent.$removeChild(n)}unloadMovie(){for(const n of this.$children.slice())this.$removeChild(n)}setMask(n){this.$mask&&(this.$mask.$maskOf=null),n&&n.$raw?(this.$mask=n.$raw,n.$raw.$maskOf=this):this.$mask=null}getBounds(n){let e=this.$worldMatrix();if(n&&n.$raw){const s=H(n.$raw.$worldMatrix());s&&(e=T(s,e))}const t=an(e,this.$localBounds());return t?{xMin:t.x,yMin:t.y,xMax:t.x+t.w,yMax:t.y+t.h}:{xMin:0,yMin:0,xMax:0,yMax:0}}hitTest(n,e,t){if(n&&typeof n=="object"){const r=n.$raw;if(!r)return!1;const l=this.$boundsIn(this.$worldMatrix()),a=r.$boundsIn(r.$worldMatrix());return!l||!a?!1:l.x<a.x+a.w&&a.x<l.x+l.w&&l.y<a.y+a.h&&a.y<l.y+l.h}const s=this.$player.stageToWorld(+n,+e);if(t)return this.$hitPoint(s[0],s[1]);const o=this.$boundsIn(this.$worldMatrix());return!!o&&s[0]>=o.x&&s[0]<=o.x+o.w&&s[1]>=o.y&&s[1]<=o.y+o.h}localToGlobal(n){if(!n)return;const e=N(this.$worldMatrix(),+n.x||0,+n.y||0);n.x=e[0],n.y=e[1]}globalToLocal(n){if(!n)return;const e=this.globalToLocalPt(+n.x||0,+n.y||0);n.x=e[0],n.y=e[1]}startDrag(n,e,t,s,o,r){if(n&&typeof n=="object"||typeof n=="string"){const l=typeof n=="string"?this.$player.avm.evalPath(n):n,a=l&&l.$raw;a&&a.startDrag&&a.startDrag(e,t,s,o,r);return}this.$player.startDrag(this,!!n,e,t,s,o)}stopDrag(){this.$player.stopDrag()}getBytesLoaded(){return 1}getBytesTotal(){return 1}loadMovie(){}getURL(n,e){this.$player.avm.getURL(n,e)}get $g(){return this.$graphics||(this.$graphics=new _n)}clear(){this.$graphics&&this.$graphics.clear()}beginFill(n,e){this.$g.beginFill(n,e)}endFill(){this.$g.endFill()}lineStyle(n,e,t){this.$g.lineStyle(n,e,t)}moveTo(n,e){this.$g.moveTo(n,e)}lineTo(n,e){this.$g.lineTo(n,e)}curveTo(n,e,t,s){this.$g.curveTo(n,e,t,s)}$localBounds(){let n=this.$graphics?this.$graphics.bounds():null;for(const e of this.$children)e.$maskOf||(n=Gn(n,e.$boundsIn(e.$m)));return n}$hitPoint(n,e){if(!this.$visible||this.$mask&&!this.$mask.$hitPoint(n,e))return!1;if(this.$graphics&&this.$graphics.hit(this.globalToLocalPt(n,e)))return!0;for(let t=this.$children.length-1;t>=0;t--){const s=this.$children[t];if(!(s.$clipDepth||s.$maskOf)&&s.$visible&&s.$hitPoint(n,e))return!0}return!1}}class M extends Y{constructor(n,e,t){super(n,e,t),this.$state="u",this.$children=[],this.$records=[],this.$enabled=!0,this.useHandCursor=!0;for(const s of e.recs)this.$records.push({rec:s,inst:null,hit:null});this.$records.sort((s,o)=>s.rec.d-o.rec.d);for(const s of this.$records)s.rec.s.includes("h")&&(s.hit=this.$make(s.rec));this.$created=!1}$make(n){const e=this.$player.instantiate(n.c);if(!e)return null;const t=e.$raw;return t.$m=n.m?n.m.slice():sn.slice(),n.cx&&(t.$cx=n.cx.slice()),n.f&&(t.$filters=n.f),t.$parent=this,t.$depth=n.d,t.$name="",t}get enabled(){return this.$enabled}set enabled(n){this.$enabled=!!n}$ensureInit(){if(!this.$created){this.$created=!0;for(const n of this.$records)n.hit instanceof S&&n.hit.$init();this.$sync()}}$sync(){if(!this.$removed)for(const n of this.$records){const e=n.rec.s.includes(this.$state);e&&!n.inst?(n.inst=this.$make(n.rec),n.inst instanceof S&&n.inst.$afterCreate()):!e&&n.inst&&(n.inst.$unload(),n.inst=null)}}$setState(n){n!==this.$state&&(this.$state=n,this.$created&&this.$sync())}get $visibleChildren(){return this.$created||this.$ensureInit(),this.$records.filter(n=>n.inst).map(n=>n.inst)}get $allChildren(){return this.$records.filter(n=>n.inst).map(n=>n.inst)}$localBounds(){let n=null;for(const e of this.$visibleChildren)n=Gn(n,e.$boundsIn(e.$m));return n}$hitPoint(n,e){if(!this.$visible)return!1;for(const{hit:t}of this.$records)if(t&&t.$hitPoint(n,e))return!0;return!1}$unload(){this.$removed=!0;for(const n of this.$allChildren)n.$unload();for(const n of this.$records)n.hit&&n.hit.$unload()}}const de=2;function fe(i){return i?i.replace(/\\(r|n|t|\\|")/g,(n,e)=>({r:"\r",n:`
`,t:"	","\\":"\\",'"':'"'})[e]):""}function ue(i){return i.replace(/&(lt|gt|amp|quot|apos|nbsp|#\d+);/g,(n,e)=>e[0]==="#"?String.fromCharCode(+e.slice(1)):{lt:"<",gt:">",amp:"&",quot:'"',apos:"'",nbsp:" "}[e])}function In(i,n){const e=[];let t={align:n.align,runs:[]};const s=[{...n}],o=/<\/?([a-zA-Z]+)([^>]*)>|([^<]+)/g;let r;const l=(_,c)=>{const p=new RegExp(c+'\\s*=\\s*"([^"]*)"',"i").exec(_)||new RegExp(c+"\\s*=\\s*'([^']*)'","i").exec(_);return p?p[1]:null},a=()=>{e.push(t),t={align:t.align,runs:[]}};for(;r=o.exec(i);){if(r[3]!==void 0){ue(r[3]).split(/\r\n|\r|\n/).forEach((w,f)=>{f>0&&a(),w&&t.runs.push({text:w,style:{...s[s.length-1]}})});continue}const _=r[1].toLowerCase(),c=r[0][1]==="/",p=s[s.length-1];if(_==="br"){a();continue}if(_==="p"||_==="li"){if(c)a();else{t.runs.length&&a();const u=l(r[2],"align");u&&(t.align={left:0,right:1,center:2,justify:3}[u.toLowerCase()]??0)}continue}if(c){s.length>1&&["font","b","i","u","a","span","textformat"].includes(_)&&s.pop();continue}const d={...p};if(_==="font"){const u=l(r[2],"face");u&&(d.face=u);const g=l(r[2],"size");g&&(d.size=+g);const w=l(r[2],"color");w&&(d.color=w);const f=l(r[2],"letterSpacing");f&&(d.letterSpacing=+f)}else if(_==="b")d.bold=!0;else if(_==="i")d.italic=!0;else if(_==="u")d.underline=!0;else if(!["a","span","textformat"].includes(_))continue;s.push(d)}return(t.runs.length||!e.length)&&e.push(t),e}function X(i){return typeof i=="string"?i:Array.isArray(i)?`rgba(${i[0]},${i[1]},${i[2]},${(i[3]??255)/255})`:(i=(+i||0)>>>0,`rgb(${i>>16&255},${i>>8&255},${i&255})`)}class P extends Y{constructor(n,e,t){super(n,e||{},t??-1);const s=e||{};this.$w=s.w??100,this.$h=s.h??20,this.$ox=s.x??0,this.$oy=s.y??0,this.html=!!s.html,this.multiline=!!s.multiline,this.wordWrap=!!s.wrap,this.selectable=!s.noSelect,this.border=!!s.border,this.background=!1,this.backgroundColor=16777215,this.borderColor=0,this.password=!!s.password,this.type=s.readOnly===!1&&s.t?"input":"dynamic",s.t==="edit"&&!s.readOnly&&(this.type="input"),this.$autoSize=s.autoSize?"left":"none",this.variable=s.var||null,this.maxChars=null,this.restrict=null,this.embedFonts=!!s.useOutlines;const o=s.font!=null?n.movie.fonts[s.font]:null,r=s.font!=null?n.assets.fieldStyle(s.font):null;if(this.$pad=r?r.pad:de,this.$fit=!!(r&&r.fit),r&&r.bg!=null&&(this.background=!0,this.backgroundColor=r.bg),r&&r.border!=null&&(this.borderColor=r.border),r&&r.grow){const[a,_,c,p]=r.grow;this.$ox-=a,this.$oy-=_,this.$w+=a+c,this.$h+=_+p}this.$fmt={face:o?n.assets.fontFamily(s.font,o):"Arial",size:r?Math.round((s.size??12)*r.scale):s.size??12,color:s.color?X(s.color):"#000",bold:o?!!o.bold:!1,italic:o?!!o.italic:!1,align:s.align??0,leading:s.leading??0,letterSpacing:0},this.$newFmt=null,this.$text="",this.$htmlText="",this.$layoutCache=null;const l=fe(s.text||"");this.html?this.htmlText=l:this.text=l}get _width(){return this.$layout().w*Math.hypot(this.$m[0],this.$m[1])}set _width(n){n=+n,isFinite(n)&&(this.$w=n,this.$layoutCache=null)}get _height(){return this.$layout().h*Math.hypot(this.$m[2],this.$m[3])}set _height(n){n=+n,isFinite(n)&&(this.$h=n,this.$layoutCache=null)}get autoSize(){return this.$autoSize}set autoSize(n){n===!0&&(n="left"),(n===!1||n===null||n===void 0)&&(n="none"),this.$autoSize=String(n),this.$layoutCache=null}get textColor(){return this.$fmt.color}set textColor(n){this.$fmt.color=X(n),this.$layoutCache=null}get length(){return this.text.length}$boundValue(){if(!this.variable||!this.$parent)return;const n=this.variable.split(/[.:]/);let e=this.$parent.$self;for(let s=0;s<n.length-1&&e;s++)e=e[n[s]];return e?e[n[n.length-1]]:void 0}get text(){if(this.variable){const n=this.$boundValue();if(n!==void 0)return String(n)}return this.$text}set text(n){if(n=n===void 0?"undefined":String(n),this.variable&&this.$parent){const e=this.variable.split(/[.:]/);let t=this.$parent.$self;for(let s=0;s<e.length-1&&t;s++)t=t[e[s]];t&&(t[e[e.length-1]]=n)}this.$text=n.replace(/\r\n|\n/g,"\r"),this.$htmlText=null,this.$newFmt&&Object.assign(this.$fmt,this.$newFmt),this.$layoutCache=null}get htmlText(){return this.$htmlText!=null&&this.html?this.$htmlText:this.text}set htmlText(n){if(n=n===void 0?"":String(n),!this.html){this.text=n;return}this.$htmlText=n,this.$text=In(n,this.$fmt).map(e=>e.runs.map(t=>t.text).join("")).join("\r"),this.$layoutCache=null}setTextFormat(n,e,t){const s=[n,e,t].find(o=>o&&typeof o=="object");s&&this.$applyFmt(this.$fmt,s),this.$layoutCache=null}setNewTextFormat(n){n&&(this.$newFmt=this.$newFmt||{},this.$applyFmt(this.$fmt,n),this.$layoutCache=null)}getTextFormat(){return{...this.$fmt}}getNewTextFormat(){return{...this.$fmt}}$applyFmt(n,e){e.font!=null&&(n.face=this.$player.assets.deviceFont(e.font)),e.size!=null&&(n.size=+e.size),e.color!=null&&(n.color=X(e.color)),e.bold!=null&&(n.bold=!!e.bold),e.italic!=null&&(n.italic=!!e.italic),e.align!=null&&(n.align={left:0,right:1,center:2,justify:3}[e.align]??0),e.leading!=null&&(n.leading=+e.leading),e.letterSpacing!=null&&(n.letterSpacing=+e.letterSpacing)}removeTextField(){this.$parent&&this.$parent.$removeChild(this)}getDepth(){return this.$depth}swapDepths(){}$font(n){return`${n.italic?"italic ":""}${n.bold?"bold ":""}${n.size}px ${n.face}`}$paragraphs(){if(this.html&&this.$htmlText!=null&&!this.variable)return In(this.$htmlText,this.$fmt);let n=this.text;return this.password&&(n="*".repeat(n.length)),n.split(/\r\n|\r|\n/).map(e=>({align:this.$fmt.align,runs:e?[{text:e,style:{...this.$fmt}}]:[]}))}$layout(){const n=this.text+"|"+this.$w+"|"+this.$autoSize+"|"+(this.$htmlText||"");if(this.$layoutCache&&this.$layoutCache.key===n)return this.$layoutCache;const e=this.$player.assets.measureCtx,t=this.$paragraphs(),s=this.$w-this.$pad*2,o=[];for(const d of t){let u={align:d.align,items:[],w:0,size:this.$fmt.size};const g=()=>{o.push(u),u={align:d.align,items:[],w:0,size:this.$fmt.size}};if(!d.runs.length){g();continue}for(const w of d.runs){const f={...this.$fmt,...w.style,face:this.$player.assets.deviceFont(w.style.face||this.$fmt.face)};e.font=this.$font(f),u.size=Math.max(u.size,f.size);const k=this.wordWrap&&this.multiline!==!1?w.text.split(/(\s+)/):[w.text];for(const h of k){if(!h)continue;const m=e.measureText(h).width+(f.letterSpacing||0)*h.length;this.wordWrap&&u.w+m>s&&u.items.length&&!/^\s+$/.test(h)&&g(),!(/^\s+$/.test(h)&&!u.items.length&&this.wordWrap)&&(u.items.push({text:h,st:f,w:m}),u.w+=m)}}g()}let r=this.$w,l=this.$h;const a=d=>d.size*1.15+(this.$fmt.leading||0),_=o.reduce((d,u)=>d+a(u),0)+this.$pad*2,c=o.reduce((d,u)=>Math.max(d,u.w),0)+this.$pad*2;let p=0;return this.$autoSize!=="none"&&(this.wordWrap||(this.$autoSize==="center"?p=(this.$w-c)/2:this.$autoSize==="right"&&(p=this.$w-c),r=c),l=_),this.$layoutCache={key:n,lines:o,w:r,h:l,ox:p,lh:a},this.$layoutCache}$localBounds(){const n=this.$layout();return{x:this.$ox+n.ox,y:this.$oy,w:n.w,h:n.h}}$hitPoint(n,e){if(!this.$visible)return!1;const t=this.globalToLocalPt(n,e),s=this.$localBounds();return t[0]>=s.x&&t[0]<=s.x+s.w&&t[1]>=s.y&&t[1]<=s.y+s.h}$render(n){const e=this.$layout(),t=this.$ox+e.ox,s=this.$oy;this.background&&(n.fillStyle=X(this.backgroundColor),n.fillRect(t,s,e.w,e.h)),this.border&&(n.strokeStyle=X(this.borderColor),n.lineWidth=1,n.strokeRect(t+.5,s+.5,e.w-1,e.h-1)),n.save(),n.beginPath(),n.rect(t,s,e.w,e.h),n.clip(),n.textBaseline="alphabetic";let o=s+this.$pad;const r=e.w-this.$pad*2;for(const l of e.lines){const a=e.lh(l);let _=t+this.$pad;l.align===1?_+=r-l.w:l.align===2&&(_+=(r-l.w)/2);let c=o+l.size*.905;const p=this.$fit&&l.w>r&&l.w>0?r/l.w:1;p<1&&(_=t+this.$pad,n.save(),n.translate(_,o+a/2+l.size*p*.35),n.scale(p,p),_=0,c=0);for(const d of l.items){if(n.font=this.$font(d.st),n.fillStyle=d.st.color,d.st.letterSpacing){let u=_;for(const g of d.text)n.fillText(g,u,c),u+=n.measureText(g).width+d.st.letterSpacing}else n.fillText(d.text,_,c);_+=d.w}p<1&&n.restore(),o+=a}if(this.$player.focusField===this&&this.$player.caretOn){const l=e.lines[e.lines.length-1],a=l?Math.min(l.w,this.$fit?r:l.w):0;let _=t+this.$pad+a;l&&l.align===2&&(_=t+this.$pad+(r+a)/2),n.fillStyle=this.$fmt.color,n.fillRect(_,o-(l?e.lh(l):this.$fmt.size),1,this.$fmt.size*1.1)}n.restore()}}const ge=new Set(["svg","g","path","use","defs","linearGradient","radialGradient","stop","pattern","image"]),J=[1,0,0,1,0,0],be=i=>i.split(/[\s,]+/).filter(Boolean).map(Number),ke=(i,n)=>[i[0]*n[0]+i[2]*n[1],i[1]*n[0]+i[3]*n[1],i[0]*n[2]+i[2]*n[3],i[1]*n[2]+i[3]*n[3],i[0]*n[4]+i[2]*n[5]+i[4],i[1]*n[4]+i[3]*n[5]+i[5]];function dn(i){if(!i)return null;const n=/^\s*matrix\(([^)]*)\)\s*$/.exec(i);if(!n)return;const e=be(n[1]);return e.length===6&&e.every(isFinite)?e:void 0}function Pn(i,n){const e=/^#([0-9a-f]{6})$/i.exec(i);if(!e)return null;const t=parseInt(e[1],16);return`rgba(${t>>16},${t>>8&255},${t&255},${n})`}function we(i){const n={tag:"#root",a:{},kids:[]},e=[n],t=/<(\/?)([\w:]+)((?:\s+[\w:-]+="[^"]*")*)\s*(\/?)>/g;let s,o=0;for(;s=t.exec(i);){if(i.slice(o,s.index).trim())return null;o=t.lastIndex;const[,r,l,a,_]=s;if(r){if(e.pop().tag!==l)return null;continue}const c={};for(const d of a.matchAll(/([\w:-]+)="([^"]*)"/g))c[d[1]]=d[2];const p={tag:l,a:c,kids:[]};e[e.length-1].kids.push(p),_||e.push(p)}return e.length===1&&n.kids.length===1&&n.kids[0].tag==="svg"?n.kids[0]:null}function ye(i){const n={};if(i.style)for(const e of i.style.split(";")){const t=e.indexOf(":");t>0&&(n[e.slice(0,t).trim()]=e.slice(t+1).trim())}return n}function ve(i,n){const e=we(i);if(!e)return null;const t=new Map;let s=!0;if((function p(d){ge.has(d.tag)||(s=!1),d.a.id&&t.set(d.a.id,d),d.kids.forEach(p)})(e),!s)return null;const o=new Set,r=new Map;function l(p,d){if(!p||p==="none")return null;if(p[0]==="#"){const f=Pn(p,d);if(!f)throw 0;return{color:f}}const u=/^url\(#([^)]+)\)$/.exec(p),g=u&&t.get(u[1]);if(!g)throw 0;if(r.has(g))return r.get(g);let w;if(g.tag==="pattern"){const f=g.kids.length===1&&g.kids[0].tag==="image"?g.kids[0]:null,k=f&&/^@(\d+)$/.exec(f.a["xlink:href"]||"");if(!k||g.a.patternUnits!=="userSpaceOnUse")throw 0;const h=dn(g.a.patternTransform);if(h===void 0)throw 0;o.add(+k[1]),w={pattern:{m:h||J,img:+k[1],w:+f.a.width,h:+f.a.height}}}else if(g.tag==="linearGradient"||g.tag==="radialGradient"){if(g.a.gradientUnits!=="userSpaceOnUse"||g.a.spreadMethod&&g.a.spreadMethod!=="pad")throw 0;const f=dn(g.a.gradientTransform);if(f===void 0)throw 0;const k=[];for(const m of g.kids){if(m.tag!=="stop")throw 0;const b=Pn(m.a["stop-color"]||"#000000",m.a["stop-opacity"]!=null?+m.a["stop-opacity"]:1);if(!b)throw 0;k.push([Math.min(1,Math.max(0,+m.a.offset||0)),b])}const h=(m,b)=>g.a[m]!=null?+g.a[m]:b;w={grad:g.tag==="linearGradient"?{linear:[h("x1",0),h("y1",0),h("x2",1),h("y2",0)],m:f||J,stops:k}:{radial:[h("fx",h("cx",.5)),h("fy",h("cy",.5)),h("cx",.5),h("cy",.5),h("r",.5)],m:f||J,stops:k}}}else throw 0;return r.set(g,w),w}const a=[],_=["fill","fill-opacity","fill-rule","stroke","stroke-width","stroke-opacity","stroke-linecap","stroke-linejoin"];function c(p,d,u,g){if(g>16)throw 0;const w=ye(p.a),f={...u};for(const m of _){const b=w[m]!=null?w[m]:p.a[m];b!=null&&(f[m]=b)}const k=dn(p.a.transform);if(k===void 0)throw 0;const h=k?ke(d,k):d;switch(p.tag){case"svg":case"g":for(const m of p.kids)c(m,h,f,g+1);break;case"use":{const m=/^#(.+)$/.exec(p.a["xlink:href"]||""),b=m&&t.get(m[1]);if(!b||p.a.x&&+p.a.x||p.a.y&&+p.a.y)throw 0;c(b,h,f,g+1);break}case"path":{const m=p.a.D,b=p.a.d;if(!m&&!b)break;const y=f["fill-opacity"]!=null?+f["fill-opacity"]:1,q=f["stroke-opacity"]!=null?+f["stroke-opacity"]:1,$=l(f.fill==null?"#000000":f.fill,y),A=f["stroke-width"]!=null?+f["stroke-width"]:1,R=A>0?l(f.stroke,q):null;if(R&&!R.color)throw 0;if(!$&&!R)break;a.push({m:h,D:m,d:b,rule:f["fill-rule"]==="evenodd"?"evenodd":"nonzero",fill:$,fo:y,stroke:R,sw:A,cap:f["stroke-linecap"]||"butt",join:f["stroke-linejoin"]||"miter"});break}}}try{c(e,J,{},0)}catch{return null}return{w:parseFloat(e.a.width),h:parseFloat(e.a.height),ops:a,images:o,expandPath:n}}function Se(i){const n=i[0]*i[3]-i[1]*i[2];return!n||!isFinite(n)?null:[i[3]/n,-i[1]/n,-i[2]/n,i[0]/n,(i[2]*i[5]-i[3]*i[4])/n,(i[1]*i[4]-i[0]*i[5])/n]}function xe(i,n,e,t,s){for(const o of n.ops){const r=o.path||(o.path=new Path2D(o.D!=null?n.expandPath(o.D):o.d));i.setTransform(e,0,0,t,0,0),i.transform(o.m[0],o.m[1],o.m[2],o.m[3],o.m[4],o.m[5]);const l=o.fill;if(l&&l.color)i.fillStyle=l.color,i.fill(r,o.rule);else if(l&&l.grad){const a=l.grad,_=Se(a.m);if(i.globalAlpha=o.fo,_){i.save(),i.transform(a.m[0],a.m[1],a.m[2],a.m[3],a.m[4],a.m[5]);const c=a.linear?i.createLinearGradient(...a.linear):i.createRadialGradient(a.radial[0],a.radial[1],0,a.radial[2],a.radial[3],a.radial[4]);for(const[d,u]of a.stops)c.addColorStop(d,u);const p=new Path2D;p.addPath(r,new DOMMatrix(_)),i.fillStyle=c,i.fill(p,o.rule),i.restore()}else a.stops.length&&(i.fillStyle=a.stops[a.stops.length-1][1],i.fill(r,o.rule));i.globalAlpha=1}else if(l&&l.pattern){const a=l.pattern,_=s(a.img);if(_){const c=i.createPattern(_,"repeat");c.setTransform(new DOMMatrix(a.m).scale(a.w/_.width,a.h/_.height)),i.imageSmoothingEnabled=!0,i.imageSmoothingQuality="high",i.globalAlpha=o.fo,i.fillStyle=c,i.fill(r,o.rule),i.globalAlpha=1}}o.stroke&&(i.strokeStyle=o.stroke.color,i.lineWidth=o.sw,i.lineCap=o.cap,i.lineJoin=o.join,i.miterLimit=4,i.stroke(r))}i.setTransform(1,0,0,1,0,0)}const Dn=4096,qe={414:{face:"ui-inter",scale:12/15,pad:8},902:{face:"ui-mono",scale:.9,pad:3,bg:16777215,border:11053224,fit:!0,grow:[2,0,1,1]}},Ae={614:{face:"ui-inter",weight:600,scale:.85,titleCase:!0}};function fn(i,n){if(typeof OffscreenCanvas<"u")return new OffscreenCanvas(i,n);const e=document.createElement("canvas");return e.width=i,e.height=n,e}const v={loaded:0,total:0,cached:0,onChange:null,onFile:null},Yn="sysadmin-js-assets";let E=null,ln="";async function $e(i){if(ln=i||"",E=null,!(!ln||typeof caches>"u"))try{E=await caches.open(Yn);for(const n of await E.keys())n.url.endsWith("v="+ln)||await E.delete(n)}catch{E=null}}async function Te(){try{typeof caches<"u"&&await caches.delete(Yn)}catch{}}async function F(i,{cacheable:n=!0}={}){const e=E&&n?i+(i.includes("?")?"&":"?")+"v="+ln:null;if(e)try{const s=await E.match(e);let o=s?await s.arrayBuffer():null;if(o&&Re(o)&&!/\.html?(\?|$)/.test(i)&&(await E.delete(e),o=null),o)return v.loaded+=o.byteLength,v.cached+=o.byteLength,v.onChange&&v.onChange(),v.onFile&&v.onFile(i,o.byteLength,!0),o}catch{}const t=await Ce(i,n?void 0:"no-cache");return v.onFile&&v.onFile(i,t.byteLength,!1),e&&E.put(e,new Response(t.slice(0))).catch(()=>{}),t}function Re(i){const n=String.fromCharCode(...new Uint8Array(i,0,Math.min(16,i.byteLength))).trimStart().toLowerCase();return n.startsWith("<!doctype")||n.startsWith("<html")}async function Ce(i,n){const e=await fetch(i,n?{cache:n}:void 0);if(!e.ok)throw new Error(i+": HTTP "+e.status);if((e.headers.get("content-type")||"").includes("text/html")&&!/\.html?(\?|$)/.test(i))throw new Error(i+": not found (got an HTML page)");if(!e.body){const _=await e.arrayBuffer();return v.loaded+=_.byteLength,v.onChange&&v.onChange(),_}const s=e.body.getReader(),o=[];let r=0;for(;;){const{done:_,value:c}=await s.read();if(_)break;o.push(c),r+=c.length,v.loaded+=c.length,v.onChange&&v.onChange()}const l=new Uint8Array(r);let a=0;for(const _ of o)l.set(_,a),a+=_.length;return l.buffer}function zn(i){return new Response(new Blob([i]).stream().pipeThrough(new DecompressionStream("deflate"))).text()}class cn{constructor(n,e){this.base=n,this.movie=e,this.images=new Map,this.loading=new Map,this.rasters=new Map,this.hitMasks=new Map,this.videoFrames=new Map,this.bitmaps=new Map,this.decodedBitmaps=new Map,this.fontFamilies=new Map,this.modernFaces=new Set,this.rasterHooks=new Map,this.measureCtx=fn(1,1).getContext("2d"),this.rasterBudget=0}url(n){return this.base+n}async loadPack(){const[n,e]=await Promise.all([F(this.url("assets/shapes.pack")).then(zn).then(t=>JSON.parse(t)),F(this.url("assets/images.bin"))]);this.pack=n.shapes,this.packImages=n.images,this.imageBin=new Uint8Array(e),this.imageUris=new Map}imageUri(n){let e=this.imageUris.get(n);if(!e){const[t,s]=this.packImages[n],o=this.imageBin.subarray(t,t+s);let r="";for(let l=0;l<o.length;l+=32768)r+=String.fromCharCode.apply(null,o.subarray(l,l+32768));e="data:image/webp;base64,"+btoa(r),this.imageUris.set(n,e)}return e}static expandPath(n){return n.replace(/ ?(-?\d+)/g,(e,t)=>" "+t/20).replace(/([Mlq]) /g,"$1")}shapeSvg(n){const e=this.pack[n];return e?e.replace(/ D="([^"]*)"/g,(t,s)=>' d="'+cn.expandPath(s)+'"').replace(/"@(\d+)"/g,(t,s)=>'"'+this.imageUri(+s)+'"'):null}async loadFonts(){const n=[this.loadModernFont()];for(const[e,t]of Object.entries(this.movie.fonts)){if(!t.file)continue;const s="swf-font-"+e;n.push(F(this.url(t.file)).then(o=>new FontFace(s,o).load()).then(o=>{document.fonts.add(o),this.fontFamilies.set(+e,s)}).catch(o=>console.warn("font",e,o)))}await Promise.all(n)}async loadModernFont(){const n="U+0301,U+0400-045F,U+0490-0491,U+04B0-04B1,U+2116",e="U+0000-00FF,U+0131,U+0152-0153,U+02BB-02BC,U+02C6,U+02DA,U+02DC,U+0304,U+0308,U+0329,U+2000-206F,U+20AC,U+2122,U+2191,U+2193,U+2212,U+2215,U+FEFF,U+FFFD",t=(o,r,l)=>F(this.url(r)).then(a=>new FontFace(o,a,l).load()).then(a=>document.fonts.add(a)),s={"ui-inter":[["cyrillic",n],["latin",e]].flatMap(([o,r])=>["400","600"].map(l=>t("ui-inter",`assets/fonts/inter/inter-${o}-${l}.woff2`,{weight:l,unicodeRange:r}))),"ui-mono":[t("ui-mono","assets/fonts/mono/jetbrains-mono-latin-400.woff2",{weight:"400"})]};await Promise.all(Object.entries(s).map(([o,r])=>Promise.all(r).then(()=>this.modernFaces.add(o)).catch(l=>console.warn("font",o,l))))}fieldStyle(n){const e=qe[+n];return e&&this.modernFaces.has(e.face)?e:null}staticStyle(n){const e=Ae[+n];return e&&this.modernFaces.has(e.face)?e:null}fontFamily(n,e){const t=this.fieldStyle(n);if(t)return`"${t.face}", `+this.deviceFont(e&&e.name);const s=this.fontFamilies.get(+n),o=this.deviceFont(e&&e.name);return s?`"${s}", ${o}`:o}deviceFont(n){if(!n)return"Arial, sans-serif";if(n.includes("swf-font-")||n.includes(","))return n;const e=n.replace(/_\d+pt_st$/i,"").replace(/^_/,"");return{sans:"Arial, Helvetica, sans-serif",serif:'"Times New Roman", Times, serif',typewriter:'"Courier New", Courier, monospace',courier:'"Courier New", Courier, monospace',"courier new":'"Courier New", Courier, monospace'}[e.toLowerCase()]||`"${e}", Arial, sans-serif`}shapeDef(n){return this.movie.chars[n]}bitmap(n){let e=this.bitmaps.get(n);if(!e){const[t,s]=this.packImages[n];e=createImageBitmap(new Blob([this.imageBin.subarray(t,t+s)],{type:"image/webp"})),this.bitmaps.set(n,e),e.then(o=>this.decodedBitmaps.set(n,o))}return e}loadShape(n){if(this.images.has(n))return Promise.resolve(this.images.get(n));if(this.loading.has(n))return this.loading.get(n);const e=this.shapeDef(n),t=e&&e.pk&&this.pack[n]?ve(this.pack[n],cn.expandPath):null;if(t){if(t.native=!0,!t.images.size)return this.images.set(n,t),Promise.resolve(t);const a=Promise.all([...t.images].map(_=>this.bitmap(_))).then(()=>t,_=>(console.warn("shape bitmaps failed",n,_),null)).then(_=>(this.images.set(n,_),this.loading.delete(n),_));return this.loading.set(n,a),a}const s=e&&e.pk?this.shapeSvg(n):null;if(!s)return Promise.resolve(null);const o=new Image;o.decoding="async";const r="data:image/svg+xml;charset=utf-8,"+encodeURIComponent(s),l=new Promise(a=>{o.onload=()=>{const _=()=>{this.images.set(n,o),this.loading.delete(n),a(o)};o.decode?o.decode().then(_,_):_()},o.onerror=()=>{console.warn("shape load failed",n),this.images.set(n,null),this.loading.delete(n),a(null)}});return o.src=r,this.loading.set(n,l),l}async preloadShapes(n,e){let t=0;const s=[...n],o=s.length,r=s.slice();let l=performance.now();const a=async()=>{for(;r.length;){const _=r.shift();await this.loadShape(_),t++,e&&e(t/o,t,o),performance.now()-l>30&&(await new Promise(c=>setTimeout(c,0)),l=performance.now())}};await Promise.all(Array.from({length:12},a))}raster(n,e){const t=this.images.get(n);if(!t)return this.images.has(n)||this.loadShape(n),null;const s=this.shapeDef(n);let o=Math.pow(2,Math.ceil(Math.log2(Math.max(e,.0625))*2)/2);const r=Math.max(s.w,s.h,1);r*o>Dn&&(o=Dn/r);const l=n+"@"+o.toFixed(4);let a=this.rasters.get(l);if(a)return{canvas:a,scale:o};const _=Math.max(1,Math.ceil(s.w*o)),c=Math.max(1,Math.ceil(s.h*o));a=fn(_,c);const p=a.getContext("2d");try{t.native?xe(p,t,s.w*o/t.w,s.h*o/t.h,u=>this.decodedBitmaps.get(u)):p.drawImage(t,0,0,s.w*o,s.h*o);const d=this.rasterHooks.get(+n);d&&d(p,o,a)}catch(d){console.warn("raster failed",n,d)}return this.rasters.set(l,a),this.rasterBudget+=_*c,this.rasterBudget>12e7&&this.$evict(),{canvas:a,scale:o}}$evict(){let n=Math.floor(this.rasters.size/2);for(const[e,t]of this.rasters){if(n--<=0)break;this.rasterBudget-=t.width*t.height,this.rasters.delete(e)}}shapeHit(n,e,t){let s=this.hitMasks.get(n);if(!s){const l=this.raster(n,1);if(!l)return!0;const _=fn(l.canvas.width,l.canvas.height).getContext("2d",{willReadFrequently:!0});_.drawImage(l.canvas,0,0);const c=_.getImageData(0,0,l.canvas.width,l.canvas.height).data,p=new Uint8Array(l.canvas.width*l.canvas.height);for(let d=0;d<p.length;d++)p[d]=c[d*4+3];s={w:l.canvas.width,h:l.canvas.height,a:p,scale:l.scale},this.hitMasks.set(n,s)}const o=Math.floor(e*s.scale),r=Math.floor(t*s.scale);return o<0||r<0||o>=s.w||r>=s.h?!1:s.a[r*s.w+o]>8}async loadVideos(){const n=Object.entries(this.movie.chars).filter(([,e])=>e.t==="video"&&e.bin);this.videoBins=new Map(await Promise.all(n.map(async([e,t])=>[e,await F(this.url(t.bin))])))}async decodeVideos(n){const e=[];for(const[r,l]of this.videoBins)this.movie.chars[r].fr.forEach((a,_)=>{a&&e.push([r,_,l,a])});let t=0;const s=e.slice(),o=async()=>{for(;s.length;){const[r,l,a,_]=s.shift();try{this.videoFrames.set(r+":"+l,await createImageBitmap(new Blob([new Uint8Array(a,_[0],_[1])],{type:"image/webp"})))}catch(c){console.warn("video frame",r,l,c)}t++,n&&n(t/e.length,t,e.length)}};await Promise.all(Array.from({length:4},o)),this.videoBins=null}videoFrame(n,e){const t=this.movie.chars[n];return!t||!t.fr?null:(e=Math.max(0,Math.min(t.fr.length-1,e|0)),this.videoFrames.get(n+":"+e)||null)}}class Ie{constructor(n){this.player=n,this.ctx=null,this.master=null,this.buffers=new Map,this.active=new Set,this.streams=new Map,this.globalVolume=1,this.targetVolume=new Map,this.unlocked=!1}ensure(){if(!this.ctx){const n=window.AudioContext||window.webkitAudioContext;if(!n)return null;this.ctx=new n,this.master=this.ctx.createGain(),this.master.connect(this.ctx.destination)}return this.ctx}unlock(){const n=this.ensure();n&&n.state!=="running"&&n.resume(),this.unlocked=!0}buffer(n){if(!n)return Promise.resolve(null);let e=this.buffers.get(n);if(!e){const t=this.ensure();e=F(this.player.assets.url(n)).then(s=>new Promise((o,r)=>t.decodeAudioData(s,o,r))).catch(s=>(console.warn("audio",n,s),null)),e.then(s=>{e.value=s}),this.buffers.set(n,e)}return e}preload(n){return Promise.all(n.map(e=>this.buffer(e)))}volumeFor(n){let e=this.globalVolume;for(let t=n;t;t=t.$parent){const s=this.targetVolume.get(t);s!==void 0&&(e*=s)}return e}$play(n,{offset:e=0,loops:t=1,volume:s=1,onEnd:o,rec:r}){const l=this.ensure();if(!l||!this.unlocked&&l.state!=="running")return null;const a=r||{};a.stopped=!1;const _=p=>{if(!p||a.stopped)return;const d=l.createBufferSource();d.buffer=p;const u=l.createGain();u.gain.value=s,d.connect(u).connect(this.master);let g=Math.max(1,t|0);if(g>1){d.loop=!0;const w=p.duration*g-e;d.start(0,e%p.duration),d.stop(l.currentTime+w)}else d.start(0,Math.min(e,p.duration));a.src=d,a.gain=u,a.startedAt=l.currentTime-e,a.duration=p.duration,d.onended=()=>{a.src===d&&(this.active.delete(a),a.src=null,!a.stopped&&o&&o())}},c=this.buffer(n);return c.value?_(c.value):c.then(_),this.active.add(a),a}$stop(n){if(n){n.stopped=!0;try{n.src&&n.src.stop()}catch{}n.src=null,this.active.delete(n)}}startEvent(n,e,t){const s=this.player.movie.chars[n];if(!(!s||!s.file)){if(e&&e.stop){for(const o of[...this.active])o.soundId===n&&this.$stop(o);return}if(e&&e.nomult){for(const o of this.active)if(o.soundId===n&&o.src)return}this.$play(s.file,{loops:e&&e.loops||1,volume:this.volumeFor(t),rec:{soundId:n,owner:t}})}}syncStream(n,e,t){const s=n.$def.stream;if(!s||!s.file)return;const o=n.$frame,r=o>=s.start&&o<=s.end,l=this.streams.get(n);if(!n.$playing||!r||n.$removed){l&&this.stopStream(n);return}if(l&&t&&o===e+1)return;l&&this.stopStream(n);const a=(o-s.start)/this.player.fps,_=this.$play(s.file,{offset:a,volume:this.volumeFor(n),rec:{stream:!0,owner:n}});_&&this.streams.set(n,_)}stopStream(n){const e=this.streams.get(n);e&&(this.$stop(e),this.streams.delete(n))}pauseStream(n){this.stopStream(n)}resumeStream(){}stopAll(){for(const n of[...this.active])this.$stop(n);this.streams.clear()}refreshVolumes(){if(this.ctx)for(const n of this.active){if(!n.gain)continue;const e=n.soundObj?n.soundObj.$effectiveVolume():this.volumeFor(n.owner);n.gain.gain.value=e}}}function Pe(i){const n=i.sound;return class{constructor(t){this.$target=t&&t.$raw?t.$raw:null,this.$soundId=null,this.$entries=new Set,this.$volume=100,this.$pan=0,this.onSoundComplete=void 0}$effectiveVolume(){return(this.$target,1)*n.volumeFor(this.$target)*(this.$target,1)}attachSound(t){const s=i.movie.exports[t];s!==void 0&&(this.$soundId=s)}start(t,s){if(this.$soundId==null)return;const o=i.movie.chars[this.$soundId];if(!o||!o.file)return;const r=n.$play(o.file,{offset:+t||0,loops:+s||1,volume:n.volumeFor(this.$target),rec:{soundId:this.$soundId,owner:this.$target,soundObj:this},onEnd:()=>{this.$entries.delete(r),typeof this.onSoundComplete=="function"&&i.callHandler(this,"onSoundComplete")}});r&&this.$entries.add(r)}stop(t){if(t!==void 0){const s=i.movie.exports[t];for(const o of[...n.active])o.soundId===s&&n.$stop(o);return}if(!this.$target||this.$target===i.root){for(const s of[...this.$entries])n.$stop(s);if(!this.$target)return}for(const s of[...n.active])for(let o=s.owner;o;o=o.$parent)if(o===this.$target){n.$stop(s);break}}setVolume(t){t=Math.max(0,+t||0),this.$volume=t,!this.$target||this.$target===i.root?n.globalVolume=t/100:n.targetVolume.set(this.$target,t/100),n.refreshVolumes()}getVolume(){return this.$volume}setPan(t){this.$pan=+t||0}getPan(){return this.$pan}setTransform(){}getTransform(){return{ll:100,lr:0,rr:100,rl:0}}get position(){for(const t of this.$entries)if(t.src)return Math.max(0,(n.ctx.currentTime-t.startedAt)*1e3);return 0}get duration(){const t=i.movie.chars[this.$soundId],s=t&&n.buffers.get(t.file);return s&&s.value?s.value.duration*1e3:0}loadSound(){}getBytesLoaded(){return 1}getBytesTotal(){return 1}}}function De(i,n){const e=typeof i,t=typeof n;if(e==="string"&&(t==="number"||t==="boolean")){if(i.trim()==="")return!1}else if(t==="string"&&(e==="number"||e==="boolean")&&n.trim()==="")return!1;return i==n}const Me=15,Ee=new Set(["Math","Number","String","Boolean","Array","Object","Function","Date","RegExp","JSON","Error","TypeError","RangeError","parseInt","parseFloat","isNaN","isFinite","escape","unescape","encodeURIComponent","decodeURIComponent","encodeURI","decodeURI","undefined","NaN","Infinity","console","Symbol","Map","Set","WeakMap","Promise","Proxy","Reflect"]),je=new Proxy({},{set:()=>!0,get:()=>{}});class Ne{constructor(n){this.player=n,this.global={},this.compiled=new Map,this.intervals=new Map,this.nextInterval=1,this.scopes=new WeakMap,this.errors=0,this.builtins=this.$makeBuiltins()}$makeBuiltins(){const n=this.player,e=this,t=n.keys,s={BACKSPACE:8,TAB:9,ENTER:13,SHIFT:16,CONTROL:17,CAPSLOCK:20,ESCAPE:27,SPACE:32,PGUP:33,PGDN:34,END:35,HOME:36,LEFT:37,UP:38,RIGHT:39,DOWN:40,INSERT:45,DELETEKEY:46,isDown:h=>t.down.has(+h),getCode:()=>t.lastCode,getAscii:()=>t.lastAscii,isToggled:()=>!1,addListener:h=>{h&&!t.listeners.includes(h)&&t.listeners.push(h)},removeListener:h=>{const m=t.listeners.indexOf(h);return m>=0&&t.listeners.splice(m,1),m>=0}},o={show:()=>{n.cursorHidden=!1},hide:()=>{n.cursorHidden=!0},addListener:h=>{h&&!n.mouseListeners.includes(h)&&n.mouseListeners.push(h)},removeListener:h=>{const m=n.mouseListeners.indexOf(h);m>=0&&n.mouseListeners.splice(m,1)}},r={width:800,height:600,scaleMode:"showAll",align:"",showMenu:!1,addListener(){},removeListener(){}};class l{constructor(m){this.$t=m&&m.$raw?m.$raw:null}setRGB(m){if(!this.$t)return;m=(+m||0)>>>0;const b=this.$t.$cx.slice();b[0]=b[1]=b[2]=0,b[4]=m>>16&255,b[5]=m>>8&255,b[6]=m&255,this.$t.$cx=b,this.$t.$scripted=!0}getRGB(){const m=this.$t?this.$t.$cx:[1,1,1,1,0,0,0,0];return m[4]<<16|m[5]<<8|m[6]}setTransform(m){if(!this.$t||!m)return;const b=this.$t.$cx.slice();m.ra!==void 0&&(b[0]=m.ra/100),m.ga!==void 0&&(b[1]=m.ga/100),m.ba!==void 0&&(b[2]=m.ba/100),m.aa!==void 0&&(b[3]=m.aa/100),m.rb!==void 0&&(b[4]=+m.rb),m.gb!==void 0&&(b[5]=+m.gb),m.bb!==void 0&&(b[6]=+m.bb),m.ab!==void 0&&(b[7]=+m.ab),this.$t.$cx=b,this.$t.$scripted=!0}getTransform(){const m=this.$t?this.$t.$cx:[1,1,1,1,0,0,0,0];return{ra:m[0]*100,ga:m[1]*100,ba:m[2]*100,aa:m[3]*100,rb:m[4],gb:m[5],bb:m[6],ab:m[7]}}}class a{constructor(m,b,y,q,$,A,R,D,z,pn,W,V,_e){Object.assign(this,{font:m,size:b,color:y,bold:q,italic:$,underline:A,url:R,target:D,align:z,leftMargin:pn,rightMargin:W,indent:V,leading:_e})}}class _{constructor(){this.customItems=[],this.builtInItems={}}hideBuiltInItems(){}copy(){return new _}}class c{constructor(m){this.caption=m}}const p={initialize(h){h&&(h._listeners=[],h.addListener=p.addListener,h.removeListener=p.removeListener,h.broadcastMessage=p.broadcastMessage)},addListener(h){const m=this._listeners||(this._listeners=[]),b=m.indexOf(h);return b>=0&&m.splice(b,1),m.push(h),!0},removeListener(h){const m=this._listeners||[],b=m.indexOf(h);return b<0?!1:(m.splice(b,1),!0)},broadcastMessage(h,...m){for(const b of(this._listeners||[]).slice()){const y=b&&b[h];typeof y=="function"&&e.runCallback(()=>y.apply(b,m))}}},d={setFocus:h=>(typeof h=="string"&&(h=e.evalPath(h)),n.setFocus(h&&h.$raw?h.$raw:h),!0),getFocus:()=>null,setSelection(){},getBeginIndex:()=>0,getEndIndex:()=>0,getCaretIndex:()=>0},u={capabilities:{language:"ru",os:"Web",version:"WEB 8,0,0,0"},security:{allowDomain(){}},useCodepage:!1},g=(h,m,...b)=>{let y,q,$;if(typeof h=="function")q=m,$=b,y=()=>h(...$);else if(h&&typeof m=="string"){const D=h,z=m;q=b[0],$=b.slice(1);const pn=e.intervalRepeat&&e.intervalRepeat(z)||1;y=()=>{for(let W=0;W<pn;W++){const V=D[z];typeof V=="function"&&V.apply(D,$)}}}else return;const A=e.nextInterval++,R=setInterval(()=>e.runCallback(y),Math.max(+q||0,Me));return e.intervals.set(A,R),A},w=h=>{const m=e.intervals.get(h);m!==void 0&&(clearInterval(m),e.intervals.delete(h))},f=(h,m,...b)=>{let y,q;if(typeof h=="function")q=m,y=()=>h(...b);else if(h&&typeof m=="string"){q=b[0];const R=b.slice(1);y=()=>{const D=h[m];typeof D=="function"&&D.apply(h,R)}}else return;const $=e.nextInterval++,A=setTimeout(()=>{e.intervals.delete($),e.runCallback(y)},Math.max(+q||0,0));return e.intervals.set($,A),$},k=h=>{const m=e.intervals.get(h);m!==void 0&&(clearTimeout(m),e.intervals.delete(h))};return{_global:this.global,get _root(){return n.root.$self},get _level0(){return n.root.$self},trace:(...h)=>console.log("[trace]",...h),random:h=>Math.floor(Math.random()*(+h||0)),chr:h=>+h?String.fromCharCode(+h):"",ord:h=>String(h).charCodeAt(0)||0,mbchr:h=>+h?String.fromCharCode(+h):"",int:h=>{const m=Number(h);return isFinite(m)?Math.trunc(m):0},length:h=>String(h).length,substring:(h,m,b)=>String(h).substr((+m||1)-1,b),getTimer:()=>Math.floor(performance.now()-n.startTime),AsBroadcaster:p,setInterval:g,clearInterval:w,setTimeout:f,clearTimeout:k,getURL:(h,m)=>e.getURL(h,m),fscommand:()=>{},stopAllSounds:()=>n.sound.stopAll(),updateAfterEvent:()=>{},loadMovie:()=>{},loadMovieNum:()=>{},unloadMovie:()=>{},loadVariables:()=>{},removeMovieClip:h=>{const m=e.resolveTarget(h);m&&m.removeMovieClip&&m.removeMovieClip()},duplicateMovieClip:(h,m,b)=>{const y=e.resolveTarget(h);return y&&y.duplicateMovieClip?y.duplicateMovieClip(m,b):void 0},startDrag:(h,...m)=>{const b=e.resolveTarget(h);b&&b.startDrag&&b.startDrag(...m)},stopDrag:()=>n.stopDrag(),getProperty:(h,m)=>{const b=e.resolveTarget(h);return b?b[m]:void 0},setProperty:(h,m,b)=>{const y=e.resolveTarget(h);y&&(y[m]=b)},targetPath:h=>h&&h.toString?h.toString():"",escape:h=>encodeURIComponent(String(h)),unescape:h=>decodeURIComponent(String(h)),Key:s,Mouse:o,Stage:r,Color:l,TextFormat:a,ContextMenu:_,ContextMenuItem:c,Selection:d,System:u,Sound:Pe(n),MovieClip:n.MovieClipClass,TextField:n.TextFieldClass,__eval:(h,m)=>e.evalPath(m,h),__eq:De,__sink:je}}resolveTarget(n){if(n&&typeof n=="object")return n;if(typeof n=="string")return this.evalPath(n)}getURL(n,e){n=String(n||""),!(!n||/^javascript:/i.test(n))&&window.open(n,e&&e!=="_self"?e:"_blank","noopener")}evalPath(n,e=this.currentScope){n=String(n);const t=n.split(/[.:/]/).filter(Boolean);let s=e;for(const o of t){if(s==null)return;s=s[o]}return s}scopeFor(n){let e=this.scopes.get(n);if(e)return e;const t=this.builtins,s=this.global;return e=new Proxy(n,{has(o,r){return typeof r=="string"&&r!=="__S"},get(o,r){if(typeof r!="symbol"){if(r in o)return o[r];if(r in s)return s[r];if(r in t)return t[r];if(Ee.has(r))return globalThis[r]}},set(o,r,l){return o[r]=l,!0},deleteProperty(o,r){return delete o[r]}}),this.scopes.set(n,e),e}compile(n,e){let t=this.compiled.get(n);if(t===void 0){try{e=e.replace(/\b__eval(\?\.)?\(/g,"__eval(__S,"),t=new Function("__S",`with(__S){
`+e+`
}`)}catch(s){console.error("compile error",n,s),t=null}this.compiled.set(n,t)}return t}run(n,e,t,s){if(!n)return;const o=this.currentScope,r=this.scopeFor(t);this.currentScope=r;try{n.call(e,r)}catch(l){this.errors++,console.warn("AS error in "+s+": "+(l&&l.stack?l.stack.split(`
`).slice(0,14).join(" | "):l))}finally{this.currentScope=o}}runCallback(n){try{n()}catch(e){this.errors++,console.warn("AS error in callback: "+(e&&e.stack?e.stack.split(`
`).slice(0,14).join(" | "):e))}this.player.drainActions()}clearAll(){for(const n of this.intervals.values())clearInterval(n),clearTimeout(n);this.intervals.clear()}}const Mn={3:"multiply",4:"screen",5:"lighten",6:"darken",7:"difference",8:"lighter",9:"difference",13:"overlay",14:"hard-light"},En=(()=>{try{const i=document.createElement("canvas").getContext("2d");return i.filter="blur(2px)",i.filter==="blur(2px)"}catch{return!1}})(),un=new Map;let j=null;function Fe(i){const n=i.join(",");let e=un.get(n);if(e)return`url(#${e})`;j||(j=document.createElementNS("http://www.w3.org/2000/svg","svg"),j.setAttribute("width","0"),j.setAttribute("height","0"),j.setAttribute("aria-hidden","true"),j.style.cssText="position:absolute;width:0;height:0;overflow:hidden",document.body.appendChild(j)),e="swf-cm-"+un.size;const t="http://www.w3.org/2000/svg",s=document.createElementNS(t,"filter");s.setAttribute("id",e),s.setAttribute("color-interpolation-filters","sRGB");const o=document.createElementNS(t,"feColorMatrix");return o.setAttribute("type","matrix"),o.setAttribute("values",i.slice(0,20).map((r,l)=>l%5===4?r/255:r).join(" ")),s.appendChild(o),j.appendChild(s),un.set(n,e),`url(#${e})`}class Le{constructor(n,e){this.player=n,this.canvas=e,this.ctx=e.getContext("2d"),this.pool=[],this.tintCache=new Map,this.tintMiss=new Map,this.tintScratch=null,this.frameNo=0,this.hasFilter=typeof this.ctx.filter=="string",this.gpuColorMatrix=!0,this.scale=1}$layer(){let n=this.pool.pop();(!n||n.width!==this.canvas.width||n.height!==this.canvas.height)&&(n=document.createElement("canvas"),n.width=this.canvas.width,n.height=this.canvas.height);const e=n.getContext("2d");return e.setTransform(1,0,0,1,0,0),e.globalAlpha=1,e.globalCompositeOperation="source-over",e.filter="none",e.clearRect(0,0,n.width,n.height),n}$release(n){this.pool.length<8&&this.pool.push(n)}render(){const{ctx:n,canvas:e}=this;this.frameNo++,n.setTransform(1,0,0,1,0,0),n.globalAlpha=1,n.globalCompositeOperation="source-over",n.fillStyle="#fff",n.fillRect(0,0,e.width,e.height);const t=e.width/this.player.width;this.scale=t,this.drawObject(n,this.player.root,[t,0,0,t,0,0],G,!0),n.setTransform(1,0,0,1,0,0)}drawObject(n,e,t,s,o=!1){if(!e.$visible||e.$maskOf)return;const r=o?t:T(t,e.$m),l=o?s:ce(s,e.$cx);if(B(l)<=0&&l[7]<=0)return;if((e.$filters&&e.$filters.length||e.$blend>=3&&Mn[e.$blend]||e.$mask)&&(e instanceof S||e.$raw instanceof S||e instanceof rn||e instanceof M||e instanceof P)){this.drawLayered(n,e,r,l);return}this.drawContent(n,e,r,l)}drawContent(n,e,t,s){if(e instanceof rn)return this.drawShape(n,e,t,s);if(e instanceof P)return this.drawText(n,e,t,s);if(e instanceof Kn)return this.drawVideo(n,e,t,s);if(e instanceof M){for(const o of e.$visibleChildren)this.drawObject(n,o,t,s);return}if(e.$raw instanceof S){const o=e.$raw;o.$graphics&&o.$graphics.cmds.length&&(n.setTransform(t[0],t[1],t[2],t[3],t[4],t[5]),n.globalAlpha=B(s),o.$graphics.render(n)),this.drawChildren(n,o.$children,t,s)}}drawChildren(n,e,t,s){for(let o=0;o<e.length;o++){const r=e[o];if(r.$clipDepth>0){const l=[];let a=o+1;for(;a<e.length&&e[a].$depth<=r.$clipDepth+(r.$timeline?-16384:0);)l.push(e[a]),a++;if(l.length&&r.$visible!==!1)this.drawMasked(n,r,l,t,s);else if(l.length)for(const _ of l)this.drawObject(n,_,t,s);o=a-1;continue}this.drawObject(n,r,t,s)}}drawMasked(n,e,t,s,o){const r=this.$layer(),l=r.getContext("2d");for(const c of t)this.drawObject(l,c,s,o);const a=this.$layer(),_=a.getContext("2d");this.drawMaskShape(_,e,T(s,e.$m)),l.setTransform(1,0,0,1,0,0),l.globalAlpha=1,l.globalCompositeOperation="destination-in",l.drawImage(a,0,0),l.globalCompositeOperation="source-over",n.save(),n.setTransform(1,0,0,1,0,0),n.globalAlpha=1,n.drawImage(r,0,0),n.restore(),this.$release(r),this.$release(a)}drawMaskShape(n,e,t){if(e instanceof rn)return this.drawShape(n,e,t,G);if(e instanceof P)return this.drawText(n,e,t,G);if(e.$raw instanceof S){const s=e.$raw;s.$graphics&&(n.setTransform(t[0],t[1],t[2],t[3],t[4],t[5]),n.globalAlpha=1,s.$graphics.render(n));for(const o of s.$children)o.$visible,this.drawMaskShape(n,o,T(t,o.$m))}if(e instanceof M)for(const s of e.$visibleChildren)this.drawMaskShape(n,s,T(t,s.$m))}drawLayered(n,e,t,s){const o=this.$layer(),r=o.getContext("2d"),l=B(s),a=s.slice();a[3]=1,a[7]=0,this.drawContent(r,e,t,a);let _=o;if(e.$mask){const p=this.$layer();this.drawMaskShape(p.getContext("2d"),e.$mask,T([this.scale,0,0,this.scale,0,0],e.$mask.$worldMatrix())),r.setTransform(1,0,0,1,0,0),r.globalCompositeOperation="destination-in",r.drawImage(p,0,0),r.globalCompositeOperation="source-over",this.$release(p)}e.$filters&&e.$filters.length&&(_=this.applyFilters(o,e.$filters,e,t)),n.save(),n.setTransform(1,0,0,1,0,0),n.globalAlpha=l;const c=Mn[e.$blend];c&&(n.globalCompositeOperation=c),n.drawImage(_,0,0),n.restore(),_!==o&&this.$release(_),this.$release(o)}applyFilters(n,e,t,s){let o=n;const r=this.scale;for(const l of e)if(l.t==="blur"){const a=(l.bx+l.by)/2*r*.5*Math.sqrt(Math.max(1,l.q||1));if(a<.5)continue;const _=this.$layer(),c=_.getContext("2d");this.$blurDraw(c,o,a),o!==n&&this.$release(o),o=_}else if(l.t==="glow"||l.t==="shadow"){if(l.inner)continue;const a=this.$layer(),_=a.getContext("2d"),c=l.c||[0,0,0,255],p=(l.bx+l.by)/2*r;let d=0,u=0;l.t==="shadow"&&(d=Math.cos(l.ang)*l.dist*r,u=Math.sin(l.ang)*l.dist*r),_.shadowColor=`rgba(${c[0]},${c[1]},${c[2]},${Math.min(1,c[3]/255)})`,_.shadowBlur=p,_.shadowOffsetX=d+1e4,_.shadowOffsetY=u;const g=Math.max(1,Math.min(4,Math.round(l.str||1)));for(let w=0;w<g;w++)_.drawImage(o,-1e4,0);_.shadowColor="transparent",l.ko||_.drawImage(o,0,0),o!==n&&this.$release(o),o=a}else if(l.t==="cmatrix"&&l.m&&l.m.length>=20&&En&&this.gpuColorMatrix&&l.m[15]===0&&l.m[16]===0&&l.m[17]===0&&l.m[18]===1&&l.m[19]===0){const a=this.$layer(),_=a.getContext("2d");_.filter=Fe(l.m),_.drawImage(o,0,0),_.filter="none",o!==n&&this.$release(o),o=a}else if(l.t==="cmatrix"&&l.m&&l.m.length>=20){const a=t.$localBounds?an(s,t.$localBounds()):null,_=Math.max(0,Math.floor(a?a.x:0)),c=Math.max(0,Math.floor(a?a.y:0)),p=Math.min(o.width,Math.ceil(a?a.x+a.w:o.width)),d=Math.min(o.height,Math.ceil(a?a.y+a.h:o.height));if(p<=_||d<=c)continue;const u=o.getContext("2d"),g=u.getImageData(_,c,p-_,d-c),w=g.data,f=l.m;for(let k=0;k<w.length;k+=4){const h=w[k],m=w[k+1],b=w[k+2],y=w[k+3];y&&(w[k]=f[0]*h+f[1]*m+f[2]*b+f[3]*y+f[4],w[k+1]=f[5]*h+f[6]*m+f[7]*b+f[8]*y+f[9],w[k+2]=f[10]*h+f[11]*m+f[12]*b+f[13]*y+f[14],w[k+3]=f[15]*h+f[16]*m+f[17]*b+f[18]*y+f[19])}u.putImageData(g,_,c)}return o}$blurDraw(n,e,t){if(En){n.filter=`blur(${t.toFixed(2)}px)`,n.drawImage(e,0,0),n.filter="none";return}const s=Math.max(1,Math.min(16,t/1.5)),o=Math.max(1,Math.round(e.width/s)),r=Math.max(1,Math.round(e.height/s)),l=document.createElement("canvas");l.width=o,l.height=r;const a=l.getContext("2d");a.imageSmoothingQuality="high",a.drawImage(e,0,0,o,r),n.imageSmoothingQuality="high",n.drawImage(l,0,0,e.width,e.height)}drawStaticText(n,e,t,s){const o=e.$def.st,r=this.player.movie.fonts,l=this.player.assets.fontFamilies;for(const _ of o.recs)if(!l.get(_.f)||!r[_.f]||!r[_.f].codes)return!1;const a=o.m?T(t,o.m):t;n.setTransform(a[0],a[1],a[2],a[3],a[4],a[5]),n.textAlign="left",n.textBaseline="alphabetic";for(const _ of o.recs){const c=r[_.f].codes,p=_.c,d=w=>Math.max(0,Math.min(255,Math.round(p[w]*s[w]+s[w+4])));n.fillStyle=`rgb(${d(0)},${d(1)},${d(2)})`,n.globalAlpha=Math.max(0,Math.min(1,p[3]/255*s[3]+s[7]/255));const u=this.player.assets.staticStyle(_.f);if(u){let w=_.g.map(([h])=>String.fromCharCode(c[h]??32)).join("");u.titleCase&&(w=w.toLowerCase().replace(/(^|[\s-])(\S)/g,(h,m,b)=>m+b.toUpperCase()));const f=_.g.reduce((h,[,m])=>h+m,0);n.font=`${u.weight||400} ${_.s*(u.scale||1)}px "${u.face}"`;const k=n.measureText(w).width;n.fillText(w,_.x+(f-k)/2,_.y-_.s*(1-(u.scale||1))*.35);continue}n.font=`${_.s}px "${l.get(_.f)}"`;let g=_.x;for(const[w,f]of _.g){const k=c[w];k!==void 0&&k!==32&&n.fillText(String.fromCharCode(k),g,_.y),g+=f}}return!0}drawShape(n,e,t,s){const o=e.$def;if(o.st&&this.drawStaticText(n,e,t,s))return;const r=on(t);if(!r)return;const l=an(t,{x:o.x,y:o.y,w:o.w,h:o.h});if(l.x>this.canvas.width||l.y>this.canvas.height||l.x+l.w<0||l.y+l.h<0)return;const a=this.player.assets.raster(e.$id,r);if(!a)return;let _=a.canvas,c=null;he(s)||(this.hasFilter&&s[0]===s[1]&&s[1]===s[2]&&!s[4]&&!s[5]&&!s[6]?c=`brightness(${Math.max(0,s[0])})`:_=this.$tinted(e.$id,a,s));const p=1/a.scale,d=T(t,[p,0,0,p,o.x,o.y].map((u,g)=>(g<4,u)));n.setTransform(d[0],d[1],d[2],d[3],d[4],d[5]),n.globalAlpha=B(s),c?(n.filter=c,n.drawImage(_,0,0),n.filter="none"):_===this.tintScratch?n.drawImage(_,0,0,a.canvas.width,a.canvas.height,0,0,a.canvas.width,a.canvas.height):n.drawImage(_,0,0)}$tinted(n,e,t){const s=n+"@"+e.scale,o=s+":"+t.map(u=>Math.round(u*100)/100).join(",");let r=this.tintCache.get(o);if(r)return r;const l=e.canvas,a=this.tintMiss.get(s);this.tintMiss.set(s,this.frameNo);const _=a!==void 0&&this.frameNo-a<30;let c;_?(r=this.tintScratch,(!r||r.width<l.width||r.height<l.height)&&(r=this.tintScratch=document.createElement("canvas"),r.width=Math.max(l.width,r?r.width:0,256),r.height=Math.max(l.height,r?r.height:0,256)),c=r.getContext("2d"),c.globalCompositeOperation="source-over",c.clearRect(0,0,l.width,l.height)):(r=document.createElement("canvas"),r.width=l.width,r.height=l.height,c=r.getContext("2d")),c.save(),c.beginPath(),c.rect(0,0,l.width,l.height),c.clip(),c.drawImage(l,0,0);const p=u=>Math.max(0,Math.min(255,Math.round(u)));(t[0]!==1||t[1]!==1||t[2]!==1)&&(c.globalCompositeOperation="multiply",c.fillStyle=`rgb(${p(t[0]*255)},${p(t[1]*255)},${p(t[2]*255)})`,c.fillRect(0,0,r.width,r.height));const d=[t[4],t[5],t[6]];return d.some(u=>u>0)&&(c.globalCompositeOperation="lighter",c.fillStyle=`rgb(${p(d[0])},${p(d[1])},${p(d[2])})`,c.fillRect(0,0,r.width,r.height)),d.some(u=>u<0)&&(c.globalCompositeOperation="multiply",c.fillStyle=`rgb(${p(255+Math.min(0,d[0]))},${p(255+Math.min(0,d[1]))},${p(255+Math.min(0,d[2]))})`,c.fillRect(0,0,r.width,r.height)),c.globalCompositeOperation="destination-in",c.drawImage(l,0,0),c.restore(),_||(this.tintCache.size>300&&this.tintCache.clear(),this.tintCache.set(o,r)),r}drawText(n,e,t,s){n.setTransform(t[0],t[1],t[2],t[3],t[4],t[5]),n.globalAlpha=B(s),e.$render(n)}drawVideo(n,e,t,s){const o=this.player.assets.videoFrame(e.$id,e.$ratio);o&&(n.setTransform(t[0],t[1],t[2],t[3],t[4],t[5]),n.globalAlpha=B(s),n.drawImage(o,0,0,e.$def.w,e.$def.h))}}const Oe=9e7;class Be{constructor(n){this.player=n,this.queue=[],this.seen=new Set,this.scheduled=!1,this.lastRootFrame=-1}update(){const n=this.player.root&&this.player.root.$raw;if(!n||n.$frame===this.lastRootFrame)return;this.lastRootFrame=n.$frame;const e=this.player.renderer.scale||1,t=new Set;for(const s of n.$children){const o=s.$raw.$worldMatrix?s.$raw.$worldMatrix():[1,0,0,1,0,0];this.collect(s.$id,on(o)*e,t,0)}this.schedule()}collect(n,e,t,s){if(s>40||!e)return;const o=this.player.movie.chars[n];if(!o)return;const r=n+"@"+Math.round(Math.log2(e)*4);if(!t.has(r)&&(t.add(r),!(o.t==="shape"&&o.st))){if(o.t==="shape"){this.seen.has(r)||(this.seen.add(r),this.queue.push([+n,e]));return}if(o.t==="sprite")for(const l of o.frames)for(const a of l){if(a[0]!=="p"||a[1].c===void 0)continue;const _=a[1];this.collect(_.c,e*(_.m?on(_.m):1),t,s+1)}else if(o.t==="button")for(const l of o.recs||[])this.collect(l.c,e*(l.m?on(l.m):1),t,s+1)}}schedule(){if(this.scheduled||!this.queue.length)return;this.scheduled=!0;const n=e=>{this.scheduled=!1;const t=this.player.assets,s=performance.now(),o=()=>e&&e.timeRemaining?e.timeRemaining():8-(performance.now()-s);for(;this.queue.length&&o()>2;){if(t.rasterBudget>Oe){this.queue.length=0;break}const[r,l]=this.queue.shift();t.raster(r,l)}this.schedule()};typeof requestIdleCallback=="function"?requestIdleCallback(n,{timeout:500}):setTimeout(n,30)}}const Ue=["press","release","releaseOutside","rollOver","rollOut","dragOver","dragOut"],Z={press:"onPress",release:"onRelease",releaseOutside:"onReleaseOutside",rollOver:"onRollOver",rollOut:"onRollOut",dragOver:"onDragOver",dragOut:"onDragOut"};class An{constructor(n,{base:e="./",scripts:t,hooks:s={}}={}){this.canvas=n,this.base=e,this.scripts=t,this.hooks=s,this.hitByBounds=new Set,this.tick=0,this.width=800,this.height=600,this.fps=24,this.queue=[],this.keys={down:new Set,lastCode:0,lastAscii:0,listeners:[]},this.mouseListeners=[],this.mouseX=0,this.mouseY=0,this.hover=null,this.pressed=null,this.drag=null,this.focusField=null,this.caretOn=!0,this.cursorHidden=!1,this.startTime=performance.now(),this.MovieClipClass=S,this.TextFieldClass=P,this.running=!1,this.paused=!1}async load(n=()=>{}){const e=await F(this.base+"data/movie.json.z",{cacheable:!1});this.movie=JSON.parse(await zn(e)),await $e(this.movie.version),v.total=e.byteLength+(this.movie.bytes||0),this.fps=this.movie.fps,this.width=this.movie.w,this.height=this.movie.h,this.assets=new cn(this.base,this.movie),this.sound=new Ie(this),this.avm=new Ne(this),this.renderer=new Le(this,this.canvas),this.warmup=new Be(this);const t=()=>Math.min(1,v.total?v.loaded/v.total:0);v.onChange=()=>n(t()*.8,{stage:"download",net:v}),v.onChange();const s=Object.values(this.movie.chars).flatMap(a=>[a.t==="sound"?a.file:null,a.stream?a.stream.file:null]).filter(Boolean);this.sound.ensure();const o=performance.now(),r=(a,_)=>_.then(c=>(console.info("[boot]",a,((performance.now()-o)/1e3).toFixed(2)+"s"),c));await Promise.all([r("fonts",this.assets.loadFonts()),r("pack",this.assets.loadPack()),r("videos",this.assets.loadVideos()),r("sounds",this.sound.preload(s))]),v.onChange=null;const l=Object.entries(this.movie.chars).filter(([,a])=>a.t==="shape").map(([a])=>+a);await this.assets.preloadShapes(l,(a,_,c)=>n(.8+a*.15,{stage:"shapes",net:v,done:_,total:c})),await this.assets.decodeVideos((a,_,c)=>n(.95+a*.05,{stage:"video",net:v,done:_,total:c})),n(1,{stage:"done",net:v})}instantiate(n){const e=this.movie.chars[n];if(!e)return null;switch(e.t){case"shape":return new rn(this,e,n);case"sprite":return new S(this,e,n);case"button":return new M(this,e,n);case"edit":return this.makeTextField(e,n);case"video":return new Kn(this,e,n);default:return null}}makeTextField(n,e){return new P(this,n?{...n,t:n.t||"edit"}:{readOnly:!0},e)}queueFrameAction(n,e,t){const s=n.$id+":"+e,o=this.scripts.frames[s];!o||!o[t-1]||this.queue.push({mc:n,key:s+"#"+t,body:o[t-1]})}drainActions(){let n=0;for(;this.queue.length&&n++<2e4;){const e=this.queue.shift();if(e.mc.$removed&&e.kind!=="force")continue;if(e.fn){this.$safe(e.fn,e.key);continue}const t=this.avm.compile(e.key,e.body),s=e.mc.$self;(this.hooks.beforeFrame&&this.hooks.beforeFrame(e.key,s))!==!1&&(this.avm.run(t,e.this||s,e.scope||s,e.key),this.hooks.afterFrame&&this.hooks.afterFrame(e.key,s))}}$safe(n,e){try{n()}catch(t){this.avm.errors++,console.warn("AS error in "+e+": "+(t&&t.stack?t.stack.split(`
`).slice(0,14).join(" | "):t))}}dispatchClipEvent(n,e,t=!1){const s=n.$clipActions;if(!s||!s[e])return!1;const o=n.$self;return s[e].forEach((r,l)=>{const a=`clip:${n.$parent?n.$parent.$id:0}:${n.$placeFrame}:${n.$depth}:${e}:${l}`,_=this.avm.compile(a,r);t||e==="initialize"?this.avm.run(_,o,o,a):this.queue.push({mc:n,fn:()=>this.avm.run(_,o,o,a),key:a})}),!0}dispatchButtonAction(n,e){const t=this.scripts.buttons[n.$id];if(!t||!t[e])return!1;const s=n.$parent;if(!s)return!1;const o=s.$self;return t[e].forEach((r,l)=>{const a=`button:${n.$id}:${e}:${l}`,_=this.avm.compile(a,r);this.avm.run(_,o,o,a)}),!0}callHandler(n,e,...t){const s=n&&n[e];if(typeof s!="function")return!1;try{s.apply(n,t)}catch(o){this.avm.errors++,console.warn("AS error in handler "+e+": "+(o&&o.stack?o.stack.split(`
`).slice(0,14).join(" | "):o))}return!0}start(){globalThis._root=void 0,this.root=new S(this,this.movie.root,0),this.root.$raw.$name="",this.hooks.onStart&&this.hooks.onStart(this),this.root.$raw.$init(),this.drainActions(),this.running=!0,this.$installInput();let n=performance.now(),e=0;const t=1e3/this.fps,s=o=>{if(!this.running)return;e+=Math.min(250,o-n),n=o;let r=0;for(;e>=t&&r<4;)this.paused||this.$tick(),e-=t,r++;r&&(this.renderer.render(),this.warmup.update()),this.caretOn=Math.floor(o/500)%2===0,requestAnimationFrame(s)};this.renderer.render(),requestAnimationFrame(s)}$tick(){this.tick++;const n=[],e=t=>{n.push(t);for(const s of t.$children){const o=s.$raw;if(o instanceof S)e(o);else if(o instanceof M)for(const r of o.$allChildren)(r instanceof S||r.$raw instanceof S)&&e(r.$raw)}};e(this.root.$raw);for(const t of n)t.$removed||t.$createdTick!==this.tick&&t.$advance();for(const t of n)for(const s of t.$children)s instanceof M&&s.$ensureInit();for(const t of n){if(t.$removed)continue;t.$clipActions&&t.$clipActions.enterFrame&&this.dispatchClipEvent(t,"enterFrame",!0);const s=t.$self;Object.prototype.hasOwnProperty.call(t,"onEnterFrame")&&typeof t.onEnterFrame=="function"&&this.callHandler(s,"onEnterFrame")}this.drainActions(),this.hooks.afterTick&&this.hooks.afterTick(this),this.$updateHover()}stageToWorld(n,e){return[n,e]}$installInput(){const n=this.canvas,e=t=>{const s=n.getBoundingClientRect();return[(t.clientX-s.left)/s.width*this.width,(t.clientY-s.top)/s.height*this.height]};n.addEventListener("pointermove",t=>{[this.mouseX,this.mouseY]=e(t),this.$onMouseMove()}),n.addEventListener("pointerdown",t=>{this.sound.unlock(),[this.mouseX,this.mouseY]=e(t),n.setPointerCapture&&n.setPointerCapture(t.pointerId),this.$onMouseDown(),t.preventDefault()}),n.addEventListener("pointerup",t=>{[this.mouseX,this.mouseY]=e(t),this.$onMouseUp()}),n.addEventListener("contextmenu",t=>t.preventDefault()),window.addEventListener("keydown",t=>this.$onKey(t,!0)),window.addEventListener("keyup",t=>this.$onKey(t,!1)),window.addEventListener("blur",()=>this.keys.down.clear())}$isInteractive(n){if(n instanceof M)return n.$enabled;const e=n.$raw;if(!(e instanceof S)||!e.$enabled)return!1;for(const t of Ue)if(typeof e[Z[t]]=="function"&&Object.prototype.hasOwnProperty.call(e,Z[t])||e.$clipActions&&e.$clipActions[t])return!0;return!1}$inBounds(n,e,t){const s=n.$boundsIn(n.$worldMatrix());return!!s&&e>=s.x&&e<=s.x+s.w&&t>=s.y&&t<=s.y+s.h}findTarget(n,e,t=this.root.$raw){const s=t.$children,o=new Map;for(let r=0;r<s.length;r++){const l=s[r];if(l.$clipDepth>0){const a=l.$clipDepth+(l.$timeline?-16384:0);for(let _=r+1;_<s.length&&s[_].$depth<=a;_++)o.set(s[_],l)}}for(let r=s.length-1;r>=0;r--){const l=s[r];if(!l.$visible||l.$clipDepth>0||l.$maskOf)continue;const a=o.get(l);if(a&&!a.$hitPoint(n,e))continue;if(this.$isInteractive(l)){if(this.hitByBounds.has(l.$id)?this.$inBounds(l,n,e):l.$hitPoint(n,e))return l;continue}const _=l.$raw;if(_ instanceof S){if(_.$mask&&!_.$mask.$hitPoint(n,e))continue;const c=this.findTarget(n,e,_);if(c)return c}else if(_ instanceof P&&_.type==="input"&&_.$hitPoint(n,e))return _}return null}$fire(n,e){if(n){if(n instanceof M)n.$setState(e==="press"||e==="dragOver"?"d":e==="rollOver"||e==="release"?"o":"u"),this.dispatchButtonAction(n,e),this.callHandler(n,Z[e]);else if(n.$raw instanceof S){const t=n.$raw;t.$clipActions&&t.$clipActions[e]&&this.dispatchClipEvent(t,e,!0),this.callHandler(t.$self,Z[e])}this.drainActions()}}$broadcast(n,e){const t=s=>{s.$clipActions&&s.$clipActions[e]&&this.dispatchClipEvent(s,e,!0),Object.prototype.hasOwnProperty.call(s,n)&&typeof s[n]=="function"&&this.callHandler(s.$self,n);for(const o of s.$children.slice())o.$raw instanceof S&&t(o.$raw)};t(this.root.$raw);for(const s of this.mouseListeners.slice())this.callHandler(s,n);this.drainActions()}$updateHover(){const n=this.drag?this.pressed:this.findTarget(this.mouseX,this.mouseY);if(n!==this.hover){const t=this.hover;this.hover=n,this.pressed?t===this.pressed?this.$fire(t,"dragOut"):n===this.pressed&&this.$fire(n,"dragOver"):(t&&!(t instanceof P)&&this.$fire(t,"rollOut"),n&&!(n instanceof P)&&this.$fire(n,"rollOver"))}let e="default";n instanceof P?e="text":n&&n.useHandCursor!==!1&&(e="pointer"),this.cursorHidden&&(e="none"),this.canvas.style.cursor!==e&&(this.canvas.style.cursor=e)}$onMouseMove(){this.drag&&this.$doDrag(),this.$updateHover(),this.$broadcast("onMouseMove","mouseMove")}$onMouseDown(){this.$updateHover();const n=this.hover;n instanceof P?this.setFocus(n):this.focusField&&this.setFocus(null),this.pressed=n&&!(n instanceof P)?n:null,this.pressed&&this.$fire(this.pressed,"press"),this.$broadcast("onMouseDown","mouseDown")}$onMouseUp(){const n=this.pressed;if(this.pressed=null,n){const e=this.findTarget(this.mouseX,this.mouseY);e===n||this.drag?this.$fire(n,"release"):this.$fire(n,"releaseOutside"),n instanceof M&&n.$setState(e===n?"o":"u")}this.$broadcast("onMouseUp","mouseUp"),this.hover=void 0,this.$updateHover()}startDrag(n,e,t,s,o,r){const l=n.$parent,a=l?l.globalToLocalPt(this.mouseX,this.mouseY):[this.mouseX,this.mouseY];this.drag={mc:n,ox:e?0:n.$m[4]-a[0],oy:e?0:n.$m[5]-a[1],rect:t!==void 0?An.$dragRect(t,s,o,r):null},this.$doDrag()}static $dragRect(n,e,t,s){const o=r=>(r=Number(r),isFinite(r)?r:0);return[n,e,t,s]=[o(n),o(e),o(t),o(s)],{l:Math.min(n,t),r:Math.max(n,t),t:Math.min(e,s),b:Math.max(e,s)}}$doDrag(){const n=this.drag,e=n.mc;if(e.$removed){this.drag=null;return}const t=e.$parent,s=t?t.globalToLocalPt(this.mouseX,this.mouseY):[this.mouseX,this.mouseY];let o=s[0]+n.ox,r=s[1]+n.oy;n.rect&&(o=Math.max(n.rect.l,Math.min(n.rect.r,o)),r=Math.max(n.rect.t,Math.min(n.rect.b,r))),e.$m[4]=o,e.$m[5]=r,e.$scripted=!0}stopDrag(){if(!this.drag)return;const n=this.drag.mc;this.drag=null,n.$lastDrop=this.$dropTargetFor(n)}dropTarget(n){return n.$lastDrop||""}$dropTargetFor(n){let e=null;const t=s=>{if(!s.$visible||s===n)return;const o=s.$raw;if(o instanceof S){for(let r=o.$children.length-1;r>=0&&!e;r--)t(o.$children[r]);!e&&o!==this.root.$raw&&o.$graphics&&o.$graphics.hit(o.globalToLocalPt(this.mouseX,this.mouseY))&&(e=o)}else s.$hitPoint&&s.$hitPoint(this.mouseX,this.mouseY)&&(e=s.$parent)};return t(this.root.$raw),e&&e!==this.root.$raw?e._target:""}setFocus(n){this.focusField=n&&n instanceof P&&n.type==="input"?n:null}$onKey(n,e){const t=n.keyCode||0,s=[8,9,13,32,37,38,39,40].includes(t)&&!n.metaKey&&!n.ctrlKey;e?this.keys.down.add(t):this.keys.down.delete(t),this.keys.lastCode=t;let o=0;if(n.key&&n.key.length===1?o=n.key.charCodeAt(0):o={Enter:13,Backspace:8,Tab:9,Escape:27,Delete:127}[n.key]||0,this.keys.lastAscii=o,n.metaKey||n.ctrlKey)return;if(s&&n.preventDefault(),e&&this.sound.unlock(),e&&this.focusField){const _=this.focusField;t===8?_.text=_.text.slice(0,-1):o>=32&&o!==127&&(!_.maxChars||_.text.length<_.maxChars)&&(_.text=_.text+n.key),typeof _.onChanged=="function"&&this.callHandler(_,"onChanged",_)}const r=e?"onKeyDown":"onKeyUp";for(const _ of this.keys.listeners.slice())this.callHandler(_,r);const l=e?"keyDown":"keyUp",a=_=>{_.$clipActions&&_.$clipActions[l]&&this.dispatchClipEvent(_,l,!0);for(const c of _.$children.slice())c.$raw instanceof S?a(c.$raw):e&&c instanceof M&&this.$buttonKey(c,n)};a(this.root.$raw),this.drainActions()}$buttonKey(n,e){const t=this.scripts.buttons[n.$id];if(t)for(const s of Object.keys(t)){const o=/^keyPress\s+"?<?([^">]+)>?"?$/.exec(s);if(!o)continue;const r=o[1];(r==="Tab"&&e.keyCode===9||r==="Enter"&&e.keyCode===13||r==="Space"&&e.keyCode===32||r==="Escape"&&e.keyCode===27||r.length===1&&e.key===r)&&this.dispatchButtonAction(n,s)}}}const jn=["*     ","**    ","***   "," ***  ","  *** ","   ***","    **","     *"];class He{constructor(n){this.root=n,this.log=n.querySelector(".log"),this.bar=n.querySelector(".wget"),this.t0=performance.now(),this.queue=[],this.waiters=[],this.jobs=new Map,this.spin=0,this.lastSpin=0,this.$tick=this.$tick.bind(this),requestAnimationFrame(this.$tick)}stamp(){return"["+((performance.now()-this.t0)/1e3).toFixed(6).padStart(12)+"] "}$push(n){this.queue.push(n)}kernel(n){this.$push([["dim",this.stamp()],n])}ok(n){this.$push(["[",["ok","  OK  "],"] ",n])}fail(n){this.$push(["[",["fail","FAILED"],"] ",n])}text(n,e){this.$push([e?[e,n]:n])}job(n,e){let t=this.jobs.get(n);t||(t={el:this.$line([]),text:e},this.jobs.set(n,t)),t.text=e,this.$renderJob(t)}done(n,e,t){const s=this.jobs.get(n);s&&(s.el.remove(),this.jobs.delete(n)),t?this.fail(e):this.ok(e)}$renderJob(n){this.$fill(n.el,["[",["busy",jn[this.spin]],"] ",n.text])}progress(n,e,t){if(!this.bar)return;if(e===null){this.bar.textContent="";return}const s=performance.now();this.dlStart||(this.dlStart=s,this.dlFrom=e);const o=t?Math.min(1,e/t):0,r=30,l=Math.round(o*r),a=l>=r?"=".repeat(r):"=".repeat(Math.max(0,l-1))+(l?">":"")+" ".repeat(r-l),_=Math.max(.001,(s-this.dlStart)/1e3),c=(e-this.dlFrom)/_,p=c>0&&t>e?Math.ceil((t-e)/c)+"s":"0s";this.bar.textContent=`${n.padEnd(16)} ${String(Math.round(o*100)).padStart(3)}%[${a}] ${K(e).padStart(7)}  ${K(c)}/s  eta ${p}`}drained(){return this.queue.length?new Promise(n=>this.waiters.push(n)):Promise.resolve()}$line(n){const e=document.createElement("div");this.$fill(e,n);const t=this.jobs.size?[...this.jobs.values()][0].el:null;for(this.log.insertBefore(e,t&&t.parentNode===this.log?t:null);this.log.childElementCount>300;)this.log.firstElementChild.remove();return e}$fill(n,e){n.textContent="";for(const t of e)if(typeof t=="string")n.append(t);else{const s=document.createElement("span");s.className=t[0],s.textContent=t[1],n.append(s)}}$tick(n){const e=Math.max(1,Math.ceil(this.queue.length/6));for(let t=0;t<e&&this.queue.length;t++)this.$line(this.queue.shift());if(!this.queue.length&&this.waiters.length&&this.waiters.splice(0).forEach(t=>t()),n-this.lastSpin>90){this.lastSpin=n,this.spin=(this.spin+1)%jn.length;for(const t of this.jobs.values())this.$renderJob(t)}this.stopped||requestAnimationFrame(this.$tick)}stop(){this.stopped=!0}}function K(i){return i<1024?Math.round(i)+"":i<1024*1024?Math.round(i/1024)+"K":(i/1048576).toFixed(2)+"M"}function Xe(i){const n=navigator.hardwareConcurrency||2,e=(navigator.deviceMemory||2)*1024*1024,t=navigator.connection&&navigator.connection.downlink;i.kernel("Linux version 2.6.24-23-server (buildd@mosglav) (gcc version 4.2.4) #1 SMP Wed Apr 15 2009"),i.kernel("Command line: root=/dev/sda1 ro quiet game=sysadmin"),i.kernel("BIOS-provided physical RAM map:"),i.kernel(" BIOS-e820: 0000000000000000 - 000000000009fc00 (usable)"),i.kernel(`Memory: ${e}k/${e}k available`),i.kernel("CPU0: Intel(R) Xeon(R) CPU E5440 @ 2.83GHz stepping 0a"),i.kernel(`Brought up ${n} CPU${n>1?"s":""}`),i.kernel(`Console: colour VGA+ ${window.innerWidth}x${window.innerHeight}`),i.kernel("NET: Registered protocol family 2"),i.kernel(`eth0: link up, ${t?Math.round(t*1e3)/1e3+" Mbps":"100 Mbps"}, full-duplex`),i.kernel("EXT3-fs: mounted filesystem with ordered data mode."),i.ok("Started udev Kernel Device Manager."),i.ok("Reached target Network."),i.ok(`Mounted /assets (${location.host||"localhost"}).`)}const Ge={frames:{"0:57":[`stop?.();
`],"1320:176":[`stop?.();
_root?.gotoAndStop?.(58);
_global?.main_theme?.stop?.();
(_global?.schFinn ?? __sink)._visible = false;
`],"1320:77":[`sys?.play?.();
stop?.();
`],"1318:1":[`stop?.();
`],"1318:114":[`stop?.();
`],"1743:1":[`stop?.();
`],"1743:2":[""],"1743:13":[`stop?.();
_parent?.gotoAndPlay?.(2);
`],"0:50":[`stop?.();
`],"1775:18":[`stop?.();
(_global ?? __sink).tempTel = this;
(_global ?? __sink).lastPhone = this;
(gameDriver ?? __sink).etap = "one3";
mc = this?._parent?.createEmptyMovieClip?.("timer",this?._parent?.getNextHighestDepth?.());
(mc ?? __sink).it = 0;
(_global ?? __sink).consEnabled = true;
(mc ?? __sink).onEnterFrame = function()
{
   (this ?? __sink).it++;
   if(this?.it > 200)
   {
      (_global?.tempTel ?? __sink)._y = -5000;
      _root?.gotoAndStop?.(32);
      delete this?.onEnterFrame;
      this?.removeMovieClip?.();
   }
};
`],"1775:9":[`NextPhrase = function NextPhrase()
{
   switch(phrase)
   {
      case 0:
         ShowText?.(babladmin,"Это системный администратор. Скажите, у Вас коммутатор в розетку включен?");
         break;
      case 1:
         ShowText?.(bablpers,"А что это такое?? Не поняла!!!");
         break;
      case 2:
         ShowText?.(babladmin,"На прошлой неделе я объяснял Вам, что Ваш коммутатор должен быть всегда включен в розетку. Помните?");
         break;
      case 3:
         ShowText?.(bablpers,"На прошлой неделе?? Эта та черная коробочка?! Я сейчас посмотрю...");
         break;
      case 4:
         ShowText?.(bablpers,"...да, она не подключена. Это девчата чай кипятили и оставили. Мне её включить?");
         break;
      case 5:
         ShowText?.(babladmin,"Не выключайте её больше!");
         break;
      default:
         pers?._parent?.gotoAndPlay?.(pers?._parent?._currentframe + 1);
   }
   phrase++;
};
ShowBabl = function ShowBabl(obj)
{
   obj?.pov?.gotoAndPlay?.(2);
};
InitDialog = function InitDialog()
{
   this?.swapDepths?.(_root?.getNextHighestDepth?.());
   (big ?? __sink).useHandCursor = true;
   (big ?? __sink).onRelease = function()
   {
      if(current_object?.txt?.text?.length < current_text?.length)
      {
         clearInterval?.(intervalId);
         (current_object?.txt ?? __sink).text = current_text;
      }
      else
      {
         NextPhrase?.();
      }
   };
   (big ?? __sink).onKeyDown = function()
   {
      if(Key?.isDown?.(32))
      {
         big?.onRelease?.();
      }
   };
   Key?.addListener?.(big);
   (pers?.pers ?? __sink).looper = 0;
   pers?.pers?.play?.();
   setTimeout?.(NextPhrase,500);
};



intervalId = null;
phrase = 0;

current_text = "";
k = 0;
InitDialog?.();
setTimeout?.(ShowBabl,300,babladmin);
setTimeout?.(ShowBabl,300,bablpers);
stop?.();
LetterByLetter = function()
{
   if(current_object?.txt?.text?.length < current_text?.length)
   {
      (current_object?.txt ?? __sink).text += current_text?.charAt?.(k);
      k++;
   }
   if(__eq(current_object?.txt?.text?.length , current_text?.length))
   {
      clearInterval?.(intervalId);
   }
};
ShowText = function(obj, txtstr)
{
   if(!__eq(intervalId , null))
   {
      clearInterval?.(intervalId);
   }
   current_object = obj;
   current_text = txtstr;
   (current_object?.txt ?? __sink).text = "";
   k = 0;
   intervalId = setInterval?.(this,"LetterByLetter",1);
};
`],"1775:10":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
pers?.pers?.gotoAndStop?.(1);
`],"1775:1":[`stop?.();
(_global ?? __sink).phone = this;
phone?.phone2?.gotoAndStop?.(30);
`],"1775:2":[`pers?.pers?.gotoAndStop?.(1);
(_global ?? __sink).consEnabled = false;
`],"1927:1":[`stop?.();
`],"731:20":[`stop?.();
`],"731:1":[`stop?.();
`],"0:35":[`stop?.();
(_global ?? __sink).consEnabled = true;
(_global?.lastPhone ?? __sink)._y = -5000;
`,`(schema_perehod ?? __sink)._visible = false;
schema10?.gotoAndStop?.(15);
(_global ?? __sink).consEnabled = true;
(so ?? __sink)._visible = true;
`],"1719:1":[`stop?.();
if(__eq(gameDriver?.etap , "zero"))
{
   gotoAndStop?.(1);
}
else if(__eq(gameDriver?.etap , "one1"))
{
   gotoAndStop?.(2);
}
else if(__eq(gameDriver?.etap , "one2"))
{
   gotoAndStop?.(4);
}
else if(__eq(gameDriver?.etap , "one3"))
{
   gotoAndStop?.(5);
}
else if(__eq(gameDriver?.etap , "two1"))
{
   gotoAndStop?.(6);
}
else if(__eq(gameDriver?.etap , "two2"))
{
   gotoAndStop?.(7);
}
else if(__eq(gameDriver?.etap , "three1"))
{
   gotoAndStop?.(8);
}
else if(__eq(gameDriver?.etap , "three2"))
{
   gotoAndStop?.(9);
}
else if(__eq(gameDriver?.etap , "four1"))
{
   gotoAndStop?.(10);
}
else if(__eq(gameDriver?.etap , "four2"))
{
   gotoAndStop?.(12);
}
else if(__eq(gameDriver?.etap , "four3"))
{
   gotoAndStop?.(13);
}
else if(__eq(gameDriver?.etap , "five1"))
{
   gotoAndStop?.(14);
}
else if(__eq(gameDriver?.etap , "five2"))
{
   gotoAndStop?.(16);
}
else if(__eq(gameDriver?.etap , "five3"))
{
   gotoAndStop?.(17);
}
else if(__eq(gameDriver?.etap , "six1"))
{
   gotoAndStop?.(18);
}
else if(__eq(gameDriver?.etap , "six2"))
{
   gotoAndStop?.(19);
}
else if(__eq(gameDriver?.etap , "six3"))
{
   gotoAndStop?.(20);
}
else if(__eq(gameDriver?.etap , "six4"))
{
   gotoAndStop?.(22);
}
else if(__eq(gameDriver?.etap , "six5"))
{
   gotoAndStop?.(23);
}
else
{
   stop?.();
}
`],"0:32":[`stop?.();
(_global?.lastPhone ?? __sink)._y = -5000;
`],"2354:18":[`stop?.();
(_global ?? __sink).consEnabled = false;
(this ?? __sink)._visible = false;
(gameDriver ?? __sink).nowLevel = 7;
(gameDriver ?? __sink).etap = "seven1";
_root?.gotoAndStop?.(50);
`],"2354:9":[`NextPhrase = function NextPhrase()
{
   switch(phrase)
   {
      case 0:
         ShowText?.(bablpers,"Дорогой коллега, доброе утро! Сегодня у Вас будет напряжённый день. Надеюсь, это Вас не слишком расстроит.");
         break;
      case 1:
         ShowText?.(bablpers,"Дело в том, что к нам наконец-то приехал новый отдел – восемь дизайнеров из Туркмении, которых мы все так ждали.");
         break;
      case 2:
         ShowText?.(bablpers,"В интересах общего дела им необходимо приступить к работе как можно скорее. Поэтому, очень прошу Вас обеспечить им доступ к локальной сети, а также сети Интернет.");
         break;
      case 3:
         ShowText?.(bablpers,"Компьютеры, как Вы помните, для них уже приобретены и расставлены по местам – всё благодаря Вашей высококлассной работе.");
         break;
      default:
         pers?._parent?.gotoAndPlay?.(pers?._parent?._currentframe + 1);
   }
   phrase++;
};
ShowBabl = function ShowBabl(obj)
{
   obj?.pov?.gotoAndPlay?.(2);
};
InitDialog = function InitDialog()
{
   this?.swapDepths?.(_root?.getNextHighestDepth?.());
   (big ?? __sink).useHandCursor = true;
   (big ?? __sink).onRelease = function()
   {
      if(current_object?.txt?.text?.length < current_text?.length)
      {
         clearInterval?.(intervalId);
         (current_object?.txt ?? __sink).text = current_text;
      }
      else
      {
         NextPhrase?.();
      }
   };
   (big ?? __sink).onKeyDown = function()
   {
      if(Key?.isDown?.(32))
      {
         big?.onRelease?.();
      }
   };
   Key?.addListener?.(big);
   (pers?.pers ?? __sink).looper = 0;
   pers?.pers?.play?.();
   setTimeout?.(NextPhrase,500);
};



intervalId = null;
phrase = 0;

current_text = "";
k = 0;
InitDialog?.();
setTimeout?.(ShowBabl,300,bablpers);
stop?.();
LetterByLetter = function()
{
   if(current_object?.txt?.text?.length < current_text?.length)
   {
      (current_object?.txt ?? __sink).text += current_text?.charAt?.(k);
      k++;
   }
   if(__eq(current_object?.txt?.text?.length , current_text?.length))
   {
      clearInterval?.(intervalId);
   }
};
ShowText = function(obj, txtstr)
{
   if(!__eq(intervalId , null))
   {
      clearInterval?.(intervalId);
   }
   current_object = obj;
   current_text = txtstr;
   (current_object?.txt ?? __sink).text = "";
   k = 0;
   intervalId = setInterval?.(this,"LetterByLetter",1);
};
`],"2354:10":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
pers?.pers?.gotoAndStop?.(1);
`],"2354:1":[`stop?.();
`],"2354:2":[`pers?.pers?.gotoAndStop?.(1);
(_global ?? __sink).consEnabled = false;
`],"468:1":[`mx?.skins?.ColoredSkinElement?.setColorStyle?.(this,"buttonColor");
`],"2353:18":[`stop?.();
(_global ?? __sink).consEnabled = true;
(this ?? __sink)._visible = false;
_root?.toDay3?.();
`],"2353:9":[`NextPhrase = function NextPhrase()
{
   switch(phrase)
   {
      case 0:
         ShowText?.(babladmin,"Чувааак!! У нас есть сервак!! +1 новый Зеоновский HP-шный блейд.");
         break;
      case 1:
         ShowText?.(babladmin,"Блин, круто – я прусь! Сервер привезли, я его из коробки достал, установил в полку, и всё!");
         break;
      case 2:
         ShowText?.(babladmin,"Он уже все настройки получил и в Интернет скоммутирован! Короче, могём рубиться!");
         break;
      case 3:
         ShowText?.(bablpers,"Круто!!! Блин, круто!! Давай тада рубиться!");
         break;
      case 4:
         ShowText?.(babladmin,"Тока, блин. Я щас сообразил, на него же винду надо под контру. У меня дистрибутива нет.");
         break;
      case 5:
         ShowText?.(bablpers,"Ну.. У меня есть. Но тока толку, ты ж за ним ко мне не поедешь.");
         break;
      case 6:
         ShowText?.(babladmin,"Есть? Супер!! Не надо ехать, можно операционку с удаленного образа заливать.");
         break;
      case 7:
         ShowText?.(babladmin,"У меня же новый сервак - подключайся к процессору удаленного управления прямо из браузера и монтируй образ болванки прямо к серверу.");
         break;
      case 8:
         ShowText?.(babladmin,"А я ща его перегружу и с тобой вместе за консолью наблюдать буду. Установим и загамаем!");
         break;
      default:
         pers?._parent?.gotoAndPlay?.(pers?._parent?._currentframe + 1);
   }
   phrase++;
};
ShowBabl = function ShowBabl(obj)
{
   obj?.pov?.gotoAndPlay?.(2);
};
InitDialog = function InitDialog()
{
   this?.swapDepths?.(_root?.getNextHighestDepth?.());
   (big ?? __sink).useHandCursor = true;
   (big ?? __sink).onRelease = function()
   {
      if(current_object?.txt?.text?.length < current_text?.length)
      {
         clearInterval?.(intervalId);
         (current_object?.txt ?? __sink).text = current_text;
      }
      else
      {
         NextPhrase?.();
      }
   };
   (big ?? __sink).onKeyDown = function()
   {
      if(Key?.isDown?.(32))
      {
         big?.onRelease?.();
      }
   };
   Key?.addListener?.(big);
   (pers?.pers ?? __sink).looper = 0;
   pers?.pers?.play?.();
   setTimeout?.(NextPhrase,500);
};



intervalId = null;
phrase = 0;

current_text = "";
k = 0;
InitDialog?.();
setTimeout?.(ShowBabl,300,babladmin);
setTimeout?.(ShowBabl,300,bablpers);
stop?.();
LetterByLetter = function()
{
   if(current_object?.txt?.text?.length < current_text?.length)
   {
      (current_object?.txt ?? __sink).text += current_text?.charAt?.(k);
      k++;
   }
   if(__eq(current_object?.txt?.text?.length , current_text?.length))
   {
      clearInterval?.(intervalId);
   }
};
ShowText = function(obj, txtstr)
{
   if(!__eq(intervalId , null))
   {
      clearInterval?.(intervalId);
   }
   current_object = obj;
   current_text = txtstr;
   (current_object?.txt ?? __sink).text = "";
   k = 0;
   intervalId = setInterval?.(this,"LetterByLetter",1);
};
`],"2353:10":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
pers?.pers?.gotoAndStop?.(1);
`],"2353:1":[`stop?.();
`],"2353:2":[`pers?.pers?.gotoAndStop?.(1);
(_global ?? __sink).consEnabled = false;
`],"1380:9":[`stop?.();
`],"1380:1":[`stop?.();
onRollOut = function()
{
   if(__eq(_global?.consEnabled , true))
   {
      this?.gotoAndPlay?.(16);
   }
};
onRollOver = function()
{
   if(__eq(_global?.consEnabled , true))
   {
      this?.gotoAndPlay?.(this?._currentframe + 1);
   }
};
(this ?? __sink).onRelease = function()
{
   _root?.so?.swapDepths?.(_root?.getNextHighestDepth?.());
   if(__eq(_global?.consEnabled , true))
   {
      if(!__eq(_global?.interact , false) & __eq(_root?.schema_perehod?._currentframe , 1))
      {
         (_root?.schema_perehod ?? __sink)._visible = true;
         _root?.schema_perehod?.gotoAndPlay?.(2);
      }
   }
};
`],"2398:143":[`gotoAndPlay?.(142);
`],"1926:11":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
stop?.();
(pers?.pers ?? __sink).looper = 0;
pers?.pers?.gotoAndStop?.(1);
phone?.gotoAndPlay?.(22);
phone?._parent?.gotoAndPlay?.(phone?._parent?._currentframe + 1);
delete phone?.onRelease;
(phone ?? __sink).useHandCursor = false;
pers?.pers?.stop?.();
(_global ?? __sink).newTask = true;
_root?.blok?.gotoAndStop?.(1);
_root?.blok?.gotoAndStop?.(1);
_root?.blok?.ko?.play?.();
`],"1926:20":[`stop?.();
(_global ?? __sink).lastPhone = this;
(_global ?? __sink).consEnabled = true;
(gameDriver ?? __sink).etap = "three1";
`],"1926:10":[`NextPhrase = function NextPhrase()
{
   switch(phrase)
   {
      case 0:
         ShowText?.(bablpers,"Дорогой коллега, еще раз приветствую Вас. От всей души благодарю за оперативное решение проблемы с принтером.");
         break;
      case 1:
         ShowText?.(bablpers,"Но должен с прискорбием сообщить, что не имею иного выхода, как вновь побеспокоить вас. Дело в том, что на моем компьютере отсутствует интернет–соединение.");
         break;
      case 2:
         ShowText?.(bablpers,"Я проверил исправность работы самой машины, а также соединения разъемов. И убедился, что все в порядке. Вероятно, причина лежит за пределами моей скромной обители. Не могли бы вы проверить?");
         break;
      default:
         pers?._parent?.gotoAndPlay?.(pers?._parent?._currentframe + 1);
   }
   phrase++;
};
ShowBabl = function ShowBabl(obj)
{
   obj?.pov?.gotoAndPlay?.(2);
};
InitDialog = function InitDialog()
{
   this?.swapDepths?.(_root?.getNextHighestDepth?.());
   (big ?? __sink).useHandCursor = true;
   (big ?? __sink).onRelease = function()
   {
      if(current_object?.txt?.text?.length < current_text?.length)
      {
         clearInterval?.(intervalId);
         (current_object?.txt ?? __sink).text = current_text;
      }
      else
      {
         NextPhrase?.();
      }
   };
   (big ?? __sink).onKeyDown = function()
   {
      if(Key?.isDown?.(32))
      {
         big?.onRelease?.();
      }
   };
   Key?.addListener?.(big);
   (pers?.pers ?? __sink).looper = 0;
   pers?.pers?.play?.();
   setTimeout?.(NextPhrase,500);
};



intervalId = null;
phrase = 0;

current_text = "";
k = 0;
InitDialog?.();
setTimeout?.(ShowBabl,300,bablpers);
stop?.();
LetterByLetter = function()
{
   if(current_object?.txt?.text?.length < current_text?.length)
   {
      (current_object?.txt ?? __sink).text += current_text?.charAt?.(k);
      k++;
   }
   if(__eq(current_object?.txt?.text?.length , current_text?.length))
   {
      clearInterval?.(intervalId);
   }
};
ShowText = function(obj, txtstr)
{
   if(!__eq(intervalId , null))
   {
      clearInterval?.(intervalId);
   }
   current_object = obj;
   current_text = txtstr;
   (current_object?.txt ?? __sink).text = "";
   k = 0;
   intervalId = setInterval?.(this,"LetterByLetter",1);
};
`],"1926:1":[`stop?.();
`],"1926:2":[`pers?.gotoAndStop?.("buhgalter");
(pers?.pers ?? __sink).looper = 1;
(bablpers?.txt ?? __sink).text = "";
phone?.gotoAndPlay?.(2);
(_global ?? __sink).consEnabled = false;
`],"488:1":[`stop?.();
`],"1773:51":[`gotoAndPlay?.(50);
`],"1317:10":[`stop?.();
_parent?._parent?.play?.();
`],"0:58":[`stop?.();
`],"1774:1":[`stop?.();
`],"1928:18":[`stop?.();
(this ?? __sink)._visible = false;
(_root ?? __sink).shet = 1;
(_root?.schema_perehod ?? __sink)._visible = true;
_root?.schema_perehod?.gotoAndPlay?.(2);
(_global ?? __sink).consEnabled = true;
(_global ?? __sink).lastPhone = this;
`],"1928:9":[`NextPhrase = function NextPhrase()
{
   switch(phrase)
   {
      case 0:
         ShowText?.(bablpers,"Что случилось, коллега?");
         break;
      case 1:
         ShowText?.(bablpers,"Коллектив обеспокоен неожиданно появившимся дымом и странным запахом, напоминающим аромат расплавленного металла.");
         break;
      case 2:
         ShowText?.(babladmin,"Понятно. У нас вышли из строя два сервера. Большая удача, что не произошел пожар.");
         break;
      case 3:
         ShowText?.(bablpers,"В чем же причина этого трагического происшествия, коллега?");
         break;
      case 4:
         ShowText?.(babladmin,"Сейчас пока сказать ничего не могу. В серверной нечем дышать, и ни температурных датчиков, ни каких-либо средств удаленного мониторинга у нас нет. Похоже, вирусы злобные.");
         break;
      case 5:
         ShowText?.(bablpers,"Как же нам теперь быть, коллега? Полагаю, мы не можем сейчас продолжать работу?");
         break;
      case 6:
         ShowText?.(babladmin,"Какая уж тут работа. Всё, приехали! Когда-то это должно было случиться. 21 век на дворе, а мы всё на допотопных серваках сидим.");
         break;
      case 7:
         ShowText?.(babladmin,"Похоже, надо кардинально ситуацию менять. Переходить, например, на хьюлетовскую блейд-систему, на интелях..");
         break;
      case 8:
         ShowText?.(babladmin,"Во-первых, будет полный удаленный контроль через аппаратные управляющие модули. Можно будет на 100% понимать, что с серверами происходит. И, главное, не вставая с места!");
         break;
      case 9:
         ShowText?.(babladmin,"Во-вторых, охлаждение у них будет динамическое, и если вдруг температура внутри поднимется слишком сильно, они отключатся, закрыв все приложения.");
         break;
      case 10:
         ShowText?.(bablpers,"Не возражаю, коллега. Покупайте то, что считаете нужным.");
         break;
      default:
         pers?._parent?.gotoAndPlay?.(pers?._parent?._currentframe + 1);
   }
   phrase++;
};
ShowBabl = function ShowBabl(obj)
{
   obj?.pov?.gotoAndPlay?.(2);
};
InitDialog = function InitDialog()
{
   this?.swapDepths?.(_root?.getNextHighestDepth?.());
   (big ?? __sink).useHandCursor = true;
   (big ?? __sink).onRelease = function()
   {
      if(current_object?.txt?.text?.length < current_text?.length)
      {
         clearInterval?.(intervalId);
         (current_object?.txt ?? __sink).text = current_text;
      }
      else
      {
         NextPhrase?.();
      }
   };
   (big ?? __sink).onKeyDown = function()
   {
      if(Key?.isDown?.(32))
      {
         big?.onRelease?.();
      }
   };
   Key?.addListener?.(big);
   (pers?.pers ?? __sink).looper = 0;
   pers?.pers?.play?.();
   setTimeout?.(NextPhrase,500);
};



intervalId = null;
phrase = 0;

current_text = "";
k = 0;
InitDialog?.();
setTimeout?.(ShowBabl,300,babladmin);
setTimeout?.(ShowBabl,300,bablpers);
stop?.();
LetterByLetter = function()
{
   if(current_object?.txt?.text?.length < current_text?.length)
   {
      (current_object?.txt ?? __sink).text += current_text?.charAt?.(k);
      k++;
   }
   if(__eq(current_object?.txt?.text?.length , current_text?.length))
   {
      clearInterval?.(intervalId);
   }
};
ShowText = function(obj, txtstr)
{
   if(!__eq(intervalId , null))
   {
      clearInterval?.(intervalId);
   }
   current_object = obj;
   current_text = txtstr;
   (current_object?.txt ?? __sink).text = "";
   k = 0;
   intervalId = setInterval?.(this,"LetterByLetter",1);
};
`],"1928:10":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
pers?.pers?.gotoAndStop?.(1);
`],"1928:1":[`pers?.pers?.gotoAndStop?.(1);
(_global ?? __sink).consEnabled = false;
phone?.gotoAndPlay?.(2);
`],"1928:2":[`pers?.pers?.gotoAndStop?.(1);
(_global ?? __sink).consEnabled = false;
`],"1321:59":[`angel = true;
`],"1321:268":[`angel = false;
`],"1321:180":[`LSound?.getInstance?.()?.start?.("angel");
`],"1321:459":[`stop?.();
_global?.main_theme?.stop?.();
`],"0:56":[`stop?.();
`],"560:1":[`bl = _parent?.getBytesLoaded?.();
bt = _parent?.getBytesTotal?.();
_xscale = 100 - 100 * (bl / bt);
mk = Math?.round?.(100 * (bl / bt));
(_parent ?? __sink).mk = Number?.(mk) + "%";
if(__eq(bt , bl))
{
   if(__eq(_root?.lds , 0))
   {
      _parent?.gotoAndStop?.(2);
   }
}
`],"560:2":[`gotoAndPlay?.(1);
`],"2352:1":[`stop?.();
`],"2355:18":[`stop?.();
(_global ?? __sink).consEnabled = true;
`],"2355:9":[`ReturnFunction = function ReturnFunction(obj)
{
   bablobj?.broadcastMessage?.("ready",conversation);
   clearTimeout?.(obj?.my_timedProcess);
};
ShowBabl = function ShowBabl(obj)
{
   obj?.pov?.gotoAndPlay?.(2);
};


this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpfast");
this?.mus?.start?.(0,1);
stop?.();
k = 0;
bablobj = new Object();
babl = new Object();


counter = 0;
(bablpers ?? __sink).counter = counter;
(babladmin ?? __sink).counter = counter;
conversation = 0;
LetterByLetter = function(obj, txtstr)
{
   var _loc1_;
   if(!__eq(obj?.txt?.text?.length , txtstr?.length))
   {
      _loc1_ = txtstr;
      _loc1_ = _loc1_?.split?.("");
      if(!__eq(_loc1_?.[k] , undefined))
      {
         (obj?.txt ?? __sink).text += _loc1_?.[k];
         s++;
      }
      k++;
      (obj ?? __sink).counter++;
   }
};
ShowText = function(obj, txtstr, interv)
{
   if(!__eq(intervalId , null))
   {
      clearInterval?.(intervalId);
   }
   (obj?.txt ?? __sink).text = "";
   (obj ?? __sink).counter = 0;
   intervalId = setInterval?.(this,"LetterByLetter",interv,obj,txtstr);
   (obj ?? __sink).useHandCursor = true;
   (obj ?? __sink).onRelease = function()
   {
      var _loc1_;
      if(!__eq(obj?.txt?.text?.length , txtstr?.length))
      {
         if(__eq(pon , 1))
         {
            (obj ?? __sink).my_timedProcess = setTimeout?.(ReturnFunction,300,obj);
            pon = 0;
         }
         (obj?.txt ?? __sink).text = "";
         _loc1_ = txtstr;
         _loc1_ = _loc1_?.split?.("");
         i = 0;
         while(i < _loc1_?.length)
         {
            if(__eq(i , 40) || __eq(i , 80) || __eq(i , 120))
            {
               (obj?.txt ?? __sink).text += _loc1_?.[i];
            }
            else
            {
               (obj?.txt ?? __sink).text += _loc1_?.[i];
            }
            i++;
         }
         clearInterval?.(intervalId);
         (obj ?? __sink).counter = 0;
         pon = 1;
      }
      else
      {
         delete obj?.onKeyDown;
         delete obj?.onRelease;
         (obj ?? __sink).useHandCursor = false;
         clearTimeout?.(obj?.my_timedProcess);
         ReturnFunction?.(obj);
      }
   };
   (pers ?? __sink).useHandCursor = true;
   (big ?? __sink).onRelease = function()
   {
      var _loc1_;
      if(!__eq(obj?.txt?.text?.length , txtstr?.length))
      {
         if(__eq(pon , 1))
         {
            (obj ?? __sink).my_timedProcess = setTimeout?.(ReturnFunction,300,obj);
            pon = 0;
         }
         (obj?.txt ?? __sink).text = "";
         _loc1_ = txtstr;
         _loc1_ = _loc1_?.split?.("");
         i = 0;
         while(i < _loc1_?.length)
         {
            if(__eq(i , 40) || __eq(i , 80) || __eq(i , 120))
            {
               (obj?.txt ?? __sink).text += _loc1_?.[i];
            }
            else
            {
               (obj?.txt ?? __sink).text += _loc1_?.[i];
            }
            i++;
         }
         clearInterval?.(intervalId);
         (obj ?? __sink).counter = 0;
         pon = 1;
      }
      else
      {
         delete obj?.onKeyDown;
         delete obj?.onRelease;
         (obj ?? __sink).useHandCursor = false;
         clearTimeout?.(obj?.my_timedProcess);
         ReturnFunction?.(obj);
      }
   };
   (obj ?? __sink).onKeyDown = function()
   {
      if(Key?.isDown?.(32))
      {
         obj?.onRelease?.();
      }
   };
   Key?.addListener?.(obj);
};
(babl ?? __sink).ready = function(conv)
{
   var _loc2_;
   var _loc1_;
   switch(conv)
   {
      case 0:
         (pers?.pers ?? __sink).looper = 0;
         pers?.pers?.play?.();
         (pers ?? __sink).my_timedProcess = setTimeout?.(ReturnFunction,500,pers);
         _loc2_ = setTimeout?.(ShowBabl,300,babladmin);
         _loc1_ = setTimeout?.(ShowBabl,300,bablpers);
         conversation = 1;
         break;
      case 1:
         str = "Это системный администратор. Скажите, у Вас коммутатор в розетку подключен?";
         ShowText?.(babladmin,str,1);
         conversation = 2;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 2:
         str = "А что это такое?? Не поняла!!!";
         ShowText?.(bablpers,str,1);
         conversation = 3;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 3:
         str = "На прошлой неделе я объяснял вам, что ваш коммутатор должен быть всегда подключен в розетку. Помните?";
         ShowText?.(babladmin,str,1);
         conversation = 4;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 4:
         str = "На прошлой неделе?? Эта та черная коробочка?! Я сейчас посмотрю...";
         ShowText?.(bablpers,str,1);
         s = 0;
         pon = 0;
         k = 0;
         conversation = 5;
         break;
      case 5:
         str = "...да, она не подключена. Это девчата чай кипятили и оставили. Мне её включить?";
         ShowText?.(bablpers,str,1);
         conversation = 6;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 6:
         str = "Не выключайте её больше!";
         ShowText?.(babladmin,str,1);
         conversation = 7;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 7:
         pers?._parent?.gotoAndPlay?.(pers?._parent?._currentframe + 1);
      default:
         return;
   }
};
AsBroadcaster?.initialize?.(bablobj);
bablobj?.addListener?.(babl);
bablobj?.broadcastMessage?.("ready",conversation);
this?.swapDepths?.(_root?.getNextHighestDepth?.());
`],"2355:10":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
pers?.pers?.gotoAndStop?.(1);
`],"2355:1":[`stop?.();
`],"2355:2":[`pers?.pers?.gotoAndStop?.(1);
(_global ?? __sink).consEnabled = false;
`],"0:33":[`stop?.();
(_global?.lastPhone ?? __sink)._y = -5000;
`],"1176:1":[`i = 0;
while(i < 11)
{
   this?.["c" + i]?.label?.gotoAndStop?.(i + 1);
   i++;
}
stop?.();
`],"1720:1":[`stop?.();
`],"1720:31":[""],"1720:30":[`stop?.();
`],"551:61":[`(_root ?? __sink).lds = 0;
`],"551:510":[`gotoAndPlay?.(73);
`],"551:1":[`(_root ?? __sink).lds = 1;
`],"1727:21":[`stop?.();
`],"1727:1":[`stop?.();
(this ?? __sink).onRollOver = function()
{
   if(__eq(_global?.consEnabled , true))
   {
      this?.gotoAndPlay?.(this?._currentframe + 1);
      delete this?.onRollOver;
   }
};
(this ?? __sink).onRollOut = function()
{
   if(__eq(_global?.consEnabled , true))
   {
      this?.gotoAndStop?.(1);
      delete this?.onRollOut;
   }
};
(this ?? __sink).onRelease = function()
{
   if(__eq(_global?.consEnabled , true))
   {
      (_root?.stick ?? __sink)._visible = true;
      _root?.stick?.gotoAndPlay?.(1);
      (this ?? __sink)._visible = false;
   }
};
`],"486:1":[`stop?.();
`],"0:34":[`stop?.();
(_global?.lastPhone ?? __sink)._y = -5000;
`],"569:1":[`stop?.();
`],"569:2":[`stop?.();
`],"629:4":[`stop?.();
`],"616:1":[`stop?.();
`],"616:2":[`stop?.();
`],"2440:1":[`stop?.();
`],"2440:2":[`_parent?.gotoAndPlay?.(2);
`],"2440:13":[`stop?.();
`],"1807:1":[`stop?.();
`],"473:1":[`mx?.skins?.ColoredSkinElement?.setColorStyle?.(this,"highlightColor");
`],"1652:1":[`stop?.();
`],"1690:42":[`(_parent ?? __sink).comn += "--- " + f + " ping statistics ---<br>3 packets transmitted, 0 received, 100% packet loss, time 2010ms<br>sysadmin@myhost:~$ ";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1690:1":[`stop?.();
(_root ?? __sink).no = 0;
`],"1690:2":[`(_root ?? __sink).no = 1;
`],"471:1":[`mx?.skins?.ColoredSkinElement?.setColorStyle?.(this,"borderColor");
`],"2485:11":[`stop?.();
`],"1451:269":[`gotoAndPlay?.(51);
`],"2482:11":[`stop?.();
`],"2644:1":[`(light ?? __sink)._alpha = _root?.lfactor;
`],"2644:3":[`(light ?? __sink)._alpha = _root?.lfactor;
`],"412:1":[`stop?.();
`],"412:2":[`stop?.();
`],"1061:1":[`i = 0;
while(i < 11)
{
   this?.["c" + i]?.label?.gotoAndStop?.(i + 1);
   i++;
}
stop?.();
`],"2610:10":[`stop?.();
`],"819:1":[`(msk ?? __sink).cacheAsBitmap = (tr ?? __sink).cacheAsBitmap = true;
tr?.setMask?.(msk);
`],"2425:118":[`gotoAndPlay?.(102);
`],"492:1":[`stop?.();
`],"1059:1":[`stop?.();
`],"1059:2":[`stop?.();
`],"1898:1":[`stop?.();
`],"828:94":[`stop?.();
`],"1691:18":[`(_parent ?? __sink).comn += "r";
`],"1691:27":[`(_parent ?? __sink).comn += "<br>Welcome to print management.<br>    * Type \\"S\\" to view print spooler<br>    * Type \\"C\\" to clear print spooler<br>    * Type \\"Q\\" to close connection<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
(_root ?? __sink).scq = 1;
`],"1691:9":[`(_parent ?? __sink).comn += "p";
`],"1691:21":[`(_parent ?? __sink).comn += "t";
`],"1691:6":[`(_parent ?? __sink).comn += "u";
`],"1691:1":[`stop?.();
`],"1691:12":[`(_parent ?? __sink).comn += "p";
`],"1691:3":[`(_parent ?? __sink).comn += "s";
`],"1691:15":[`(_parent ?? __sink).comn += "o";
`],"1691:22":[`(_parent ?? __sink).comn += "<br>Password:";
`],"1691:2":[`(_parent ?? __sink).comn += "Trying 192.168.100.10...<br>Connected.<br>Login:";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1806:75":[`gotoAndPlay?.(51);
`],"2673:12":[`stop?.();
`],"1264:34":[`stop?.();
`],"1069:60":[`this?._parent?.gotoAndStop?.(1);
`],"482:1":[""],"1899:11":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
stop?.();
(pers?.pers ?? __sink).looper = 0;
pers?.pers?.gotoAndStop?.(1);
phone?.gotoAndPlay?.(22);
phone?._parent?.gotoAndPlay?.(phone?._parent?._currentframe + 1);
delete phone?.onRelease;
(phone ?? __sink).useHandCursor = false;
pers?.pers?.stop?.();
(_global ?? __sink).newTask = true;
_root?.blok?.gotoAndStop?.(1);
_root?.blok?.ko?.play?.();
(_global ?? __sink).schem_num = 3;
(_root?.schtxt ?? __sink).text = "test=" + _global?.schem_num;
`],"1899:20":[`stop?.();
(_global ?? __sink).lastPhone = this;
(_global ?? __sink).bosssay1 = true;
(_global ?? __sink).consEnabled = true;
(gameDriver ?? __sink).etap = "two1";
(Console ?? __sink).level = 2;
`],"1899:10":[`NextPhrase = function NextPhrase()
{
   switch(phrase)
   {
      case 0:
         ShowText?.(bablpers,"Уважаемый коллега! Звоню, чтобы сообщить Вам, что из моего принтера, на внушающей опасения скорости, появляется большое количество счетов и товарных накладных.");
         break;
      case 1:
         ShowText?.(bablpers,"Я несколько утомлен этим непрекращающимся явлением, посему не могли бы Вы помочь мне с ним справиться? Заранее большое спасибо.");
         break;
      default:
         pers?._parent?.gotoAndPlay?.(pers?._parent?._currentframe + 1);
   }
   phrase++;
};
ShowBabl = function ShowBabl(obj)
{
   obj?.pov?.gotoAndPlay?.(2);
};
InitDialog = function InitDialog()
{
   this?.swapDepths?.(_root?.getNextHighestDepth?.());
   (big ?? __sink).useHandCursor = true;
   (big ?? __sink).onRelease = function()
   {
      if(current_object?.txt?.text?.length < current_text?.length)
      {
         clearInterval?.(intervalId);
         (current_object?.txt ?? __sink).text = current_text;
      }
      else
      {
         NextPhrase?.();
      }
   };
   (big ?? __sink).onKeyDown = function()
   {
      if(Key?.isDown?.(32))
      {
         big?.onRelease?.();
      }
   };
   Key?.addListener?.(big);
   (pers?.pers ?? __sink).looper = 0;
   pers?.pers?.play?.();
   setTimeout?.(NextPhrase,500);
};



intervalId = null;
phrase = 0;

current_text = "";
k = 0;
InitDialog?.();
setTimeout?.(ShowBabl,300,bablpers);
(gameDriver ?? __sink).etap = "two1";
stop?.();
LetterByLetter = function()
{
   if(current_object?.txt?.text?.length < current_text?.length)
   {
      (current_object?.txt ?? __sink).text += current_text?.charAt?.(k);
      k++;
   }
   if(__eq(current_object?.txt?.text?.length , current_text?.length))
   {
      clearInterval?.(intervalId);
   }
};
ShowText = function(obj, txtstr)
{
   if(!__eq(intervalId , null))
   {
      clearInterval?.(intervalId);
   }
   current_object = obj;
   current_text = txtstr;
   (current_object?.txt ?? __sink).text = "";
   k = 0;
   intervalId = setInterval?.(this,"LetterByLetter",1);
};
`],"1899:1":[`stop?.();
`],"1899:2":[`pers?.pers?.gotoAndStop?.(1);
(pers?.pers ?? __sink).looper = 1;
(bablpers?.txt ?? __sink).text = "";
phone?.gotoAndPlay?.(2);
(_global ?? __sink).consEnabled = false;
`],"2611:1":[`stop?.();
`],"2611:114":[`stop?.();
`,`_root?.gotoAndStop?.(51);
`],"1897:216":[`gotoAndPlay?.(193);
`],"668:14":[`stop?.();
(this ?? __sink)._visible = false;
_root?.gotoAndStop?.(53);
`],"1419:19":[`stop?.();
`],"2439:19":[`stop?.();
`],"650:187":[`stop?.();
(_parent ?? __sink)._visible = false;
_root?.gotoAndStop?.(30);
`],"2292:18":[`stop?.();
(_global ?? __sink).consEnabled = true;
(gameDriver ?? __sink).etap = "five3";
(_global ?? __sink).lastPhone = this;
mc = this?._parent?.createEmptyMovieClip?.("timer",this?._parent?.getNextHighestDepth?.());
(mc ?? __sink).it = 0;
(_global ?? __sink).consEnabled = true;
(mc ?? __sink).tlf = this;
(mc ?? __sink).onEnterFrame = function()
{
   (this ?? __sink).it++;
   if(this?.it > 200)
   {
      (this?.tlf ?? __sink)._visible = false;
      (this?.tlf ?? __sink)._y = -5000;
      _root?.gotoAndStop?.(39);
      delete this?.onEnterFrame;
      this?.removeMovieClip?.();
   }
};
`],"2292:9":[`NextPhrase = function NextPhrase()
{
   switch(phrase)
   {
      case 0:
         ShowText?.(babladmin,"Привет. Посмотри, должно все работать.");
         break;
      case 1:
         ShowText?.(bablpers,"Да, всё – Ок!");
         break;
      case 2:
         ShowText?.(babladmin,"С тебя пиво!");
         break;
      default:
         pers?._parent?.gotoAndPlay?.(pers?._parent?._currentframe + 1);
   }
   phrase++;
};
ShowBabl = function ShowBabl(obj)
{
   obj?.pov?.gotoAndPlay?.(2);
};
InitDialog = function InitDialog()
{
   this?.swapDepths?.(_root?.getNextHighestDepth?.());
   (big ?? __sink).useHandCursor = true;
   (big ?? __sink).onRelease = function()
   {
      if(current_object?.txt?.text?.length < current_text?.length)
      {
         clearInterval?.(intervalId);
         (current_object?.txt ?? __sink).text = current_text;
      }
      else
      {
         NextPhrase?.();
      }
   };
   (big ?? __sink).onKeyDown = function()
   {
      if(Key?.isDown?.(32))
      {
         big?.onRelease?.();
      }
   };
   Key?.addListener?.(big);
   (pers?.pers ?? __sink).looper = 0;
   pers?.pers?.play?.();
   setTimeout?.(NextPhrase,500);
};



intervalId = null;
phrase = 0;

current_text = "";
k = 0;
InitDialog?.();
setTimeout?.(ShowBabl,300,babladmin);
setTimeout?.(ShowBabl,300,bablpers);
stop?.();
LetterByLetter = function()
{
   if(current_object?.txt?.text?.length < current_text?.length)
   {
      (current_object?.txt ?? __sink).text += current_text?.charAt?.(k);
      k++;
   }
   if(__eq(current_object?.txt?.text?.length , current_text?.length))
   {
      clearInterval?.(intervalId);
   }
};
ShowText = function(obj, txtstr)
{
   if(!__eq(intervalId , null))
   {
      clearInterval?.(intervalId);
   }
   current_object = obj;
   current_text = txtstr;
   (current_object?.txt ?? __sink).text = "";
   k = 0;
   intervalId = setInterval?.(this,"LetterByLetter",1);
};
`],"2292:10":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
pers?.pers?.gotoAndStop?.(1);
`],"2292:1":[`stop?.();
pers?.pers?.gotoAndStop?.(1);
`],"2292:2":[`pers?.pers?.gotoAndStop?.(1);
(_global ?? __sink).consEnabled = false;
`],"1682:11":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
(pers?.pers ?? __sink).looper = 0;
pers?.pers?.gotoAndStop?.(1);
phone?.gotoAndPlay?.(22);
delete phone?.onRelease;
(phone ?? __sink).useHandCursor = false;
pers?.pers?.stop?.();
(_global ?? __sink).newTask = true;
_root?.blok?.gotoAndStop?.(1);
_root?.blok?.ko?.play?.();
`],"1682:20":[`stop?.();
(gameDriver ?? __sink).etap = "one1";
(_global ?? __sink).lastPhone = this;
(_global ?? __sink).consEnabled = true;
`],"1682:10":[`NextPhrase = function NextPhrase()
{
   switch(phrase)
   {
      case 0:
         ShowText?.(bablpers,"Уважаемый коллега, к сожалению, сетевой принтер (IP 192.168.100.10) не осуществляет печати отправленных заданий.");
         break;
      case 1:
         ShowText?.(bablpers,"У нас с коллегами нет предположений относительно возможных причин неполадки, не могли бы Вы быть столь любезны, чтобы помочь нам справиться с ней?");
         break;
      case 2:
         ShowText?.(bablpers,"Заранее благодарю от имени всего коллектива финансового отдела.");
         break;
      default:
         pers?._parent?.gotoAndPlay?.(pers?._parent?._currentframe + 1);
   }
   phrase++;
};
ShowBabl = function ShowBabl(obj)
{
   obj?.pov?.gotoAndPlay?.(2);
};
InitDialog = function InitDialog()
{
   this?.swapDepths?.(_root?.getNextHighestDepth?.());
   (big ?? __sink).useHandCursor = (big2 ?? __sink).useHandCursor = true;
   (big ?? __sink).onRelease = (big2 ?? __sink).onRelease = function()
   {
      if(current_object?.txt?.text?.length < current_text?.length)
      {
         clearInterval?.(intervalId);
         (current_object?.txt ?? __sink).text = current_text;
      }
      else
      {
         NextPhrase?.();
      }
   };
   (big ?? __sink).onKeyDown = function()
   {
      if(Key?.isDown?.(32))
      {
         big?.onRelease?.();
      }
   };
   Key?.addListener?.(big);
   (pers?.pers ?? __sink).looper = 0;
   pers?.pers?.play?.();
   setTimeout?.(NextPhrase,500);
};



intervalId = null;
phrase = 0;

current_text = "";
k = 0;
InitDialog?.();
setTimeout?.(ShowBabl,300,bablpers);
stop?.();
LetterByLetter = function()
{
   if(current_object?.txt?.text?.length < current_text?.length)
   {
      (current_object?.txt ?? __sink).text += current_text?.charAt?.(k);
      k++;
   }
   if(__eq(current_object?.txt?.text?.length , current_text?.length))
   {
      clearInterval?.(intervalId);
   }
};
ShowText = function(obj, txtstr)
{
   if(!__eq(intervalId , null))
   {
      clearInterval?.(intervalId);
   }
   current_object = obj;
   current_text = txtstr;
   (current_object?.txt ?? __sink).text = "";
   k = 0;
   intervalId = setInterval?.(this,"LetterByLetter",1);
};
`],"1682:1":[`stop?.();
(_global ?? __sink).phone = this;
`],"1682:2":[`pers?.gotoAndStop?.("buhgalter");
pers?.pers?.gotoAndStop?.(1);
(pers?.pers ?? __sink).looper = 1;
(bablpers?.txt ?? __sink).text = "";
phone?.gotoAndPlay?.(2);
(_global ?? __sink).consEnabled = false;
_root?.so?.swapDepths?.(_root?.getNextHighestDepth?.());
`],"1685:20":[`(_parent ?? __sink).comn += "<br>64 bytes from " + ping + ": icmp_seq=2 ttl=64 time=1.00 ms";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1685:10":[`(_parent ?? __sink).comn += "64 bytes from " + ping + ": icmp_seq=1 ttl=64 time=1.66 ms";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1685:1":[`stop?.();
(_root ?? __sink).no = 0;
`],"1685:30":[`(_parent ?? __sink).comn += "<br>64 bytes from " + ping + ": icmp_seq=3 ttl=64 time=1.00 ms<br><br>--- " + ping + " ping statistics ---<br>3 packets transmitted, 3 received, 0% packet loss, time 1998ms<br>rtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms<br>sysadmin@myhost:~$ ";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1685:2":[`(_root ?? __sink).no = 1;
`],"2000:1":[`stop?.();
`],"491:1":[`stop?.();
`],"436:7":[`io = "S";
`],"436:11":[`io = "S";
`],"436:9":[`io = "S";
`],"436:8":[`io = "S";
`],"436:6":[`io = "S";
`],"436:10":[`io = "S";
`],"436:1":[`io = "sekretar";
`],"436:4":[`io = "S";
`],"436:3":[`io = "local";
`],"436:2":[`io = "menedger";
`],"436:5":[`io = "S";
`],"2667:1":[`stop?.();
`],"1224:207":[`gotoAndPlay?.(135);
`],"2658:18":[`stop?.();
(gameDriver ?? __sink).nowLevel = 10;
(gameDriver ?? __sink).etap = "final";
(this ?? __sink)._visible = false;
(_global ?? __sink).finsch = true;
(_global?.schFinn ?? __sink)._visible = true;
_global?.schFinn?.gotoAndPlay?.(2);
(_global ?? __sink).consEnabled = true;
`],"2658:9":[`NextPhrase = function NextPhrase()
{
   switch(phrase)
   {
      case 0:
         ShowText?.(bablpers,"Что произошло, коллега?");
         break;
      case 1:
         ShowText?.(bablpers,"В помещении офиса погас свет, я и весь коллектив этим происшествием крайне взволнованы. Знаете ли Вы, в чем причина?");
         break;
      case 2:
         ShowText?.(babladmin,"Догадываюсь.");
         break;
      case 3:
         ShowText?.(bablpers,"Раскройте же мне её, друг! Давайте вместе искать выход из этой не простой ситуации!");
         break;
      case 4:
         ShowText?.(babladmin,"После того, как я подключил новый отдел, и он приступил к работе, резко возросла нагрузка на сервера.");
         break;
      case 5:
         ShowText?.(babladmin,"Серверы стали потреблять слишком много энергии, поэтому возник сбой в электроснабжении.");
         break;
      case 6:
         ShowText?.(bablpers,"И как же теперь быть? Мы не можем влиять на электроснабжение офисного центра!");
         break;
      case 7:
         ShowText?.(babladmin,"Знаю. Но мы можем влиять на построение нашей внутренней инфраструктуры, в том числе на то, чтобы она была более энергоэкономичной и защищённой от сбоев питания.");
         break;
      case 8:
         ShowText?.(bablpers,"???");
         break;
      case 9:
         ShowText?.(babladmin,"Наша инфраструктура может быть полностью эффективной только тогда, когда мы заменим все старые серверы на блейды НР. Для всей серверной полки питание зарезервировано...");
         break;
      case 10:
         ShowText?.(babladmin,"...и распределяется оптимально между серверами таким образом, что перерасход или выход значений энергопотребления за рамки допустимого - невозможен.");
         break;
      case 11:
         ShowText?.(babladmin,"Такие полезные фичи возможны только в хьюлеттовской блейд-системе. В противном случае мы не застрахованы от подобных траблов с электричеством.");
         break;
      case 12:
         ShowText?.(bablpers,"Нет-нет, мы не можем этого допустить! Покупайте что хотите.");
         break;
      case 13:
         ShowText?.(babladmin,"О\\'кей, всё будет работать.");
         break;
      default:
         pers?._parent?.gotoAndPlay?.(pers?._parent?._currentframe + 1);
   }
   phrase++;
};
ShowBabl = function ShowBabl(obj)
{
   obj?.pov?.gotoAndPlay?.(2);
};
InitDialog = function InitDialog()
{
   this?.swapDepths?.(_root?.getNextHighestDepth?.());
   (big ?? __sink).useHandCursor = true;
   (big ?? __sink).onRelease = function()
   {
      if(current_object?.txt?.text?.length < current_text?.length)
      {
         clearInterval?.(intervalId);
         (current_object?.txt ?? __sink).text = current_text;
      }
      else
      {
         NextPhrase?.();
      }
   };
   (big ?? __sink).onKeyDown = function()
   {
      if(Key?.isDown?.(32))
      {
         big?.onRelease?.();
      }
   };
   Key?.addListener?.(big);
   (pers?.pers ?? __sink).looper = 0;
   pers?.pers?.play?.();
   setTimeout?.(NextPhrase,500);
};



intervalId = null;
phrase = 0;

current_text = "";
k = 0;
InitDialog?.();
setTimeout?.(ShowBabl,300,babladmin);
setTimeout?.(ShowBabl,300,bablpers);
stop?.();
LetterByLetter = function()
{
   if(current_object?.txt?.text?.length < current_text?.length)
   {
      (current_object?.txt ?? __sink).text += current_text?.charAt?.(k);
      k++;
   }
   if(__eq(current_object?.txt?.text?.length , current_text?.length))
   {
      clearInterval?.(intervalId);
   }
};
ShowText = function(obj, txtstr)
{
   if(!__eq(intervalId , null))
   {
      clearInterval?.(intervalId);
   }
   current_object = obj;
   current_text = txtstr;
   (current_object?.txt ?? __sink).text = "";
   k = 0;
   intervalId = setInterval?.(this,"LetterByLetter",1);
};
`],"2658:10":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
pers?.pers?.gotoAndStop?.(1);
`],"2658:1":[`pers?.pers?.gotoAndStop?.(1);
(_global ?? __sink).consEnabled = false;
phone?.gotoAndPlay?.(2);
`],"2658:2":[`pers?.pers?.gotoAndStop?.(1);
(_global ?? __sink).consEnabled = false;
`],"466:1":[`mx?.skins?.ColoredSkinElement?.setColorStyle?.(this,"shadowColor");
`],"2251:175":[`gotoAndPlay?.(160);
`],"1420:1":[`stop?.();
`],"1420:2":[`_parent?.gotoAndPlay?.(2);
`],"1420:13":[`stop?.();
`],"2632:19":[`stop?.();
`],"2632:1":[`stop?.();
`],"1225:1":[`stop?.();
(_global ?? __sink).bugaga = this;
`],"602:4":[`stop?.();
`],"2030:18":[`stop?.();
(_global ?? __sink).nowPhone = this;
(_global ?? __sink).consEnabled = true;
(gameDriver ?? __sink).etap = "four1";
(_global ?? __sink).lastPhone = this;
`],"2030:9":[`NextPhrase = function NextPhrase()
{
   switch(phrase)
   {
      case 0:
         ShowText?.(bablpers,"Привет, как дела? Слушай, представляешь, я на корпоративную почту не могу зайти.");
         break;
      case 1:
         ShowText?.(bablpers,"Забыла пароль, представляешь? Такая дура! Помоги, пожалуйста!");
         break;
      case 2:
         ShowText?.(babladmin,"Гы. Адрес почты какой?");
         break;
      case 3:
         ShowText?.(bablpers,"Не понимаю, кто? Кто какой? Ты о чем? Объясни, пожалуйста, подробнее. Дело в том, что я такая дура..");
         break;
      case 4:
         ShowText?.(babladmin,"Гы-гы. Когда в почту заходишь, там две вещи нужно вписать.");
         break;
      case 5:
         ShowText?.(babladmin,"Вторая вещь – пароль, а до него – еще какое-то слово, перед знаком собачки стоит, какое у тебя?");
         break;
      case 6:
         ShowText?.(bablpers,"Аа, я поняла! у меня – kotenok_mur!");
         break;
      case 7:
         ShowText?.(babladmin,"О’кей, жди, перезвоню.");
         break;
      default:
         pers?._parent?.gotoAndPlay?.(pers?._parent?._currentframe + 1);
   }
   phrase++;
};
ShowBabl = function ShowBabl(obj)
{
   obj?.pov?.gotoAndPlay?.(2);
};
InitDialog = function InitDialog()
{
   this?.swapDepths?.(_root?.getNextHighestDepth?.());
   (big ?? __sink).useHandCursor = true;
   (big ?? __sink).onRelease = function()
   {
      if(current_object?.txt?.text?.length < current_text?.length)
      {
         clearInterval?.(intervalId);
         (current_object?.txt ?? __sink).text = current_text;
      }
      else
      {
         NextPhrase?.();
      }
   };
   (big ?? __sink).onKeyDown = function()
   {
      if(Key?.isDown?.(32))
      {
         big?.onRelease?.();
      }
   };
   Key?.addListener?.(big);
   (pers?.pers ?? __sink).looper = 0;
   pers?.pers?.play?.();
   setTimeout?.(NextPhrase,500);
};



intervalId = null;
phrase = 0;

current_text = "";
k = 0;
InitDialog?.();
setTimeout?.(ShowBabl,300,babladmin);
setTimeout?.(ShowBabl,300,bablpers);
stop?.();
LetterByLetter = function()
{
   if(current_object?.txt?.text?.length < current_text?.length)
   {
      (current_object?.txt ?? __sink).text += current_text?.charAt?.(k);
      k++;
   }
   if(__eq(current_object?.txt?.text?.length , current_text?.length))
   {
      clearInterval?.(intervalId);
   }
};
ShowText = function(obj, txtstr)
{
   if(!__eq(intervalId , null))
   {
      clearInterval?.(intervalId);
   }
   current_object = obj;
   current_text = txtstr;
   (current_object?.txt ?? __sink).text = "";
   k = 0;
   intervalId = setInterval?.(this,"LetterByLetter",1);
};
`],"2030:10":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
(pers?.pers ?? __sink).looper = 0;
pers?.pers?.gotoAndStop?.(1);
delete phone?.onRelease;
(phone ?? __sink).useHandCursor = false;
pers?.pers?.stop?.();
(_global ?? __sink).newTask = true;
_root?.blok?.gotoAndStop?.(1);
_root?.blok?.ko?.play?.();
`],"2030:1":[`stop?.();
pers?.pers?.gotoAndStop?.(1);
(_global ?? __sink).consEnabled = true;
`],"2030:2":[`(_global ?? __sink).consEnabled = false;
(gameDriver ?? __sink).nowLevel = 4;
(gameDriver ?? __sink).etap = "four1";
`],"2659:166":[`stop?.();
`],"2659:167":[`stop?.();
`],"2657:1":[`stop?.();
`],"34:6":[`gotoAndPlay?.(5);
`],"34:1":[`stop?.();
s = 0;
onEnterFrame = function()
{
   s++;
   if(__eq(s , po))
   {
      play?.();
   }
};
`],"34:5":[`stop?.();
my_sounds2 = new Sound();
my_sounds2?.attachSound?.("2");
my_sounds2?.setVolume?.(30);
my_sounds2?.start?.();
`],"2650:1":[`(light ?? __sink)._alpha = (_root ?? __sink).lfactor = int?.(random?.(20)) + 50;
`],"2650:3":[`(light ?? __sink)._alpha = (_root ?? __sink).lfactor = int?.(random?.(20)) + 50;
`],"317:431":[`gotoAndPlay?.(425);
`],"0:29":[`toEnd = function toEnd()
{
   _global?.schFinn?.gotoAndPlay?.(16);
   _root?.gotoAndStop?.(56);
};
theEnd = function theEnd()
{
   _root?.gotoAndStop?.(57);
   (_global?.schFinn ?? __sink)._visible = false;
};


(_global ?? __sink).scper = schema_perehod;
`,`(_root ?? __sink).day2 = function()
{
   (_root?.txt ?? __sink).text = "45";
   _root?.gotoAndStop?.(45);
};
(_root ?? __sink).day2Start = function()
{
   (_root?.perehods ?? __sink)._visible = true;
   _root?.perehods?.gotoAndStop?.(3);
};
(_root ?? __sink).day2Begin = function()
{
   (_root?.perehods ?? __sink)._visible = false;
   (_root?.schema_perehod ?? __sink)._visible = false;
   (_root?.schema1 ?? __sink)._visible = false;
   _root?.gotoAndStop?.(35);
};
(_root ?? __sink).day3end = function()
{
   _root?.gotoAndStop?.(42);
   _root?.blok?.gotoAndStop?.(1);
   _root?.blok?.ko?.gotoAndPlay?.(1);
};
(_root ?? __sink).toDay3 = function()
{
   (gameDriver ?? __sink).etap = "six5";
   (_root?.perehods ?? __sink)._visible = true;
   _root?.perehods?.gotoAndStop?.(5);
};
(_root ?? __sink).day4Start = function()
{
   (_root?.perehods ?? __sink)._visible = false;
   _root?.gotoAndStop?.(43);
};
`,`(schema1 ?? __sink)._visible = false;
(schema_perehod ?? __sink)._visible = false;
(perehods ?? __sink)._visible = false;
stop?.();
`,`delChick = function delChick()
{
   s = 0;
   i = 0;
   while(i < 9)
   {
      s++;
      this?.attachMovie?.("d","g" + i + "g" + s,s);
      (this?.["g" + i + "g" + s] ?? __sink)._x = 30 + 96 * i;
      (this?.["g" + i + "g" + s] ?? __sink)._y = 110;
      i++;
   }
};

stop?.();
(_root ?? __sink).sound_n = 1;
`],"2187:1":[`stop?.();
`],"58:6":[`gotoAndPlay?.(5);
`],"58:1":[`stop?.();
s = 0;
onEnterFrame = function()
{
   s++;
   if(__eq(s , po))
   {
      play?.();
   }
};
`],"58:5":[`stop?.();
my_sounds8 = new Sound();
my_sounds8?.attachSound?.("8");
my_sounds8?.setVolume?.(30);
my_sounds8?.start?.();
`],"2348:1":[`stop?.();
`],"0:27":[`generator = function generator()
{
   l = 1;
   m = random?.(8);
   var _loc1_ = mas;
   _loc1_ = _loc1_?.split?.("|");
   c = 0;
   while(c < _loc1_?.length)
   {
      if(__eq(_loc1_?.[c] , m))
      {
         generator?.();
         l = 0;
      }
      c++;
   }
   if(__eq(l , 1))
   {
      mas += m + "|";
      mo_g++;
      if(!__eq(mo_g , 8))
      {
         generator?.();
      }
   }
};
genD = function genD()
{
   (_root ?? __sink).p = 0;
   var _loc3_ = mas;
   _loc3_ = _loc3_?.split?.("|");
   i = 0;
   while(i < _loc3_?.length - 1)
   {
      (_root ?? __sink).p = _root?.p + 1;
      this?.attachMovie?.("d" + _loc3_?.[i],"g" + i + "g" + _root?.p,_root?.p);
      (this?.["g" + i + "g" + _root?.p] ?? __sink)._x = 30 + 96 * i;
      (this?.["g" + i + "g" + _root?.p] ?? __sink).po = _root?.p * 2;
      (this?.["g" + i + "g" + _root?.p] ?? __sink)._y = 110;
      i++;
   }
};


stop?.();
(_root ?? __sink).sound_n = 0;
(al ?? __sink)._visible = false;
(t ?? __sink).t = 40;
dg = 0;
mas = "";
mo_g = 0;
nom = 1;
m_gas = "";
generator?.();
onEnterFrame = function()
{
   if(!(_root?.alpha > 10))
   {
      sol?.gotoAndStop?.(2);
   }
   else
   {
      sol?.gotoAndStop?.(1);
   }
};
genD?.();
`],"1350:1":[`stop?.();
(_global ?? __sink).tsk = this;
`],"1350:2":[`stop?.();
`],"783:31":[`stop?.();
`],"2521:1":[`stop?.();
`],"1357:9":[`stop?.();
(this ?? __sink).onRelease = function()
{
   (_global ?? __sink).newTask = false;
   (_root?.b_mig ?? __sink)._visible = false;
   _root?.b_mig?.gotoAndStop?.(1);
   if(__eq(_global?.consEnabled , true))
   {
      if(__eq(_root?.ii?._currentframe , 1))
      {
         _root?.ii?.gotoAndPlay?.(2);
         _root?.ii?.swapDepths?.(_root?.getNextHighestDepth?.());
      }
   }
};
`],"1357:1":[`stop?.();
if(__eq(_global?.newTask , true))
{
   _global?.tsk?.gotoAndStop?.(2);
}
(this ?? __sink).onRollOver = function()
{
   trace?.("over");
   (_root?.b_mig ?? __sink)._visible = false;
   _root?.b_mig?.gotoAndStop?.(1);
   if(__eq(_global?.consEnabled , true) && !__eq(_global?.newTask , true))
   {
      this?.gotoAndPlay?.(2);
   }
   __eq(_global?.newTask , false);
};
(this ?? __sink).onRollOut = function()
{
   (_root?.b_mig ?? __sink)._visible = false;
   _root?.b_mig?.gotoAndStop?.(1);
   if(__eq(_global?.consEnabled , true))
   {
      this?.gotoAndPlay?.(16);
   }
};
(this ?? __sink).onRelease = function()
{
   _root?.so?.swapDepths?.(_root?.getNextHighestDepth?.());
   (_root?.b_mig ?? __sink)._visible = false;
   _root?.b_mig?.gotoAndStop?.(1);
   (_global ?? __sink).newTask = false;
   if(__eq(_global?.consEnabled , true))
   {
      if(__eq(_root?.ii?._currentframe , 1))
      {
         _root?.ii?.gotoAndPlay?.(2);
         _root?.ii?.swapDepths?.(_root?.getNextHighestDepth?.());
      }
   }
};
`],"1357:3":[`(_global ?? __sink).newTask = false;
`],"2324:1":[`stop?.();
`],"2581:34":[`stop?.();
`],"1136:1":[`stop?.();
(_global ?? __sink).man_sw1 = this;
`],"2323:18":[`stop?.();
(_global ?? __sink).consEnabled = true;
(_global ?? __sink).gteln = this;
(gameDriver ?? __sink).nowLevel = 6;
(gameDriver ?? __sink).etap = "six1";
(_global ?? __sink).newTask = true;
_root?.blok?.gotoAndStop?.(1);
_root?.blok?.ko?.gotoAndPlay?.(1);
(_global ?? __sink).lastPhone = this;
`],"2323:9":[`NextPhrase = function NextPhrase()
{
   switch(phrase)
   {
      case 0:
         ShowText?.(bablpers,"Здорово, чувак! Как сам?");
         break;
      case 1:
         ShowText?.(babladmin,"Да норм. Ты как? Чё-то случилось?");
         break;
      case 2:
         ShowText?.(bablpers,"Да, слушай, не могу чё-то файл на сервак залить. 192.168.0.21. Не знаешь, чё такое?");
         break;
      case 3:
         ShowText?.(babladmin,"Блин, у тебя права, наверное, не выставлены.");
         break;
      case 4:
         ShowText?.(bablpers,"Далан? Нормально ж всё было?");
         break;
      case 5:
         ShowText?.(babladmin,"Да вчера тут апокалипсис с серваками случился. Пришлось все перенастраивать. Видимо, забыл выставить.");
         break;
      case 6:
         ShowText?.(babladmin,"Прикинь, я блейды HP-шные купил, играюсь весь день, оторваться не могу.");
         break;
      case 7:
         ShowText?.(babladmin,"Настолько удобно всё! На картиночки мышкой нажимаешь – он тебе всё рассказывает, сколько памяти, сколько дисков, какая температура внутри. Чума.");
         break;
      case 8:
         ShowText?.(babladmin,"А, извини.. Ща гляну. Повиси на трубке.");
         break;
      default:
         pers?._parent?.gotoAndPlay?.(pers?._parent?._currentframe + 1);
   }
   phrase++;
};
ShowBabl = function ShowBabl(obj)
{
   obj?.pov?.gotoAndPlay?.(2);
};
InitDialog = function InitDialog()
{
   this?.swapDepths?.(_root?.getNextHighestDepth?.());
   (big ?? __sink).useHandCursor = true;
   (big ?? __sink).onRelease = function()
   {
      if(current_object?.txt?.text?.length < current_text?.length)
      {
         clearInterval?.(intervalId);
         (current_object?.txt ?? __sink).text = current_text;
      }
      else
      {
         NextPhrase?.();
      }
   };
   (big ?? __sink).onKeyDown = function()
   {
      if(Key?.isDown?.(32))
      {
         big?.onRelease?.();
      }
   };
   Key?.addListener?.(big);
   (pers?.pers ?? __sink).looper = 0;
   pers?.pers?.play?.();
   setTimeout?.(NextPhrase,500);
};



intervalId = null;
phrase = 0;

current_text = "";
k = 0;
InitDialog?.();
setTimeout?.(ShowBabl,300,babladmin);
setTimeout?.(ShowBabl,300,bablpers);
stop?.();
LetterByLetter = function()
{
   if(current_object?.txt?.text?.length < current_text?.length)
   {
      (current_object?.txt ?? __sink).text += current_text?.charAt?.(k);
      k++;
   }
   if(__eq(current_object?.txt?.text?.length , current_text?.length))
   {
      clearInterval?.(intervalId);
   }
};
ShowText = function(obj, txtstr)
{
   if(!__eq(intervalId , null))
   {
      clearInterval?.(intervalId);
   }
   current_object = obj;
   current_text = txtstr;
   (current_object?.txt ?? __sink).text = "";
   k = 0;
   intervalId = setInterval?.(this,"LetterByLetter",1);
};
`],"2323:10":[`pers?.pers?.gotoAndStop?.(7);
(pers ?? __sink).onRelease = undefined;
`],"2323:1":[`stop?.();
pers?.pers?.gotoAndStop?.(1);
`],"2323:2":[`pers?.pers?.gotoAndStop?.(1);
(_global ?? __sink).consEnabled = false;
`],"0:45":[`stop?.();
(_root?.txt ?? __sink).text = "curframe=" + _root?._currentframe;
(_global?.lastPhone ?? __sink)._y = -5000;
`],"2120:82":[`gotoAndPlay?.(65);
`],"0:42":[`stop?.();
(_global?.lastPhone ?? __sink)._y = -5000;
`],"2518:1":[`stop?.();
`],"2349:10":[`stop?.();
(_global ?? __sink).consEnabled = true;
(this ?? __sink)._visible = false;
(_global ?? __sink).lastPhone = this;
_root?.MainConsole?.timeoutClose?.();
(gameDriver ?? __sink).etap = "six3";
_root?.blok?.gotoAndStop?.(1);
_root?.blok?.ko?.gotoAndPlay?.(1);
_root?.gotoAndStop?.(41);
`],"2349:1":[`NextPhrase = function NextPhrase()
{
   switch(phrase)
   {
      case 0:
         ShowText?.(babladmin,"Ну точняк, так и есть. Всё, щас норм, установил, лей.");
         break;
      case 1:
         ShowText?.(bablpers,"Оо, круто, спасибо, чувак! Кстати, давай мож попозже в контру по сетке рубанем? Я чё-то сто лет не гамил.");
         break;
      case 2:
         ShowText?.(babladmin,"Блиин, офигенная тема. Но тока у меня сервака свободного нет. Блин. Лан, ща попробую боссу звякнуть. Жди, перезвоню.");
         break;
      default:
         pers?._parent?.gotoAndPlay?.(pers?._parent?._currentframe + 1);
   }
   phrase++;
};
ShowBabl = function ShowBabl(obj)
{
   obj?.pov?.gotoAndPlay?.(2);
};
InitDialog = function InitDialog()
{
   this?.swapDepths?.(_root?.getNextHighestDepth?.());
   (big ?? __sink).useHandCursor = true;
   (big ?? __sink).onRelease = function()
   {
      if(current_object?.txt?.text?.length < current_text?.length)
      {
         clearInterval?.(intervalId);
         (current_object?.txt ?? __sink).text = current_text;
      }
      else
      {
         NextPhrase?.();
      }
   };
   (big ?? __sink).onKeyDown = function()
   {
      if(Key?.isDown?.(32))
      {
         big?.onRelease?.();
      }
   };
   Key?.addListener?.(big);
   (pers?.pers ?? __sink).looper = 0;
   pers?.pers?.play?.();
   setTimeout?.(NextPhrase,500);
};



intervalId = null;
phrase = 0;

current_text = "";
k = 0;
InitDialog?.();
setTimeout?.(ShowBabl,300,babladmin);
setTimeout?.(ShowBabl,300,bablpers);
stop?.();
LetterByLetter = function()
{
   if(current_object?.txt?.text?.length < current_text?.length)
   {
      (current_object?.txt ?? __sink).text += current_text?.charAt?.(k);
      k++;
   }
   if(__eq(current_object?.txt?.text?.length , current_text?.length))
   {
      clearInterval?.(intervalId);
   }
};
ShowText = function(obj, txtstr)
{
   if(!__eq(intervalId , null))
   {
      clearInterval?.(intervalId);
   }
   current_object = obj;
   current_text = txtstr;
   (current_object?.txt ?? __sink).text = "";
   k = 0;
   intervalId = setInterval?.(this,"LetterByLetter",1);
};
`],"2349:2":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
pers?.pers?.gotoAndStop?.(1);
`],"453:1":[`mx?.skins?.ColoredSkinElement?.setColorStyle?.(this,"themeColor");
`],"0:26":[`(_root ?? __sink).p = 0;
mys7 = new Sound();
mys7?.attachSound?.("mm");
_root?.createEmptyMovieClip?.("temp",234);
(_global ?? __sink).main_theme = new Sound(_root?.temp);
_global?.main_theme?.attachSound?.("mm");
_global?.main_theme?.setVolume?.(80);
_global?.main_theme?.start?.(0,1000000);
(so ?? __sink)._visible = true;
`],"2186:175":[`gotoAndPlay?.(160);
`],"0:28":[`stop?.();
s = 0;
i = 0;
while(i < 9)
{
   s++;
   this?.attachMovie?.("d","g" + i + "g" + s,s);
   (this?.["g" + i + "g" + s] ?? __sink)._x = 30 + 96 * i;
   (this?.["g" + i + "g" + s] ?? __sink)._y = 110;
   i++;
}
`],"0:1":[`stop?.();
(_root ?? __sink)._focusrect = false;
(_root ?? __sink).tabEnabled = false;
(_root ?? __sink).tabChildren = false;
(_global ?? __sink).schem_num = 1;
`,`stop?.();
(_root ?? __sink)._focusrect = false;
(_root ?? __sink).tabEnabled = false;
(_global ?? __sink).schem_num = 1;
`,`(stick ?? __sink)._visible = false;
my_cm = new ContextMenu();
my_cm?.hideBuiltInItems?.();
(this ?? __sink).menu = my_cm;
`],"1152:20":[`stop?.();
Selection?.setFocus?.("t1");
(this ?? __sink).onEnterFrame = function()
{
   var i = 1;
   while(!(i > 8))
   {
      var tx = __eval?.("t" + i);
      var b = true;
      var ii = 1;
      while(!(ii > 8))
      {
         var tx2 = __eval?.("t" + ii);
         if(__eq(tx?.text , tx2?.text) && !__eq(tx , tx2))
         {
            b = false;
         }
         ii++;
      }
      var evl = __eval?.("comp" + i);
      if(__eq(b , true) && (__eq(tx?.text , "192.168.0.18") || __eq(tx?.text , "192.168.0.19") || __eq(tx?.text , "192.168.0.22") || __eq(tx?.text , "192.168.0.23") || __eq(tx?.text , "192.168.0.24") || __eq(tx?.text , "192.168.0.27") || __eq(tx?.text , "192.168.0.28") || __eq(tx?.text , "192.168.0.30")))
      {
         if(evl?._currentframe < 15)
         {
            evl?.play?.();
         }
         else if(evl?._currentframe > 15)
         {
            evl?.gotoAndPlay?.(2);
         }
         else
         {
            evl?.stop?.();
         }
      }
      else if(!__eq(evl?._currentframe , 1))
      {
         evl?.play?.();
      }
      i++;
   }
   if(__eq(comp1?._currentframe , 15) && __eq(comp2?._currentframe , 15) && __eq(comp3?._currentframe , 15) && __eq(comp4?._currentframe , 15) && __eq(comp5?._currentframe , 15) && __eq(comp6?._currentframe , 15) && __eq(comp7?._currentframe , 15) && __eq(comp8?._currentframe , 15))
   {
      trace?.(222);
      (t1 ?? __sink).type = "dynamic";
      (t2 ?? __sink).type = "dynamic";
      (t3 ?? __sink).type = "dynamic";
      (t4 ?? __sink).type = "dynamic";
      (t5 ?? __sink).type = "dynamic";
      (t6 ?? __sink).type = "dynamic";
      (t7 ?? __sink).type = "dynamic";
      (t8 ?? __sink).type = "dynamic";
      var zv = new Sound(this);
      zv?.attachSound?.("zvuk_new_zadan");
      zv?.start?.();
      delete this?.onEnterFrame;
      this?._parent?.nextFrame?.();
   }
};
`],"2347:57":[`gotoAndPlay?.(56);
`],"0:43":[`stop?.();
(_global?.lastPhone ?? __sink)._y = -5000;
`],"1750:10":[`stop?.();
`],"1750:1":[`stop?.();
`],"2121:1":[`stop?.();
`],"146:318":[`gotoAndPlay?.(301);
`],"1139:18":[`if(!__eq(_global?.zzz8 , undefined))
{
   this?._parent?.nextFrame?.();
   _global?.secretaty_comp?.play?.();
}
else
{
   _parent?.gotoAndStop?.(1);
}
`],"1139:10":[`stop?.();
(_root ?? __sink).m = 3;
(_global ?? __sink).swww1 = this;
`],"1139:1":[`stop?.();
`],"0:44":[`stop?.();
(_global?.lastPhone ?? __sink)._y = -5000;
`],"2322:1":[`stop?.();
`],"2325:1":[`stop?.();
`],"984:108":[`stop?.();
`],"0:31":[`stop?.();
`,`stop?.();
(_global?.lastPhone ?? __sink)._y = -5000;
`],"1174:7":[`io = "buhg";
`],"1174:11":[`io = "S";
`],"1174:9":[`io = "Printer";
`],"1174:8":[`io = "sekretary";
`],"1174:6":[`io = "buhg";
`],"1174:10":[`io = "Local";
`],"1174:1":[`io = "local";
`],"1174:4":[`io = "buhg";
`],"1174:3":[`io = "buhg";
`],"1174:2":[`io = "buhg";
`],"1174:5":[`io = "buhg";
`],"2508:118":[`stop?.();
pers?.stop?.();
(pers ?? __sink)._visible = false;
pers?.unloadMovie?.();
(this ?? __sink).onEnterFrame = function()
{
   var i = 1;
   while(!(i > 8))
   {
      var tx = __eval?.("t" + i);
      var b = true;
      var ii = 1;
      while(!(ii > 8))
      {
         var tx2 = __eval?.("t" + ii);
         if(__eq(tx?.text , tx2?.text) && !__eq(tx , tx2))
         {
            b = false;
         }
         ii++;
      }
      var evl = __eval?.("comp" + i);
      if(__eq(b , true) && (__eq(tx?.text , "192.168.0.18") || __eq(tx?.text , "192.168.0.19") || __eq(tx?.text , "192.168.0.22") || __eq(tx?.text , "192.168.0.23") || __eq(tx?.text , "192.168.0.24") || __eq(tx?.text , "192.168.0.27") || __eq(tx?.text , "192.168.0.28") || __eq(tx?.text , "192.168.0.30")))
      {
         if(evl?._currentframe < 15)
         {
            evl?.play?.();
         }
         else if(evl?._currentframe > 15)
         {
            evl?.gotoAndPlay?.(2);
         }
         else
         {
            evl?.stop?.();
         }
      }
      else if(!__eq(evl?._currentframe , 1))
      {
         evl?.play?.();
      }
      i++;
   }
   if(__eq(comp1?._currentframe , 15) && __eq(comp2?._currentframe , 15) && __eq(comp3?._currentframe , 15) && __eq(comp4?._currentframe , 15) && __eq(comp5?._currentframe , 15) && __eq(comp6?._currentframe , 15) && __eq(comp7?._currentframe , 15) && __eq(comp8?._currentframe , 15))
   {
      _root?.gotoAndStop?.(54);
   }
};
`,`Selection?.setFocus?.("t1");
`],"0:36":[`stop?.();
(_global?.lastPhone ?? __sink)._y = -5000;
`],"759:1":[`stop?.();
`],"2359:1":[`stop?.();
`],"2359:2":[`_parent?.gotoAndPlay?.(2);
`],"2359:13":[`stop?.();
`],"750:133":[`stop?.();
`],"750:1":[`stop?.();
`],"2350:1":[`stop?.();
`],"407:224":[`stop?.();
`],"0:38":[`stop?.();
(_global?.lastPhone ?? __sink)._y = -5000;
`],"1740:1":[`stop?.();
`],"0:53":[`stop?.();
`],"1323:1":[`stop?.();
`],"1323:2":[`this?.swapDepths?.(_root?.getNextHighestDepth?.());
`],"1323:14":[`stop?.();
trace?.("cent");
_root?.schema10?.swapDepths?.(_root?.getNextHighestDepth?.());
(_root?.schema10 ?? __sink)._visible = true;
_root?.schema10?.gotoAndStop?.(1);
`],"0:54":[`stop?.();
`],"1924:63":[`gotoAndPlay?.(43);
`],"2100:311":[`gotoAndPlay?.(290);
`],"1312:11":[`stop?.();
`],"1312:1":[`stop?.();
`],"0:39":[`stop?.();
(_global?.lastPhone ?? __sink)._y = -5000;
`],"2351:18":[`stop?.();
(gameDriver ?? __sink).etap = "six4";
(_global ?? __sink).consEnabled = true;
(this ?? __sink)._visible = false;
(_root?.schema_perehod ?? __sink)._visible = true;
_root?.schema_perehod?.gotoAndPlay?.(2);
this?.unloadMovie?.();
`],"2351:9":[`NextPhrase = function NextPhrase()
{
   switch(phrase)
   {
      case 0:
         ShowText?.(bablpers,"Слушаю Вас?");
         break;
      case 1:
         ShowText?.(babladmin,"Здравствуйте, у нас проблема.");
         break;
      case 2:
         ShowText?.(bablpers,"Что за проблема, коллега?");
         break;
      case 3:
         ShowText?.(babladmin,"Мы новое программное обеспечение на той неделе в бухгалтерию установили, у них трафик вырос.");
         break;
      case 4:
         ShowText?.(babladmin,"Сейчас я вижу, что сервер не тянет. Нужен для бухгалтерии отдельный.");
         break;
      case 5:
         ShowText?.(bablpers,"То есть, Вы предлагаете купить еще один новый сервер, после того, как мы вчера купили два?");
         break;
      case 6:
         ShowText?.(babladmin,"Ага, отличные серваки, а самое главное, инфраструктуру-то мы уже купили, питание, охлаждение и все соединения уже на месте.");
         break;
      case 7:
         ShowText?.(babladmin,"Достаточно просто блейд в полку установить, и дело в шляпе..");
         break;
      case 8:
         ShowText?.(bablpers,"Коллега, Вы профессионал, Вам решать. Конечно, покупайте. Покупайте самый лучший.");
         break;
      case 9:
         ShowText?.(babladmin,"Тогда берем блейды, обойдется дешевле, и по производительности не уступят.");
         break;
      case 10:
         ShowText?.(babladmin,"Нарастим систему, и у меня хоть время освободится. Я смогу, наконец заняться телефонной станцией.");
         break;
      case 11:
         ShowText?.(bablpers,"Прекрасно, коллега! Я очень рад оптимизации всегда. До свидания.");
         break;
      default:
         pers?._parent?.gotoAndPlay?.(pers?._parent?._currentframe + 1);
   }
   phrase++;
};
ShowBabl = function ShowBabl(obj)
{
   obj?.pov?.gotoAndPlay?.(2);
};
InitDialog = function InitDialog()
{
   this?.swapDepths?.(_root?.getNextHighestDepth?.());
   (big ?? __sink).useHandCursor = true;
   (big ?? __sink).onRelease = function()
   {
      if(current_object?.txt?.text?.length < current_text?.length)
      {
         clearInterval?.(intervalId);
         (current_object?.txt ?? __sink).text = current_text;
      }
      else
      {
         NextPhrase?.();
      }
   };
   (big ?? __sink).onKeyDown = function()
   {
      if(Key?.isDown?.(32))
      {
         big?.onRelease?.();
      }
   };
   Key?.addListener?.(big);
   (pers?.pers ?? __sink).looper = 0;
   pers?.pers?.play?.();
   setTimeout?.(NextPhrase,500);
};



intervalId = null;
phrase = 0;

current_text = "";
k = 0;
InitDialog?.();
setTimeout?.(ShowBabl,300,babladmin);
setTimeout?.(ShowBabl,300,bablpers);
stop?.();
LetterByLetter = function()
{
   if(current_object?.txt?.text?.length < current_text?.length)
   {
      (current_object?.txt ?? __sink).text += current_text?.charAt?.(k);
      k++;
   }
   if(__eq(current_object?.txt?.text?.length , current_text?.length))
   {
      clearInterval?.(intervalId);
   }
};
ShowText = function(obj, txtstr)
{
   if(!__eq(intervalId , null))
   {
      clearInterval?.(intervalId);
   }
   current_object = obj;
   current_text = txtstr;
   (current_object?.txt ?? __sink).text = "";
   k = 0;
   intervalId = setInterval?.(this,"LetterByLetter",1);
};
`],"2351:10":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
pers?.pers?.gotoAndStop?.(1);
`],"2351:1":[`stop?.();
`],"2351:2":[`pers?.pers?.gotoAndStop?.(1);
(_global ?? __sink).consEnabled = false;
`],"751:16":[`_parent?.smoke2?.play?.();
`],"751:1":[`stop?.();
`],"751:36":[`_parent?.serv2?.play?.();
`],"751:131":[`stop?.();
`],"0:37":[`stop?.();
(_global?.lastPhone ?? __sink)._y = -5000;
`],"0:30":[`_root?.schema10?.gotoAndStop?.(15);
`,`stop?.();
(_global ?? __sink).schem_num = 1;
_root?.createEmptyMovieClip?.("sod",_root?.getNextHighestDepth?.());
(_root?.sod ?? __sink).onEnterFrame = function()
{
   _root?.so?.swapDepths?.(_root?.getNextHighestDepth?.());
};
`,`(b_mig ?? __sink)._visible = false;
b_mig?.stop?.();
`,`MainConsole = new Console(cons);
(_global ?? __sink).consEnabled = true;
`],"1175:1":[`InitCable = function InitCable()
{
   pts_x = new Array(nseg + 1);
   pts_y = new Array(nseg + 1);
   pts_vx = new Array(nseg + 1);
   pts_vy = new Array(nseg + 1);
   i = 0;
   while(i < nseg)
   {
      attachMovie?.("lineseg","s" + i,100 + i);
      i++;
   }
   i = 0;
   while(i < nseg + 1)
   {
      (pts_x ?? __sink)[i] = jack?._x + unplugged_ofs_x;
      (pts_y ?? __sink)[i] = jack?._y + unplugged_ofs_y + i * seglen;
      (pts_vx ?? __sink)[i] = 0;
      (pts_vy ?? __sink)[i] = 0;
      i++;
   }
   deflen = this?.s0?._width;
   doUpdate = false;
   sndPlugIn = new Sound();
   sndPlugIn?.attachSound?.("plugin");
   sndPlugOut = new Sound();
   sndPlugOut?.attachSound?.("plugout");
   jack?.gotoAndStop?.(1);
   (jack ?? __sink).onPress = TakeCable;
   (jack ?? __sink).onRelease = DropCable;
   (jack ?? __sink).onReleaseOutside = DropCable;
   pluggedInto = -1;
   curve = Math?.random?.() * maxCurve;
   label?.swapDepths?.(1000);
};
TakeCable = function TakeCable()
{
   if(__eq(label?.io , "local"))
   {
      return undefined;
   }
   var _loc6_;
   if(__eq(this?._currentframe , 2))
   {
      (_parent?.["socket" + pluggedInto] ?? __sink).occupied = false;
      sndPlugOut?.start?.();
      _parent?.["socket" + pluggedInto]?.s?.gotoAndStop?.(1);
      (_root ?? __sink).m -= 1;
      _loc6_ = new Sound(this);
      _loc6_?.attachSound?.("plugout");
      _loc6_?.start?.();
      if(__eq(label?.io , "buhg"))
      {
         (_root ?? __sink).bb -= 1;
         trace?.("b-=" + _root?.bb);
      }
   }
   if(__eq(label?.io , "sekretar"))
   {
      _global?.sekrsw2?.gotoAndStop?.(2);
      (_root ?? __sink).s = 0;
   }
   else if(__eq(label?.io , "menedger"))
   {
   }
   if(__eq(label?.io , "buhg"))
   {
      trace?.("b-=" + _root?.bb);
      _global?.bugaga?.gotoAndStop?.(2);
   }
   this?.gotoAndStop?.(1);
   this?._parent?.swapDepths?.(1000);
   this?._parent?.swapDepths?.(1000);
   var _loc5_ = {x:0,y:0};
   (_loc5_ ?? __sink).x = _parent?._parent?.bg?._x + 20;
   (_loc5_ ?? __sink).y = _parent?._parent?.bg?._y + 40;
   _parent?._parent?.localToGlobal?.(_loc5_);
   this?._parent?.globalToLocal?.(_loc5_);
   var _loc8_ = _parent?._parent?.bg?._width - 50;
   var _loc7_ = _parent?._parent?.bg?._height - 50;
   this?.startDrag?.(true,_loc5_?.x,_loc5_?.y,_loc5_?.x + _loc8_,_loc5_?.y + _loc7_);
   doUpdate = true;
   UpdateSegments?.();
   (_parent ?? __sink).onEnterFrame = UpdateSegments;
};
DropCable = function DropCable()
{
   trace?.("drop");
   var _loc12_ = 0;
   var _loc11_ = 1000000;
   var _loc14_;
   var _loc13_;
   var _loc9_;
   var _loc7_;
   var _loc6_;
   var _loc8_;
   var _loc5_ = {x:0,y:0};
   var _loc10_ = {x:0,y:0};
   (_loc10_ ?? __sink).x = this?._parent?._x + this?._x;
   (_loc10_ ?? __sink).y = this?._parent?._y + this?._y + jack_hotspot_ofs_y;
   i = 0;
   while(true)
   {
      _loc8_ = _parent?.["socket" + i];
      if(__eq(_loc8_ , undefined))
      {
         break;
      }
      (_loc5_ ?? __sink).x = _loc8_?._x;
      (_loc5_ ?? __sink).y = _loc8_?._y;
      _loc7_ = _loc10_?.x - _loc5_?.x;
      _loc6_ = _loc10_?.y - _loc5_?.y;
      _loc9_ = _loc7_ * _loc7_ + _loc6_ * _loc6_;
      if(_loc9_ < _loc11_)
      {
         _loc11_ = _loc9_;
         _loc14_ = _loc7_;
         _loc13_ = _loc6_;
         _loc12_ = i;
      }
      i++;
   }
   var _loc15_;
   if(Math?.abs?.(_loc13_) < jack_hit_dy && Math?.abs?.(_loc14_) < jack_hit_dx && !__eq(_parent?.["socket" + _loc12_]?.occupied , true))
   {
      (_root ?? __sink).m += 1;
      _loc15_ = new Sound(this);
      _loc15_?.attachSound?.("plugin");
      _loc15_?.start?.();
      this?._parent?.swapDepths?.(500 - _loc12_);
      this?.gotoAndStop?.(2);
      sndPlugIn?.start?.();
      (this ?? __sink)._x -= _loc14_;
      (this ?? __sink)._y -= _loc13_;
      trace?.("in");
      if(__eq(label?.io , "buhg"))
      {
         (_root ?? __sink).bb += 1;
         trace?.("b+=" + _root?.bb);
      }
      if(__eq(_root?.bb , 7))
      {
         trace?.("down_buhg");
         _global?.bugaga?.gotoAndStop?.(1);
      }
      pluggedInto = _loc12_;
      _parent?.["socket" + pluggedInto]?.s?.gotoAndStop?.(2);
      (_parent?.["socket" + pluggedInto] ?? __sink).occupied = true;
      if(__eq(label?.io , "sekretar"))
      {
         (_root ?? __sink).s = 1;
         _root?.sekretar?.gotoAndStop?.(1);
      }
      else if(__eq(label?.io , "menedger"))
      {
         _root?.menedger?.gotoAndStop?.(1);
      }
      if(__eq(label?.io , "sekretary"))
      {
         _global?.sekrsw2?.gotoAndStop?.(1);
      }
   }
   this?.stopDrag?.();
   doUpdate = false;
   if(__eq(_root?.m , 8))
   {
      (_global ?? __sink).swww3 = true;
      _global?.sssw?.play?.();
   }
};
UpdateSegments = function UpdateSegments()
{
   (pts_x ?? __sink)[0] = jack?._x;
   (pts_y ?? __sink)[0] = jack?._y;
   if(__eq(jack?._currentframe , 1))
   {
      (pts_x ?? __sink)[0] += unplugged_ofs_x;
      (pts_y ?? __sink)[0] += unplugged_ofs_y;
   }
   else
   {
      (pts_x ?? __sink)[0] += pluggedin_ofs_x;
      (pts_y ?? __sink)[0] += pluggedin_ofs_y;
   }
   var _loc3_ = 0;
   var _loc2_ = 0;
   i = 1;
   while(i < nseg + 1)
   {
      (pts_vx ?? __sink)[i] = k_inertia * pts_vx?.[i] + k_elastic * (pts_x?.[i - 1] + curve * i * i - pts_x?.[i]);
      (pts_vy ?? __sink)[i] = k_inertia * pts_vy?.[i] + k_elastic * (pts_y?.[i - 1] + seglen - pts_y?.[i]);
      (pts_x ?? __sink)[i] += pts_vx?.[i];
      (pts_y ?? __sink)[i] += pts_vy?.[i];
      _loc2_ = Math?.sqrt?.(pts_vx?.[i] * pts_vx?.[i] + pts_vy?.[i] * pts_vy?.[i]);
      if(_loc2_ > _loc3_)
      {
         _loc3_ = _loc2_;
      }
      i++;
   }
   PositionSegments?.();
   if(_loc3_ < 1 && __eq(doUpdate , false))
   {
      delete this?.onEnterFrame;
   }
};
PositionSegments = function PositionSegments()
{
   i = 0;
   var _loc3_;
   var _loc2_;
   var _loc5_;
   var _loc4_;
   while(i < nseg)
   {
      (this?.["s" + i] ?? __sink)._x = pts_x?.[i];
      (this?.["s" + i] ?? __sink)._y = pts_y?.[i];
      _loc3_ = pts_x?.[i + 1] - pts_x?.[i];
      _loc2_ = pts_y?.[i + 1] - pts_y?.[i];
      _loc5_ = Math?.sqrt?.(_loc3_ * _loc3_ + _loc2_ * _loc2_);
      _loc4_ = Math?.atan2?.(_loc2_,_loc3_);
      if(__eq(i , 2))
      {
         (label ?? __sink)._x = pts_x?.[i];
         (label ?? __sink)._y = pts_y?.[i];
         (label ?? __sink)._rotation = 180 * _loc4_ / 3.141592653589793;
      }
      (this?.["s" + i] ?? __sink)._xscale = 100 * _loc5_ / deflen;
      (this?.["s" + i] ?? __sink)._rotation = 180 * _loc4_ / 3.141592653589793;
      i++;
   }
};
dc = function dc()
{
   trace?.("dc");
   var _loc11_ = 0;
   var _loc10_ = 1000000;
   var _loc13_;
   var _loc12_;
   var _loc8_;
   var _loc6_;
   var _loc5_;
   var _loc7_;
   var _loc4_ = {x:0,y:0};
   var _loc9_ = {x:0,y:0};
   (_loc9_ ?? __sink).x = jack?._parent?._x + jack?._x;
   (_loc9_ ?? __sink).y = jack?._parent?._y + jack?._y + jack_hotspot_ofs_y;
   i = 0;
   while(true)
   {
      _loc7_ = _parent?.["socket" + i];
      if(__eq(_loc7_ , undefined))
      {
         break;
      }
      (_loc4_ ?? __sink).x = _loc7_?._x;
      (_loc4_ ?? __sink).y = _loc7_?._y;
      _loc6_ = _loc9_?.x - _loc4_?.x;
      _loc5_ = _loc9_?.y - _loc4_?.y;
      _loc8_ = _loc6_ * _loc6_ + _loc5_ * _loc5_;
      if(_loc8_ < _loc10_)
      {
         _loc10_ = _loc8_;
         _loc13_ = _loc6_;
         _loc12_ = _loc5_;
         _loc11_ = i;
      }
      i++;
   }
   if(Math?.abs?.(_loc12_) < jack_hit_dy && Math?.abs?.(_loc13_) < jack_hit_dx && !__eq(_parent?.["socket" + _loc11_]?.occupied , true))
   {
      trace?.("dc_in");
      jack?._parent?.swapDepths?.(500 - _loc11_);
      jack?.gotoAndStop?.(2);
      sndPlugIn?.start?.();
      (jack ?? __sink)._x -= _loc13_;
      (jack ?? __sink)._y -= _loc12_;
      pluggedInto = _loc11_;
      _parent?.["socket" + pluggedInto]?.s?.gotoAndStop?.(2);
      (_parent?.["socket" + pluggedInto] ?? __sink).occupied = true;
      if(__eq(label?.io , "sekretar"))
      {
         (_root ?? __sink).s = 1;
         _root?.sekretar?.gotoAndStop?.(1);
      }
      else if(__eq(label?.io , "menedger"))
      {
         _root?.menedger?.gotoAndStop?.(1);
      }
      if(__eq(label?.io , "buhg"))
      {
         _global?.buhsw2?.gotoAndStop?.(1);
      }
      if(__eq(label?.io , "sekretary"))
      {
         trace?.("secr");
         _global?.sekrsw2?.gotoAndStop?.(1);
      }
      if(!allIn)
      {
      }
   }
   UpdateSegments?.();
};






nseg = 20;
seglen = 20;
k_elastic = 0.6;
k_inertia = 0.2;
maxCurve = 0.04;
unplugged_ofs_x = 0;
unplugged_ofs_y = 28;
pluggedin_ofs_x = -10;
pluggedin_ofs_y = 7;
jack_hotspot_ofs_y = -10;
jack_hit_dx = 20;
jack_hit_dy = 40;
InitCable?.();
PositionSegments?.();
stop?.();
onEnterFrame = function()
{
   if(__eq(label?.io , "sekretar"))
   {
      _global?.sekrsw2?.gotoAndStop?.(1);
      dc?.();
      delete onEnterFrame;
   }
   else if(__eq(label?.io , "menedger"))
   {
      dc?.();
      delete onEnterFrame;
   }
   else if(__eq(label?.io , "buhg"))
   {
      _global?.buhsw2?.gotoAndStop?.(1);
      dc?.();
      delete onEnterFrame;
   }
   else
   {
      dc?.();
      delete onEnterFrame;
   }
};
`],"1925:1":[`stop?.();
`],"2101:1":[`stop?.();
`],"210:175":[`gotoAndPlay?.(160);
`],"0:55":[`gotoAndStop?.(48);
`],"1322:7":[`stop?.();
(cl ?? __sink).onRelease = function()
{
   (this?._parent ?? __sink)._visible = false;
   _root?.schema_perehod?.gotoAndPlay?.(18);
};
`],"1322:11":[`stop?.();
secr?.gotoAndPlay?.("disconnect");
(cl ?? __sink).onRelease = function()
{
   (this?._parent ?? __sink)._visible = false;
   _root?.schema_perehod?.gotoAndPlay?.(18);
};
`],"1322:9":[`stop?.();
`],"1322:8":[`stop?.();
(cl ?? __sink).onRelease = function()
{
   (this?._parent ?? __sink)._visible = false;
   (_root?.schema_perehod ?? __sink)._visible = false;
   _root?.day3end?.();
};
`],"1322:6":[`stop?.();
(cl ?? __sink).onRelease = function()
{
   (this?._parent ?? __sink)._visible = false;
   _root?.day2Start?.();
   _root?.schema_perehod?.gotoAndPlay?.(18);
};
`],"1322:10":[`stop?.();
`],"1322:1":[`stop?.();
if(__eq(_global?.finsch , true))
{
   gotoAndStop?.(14);
}
if(__eq(gameDriver?.etap , "zero"))
{
   gotoAndStop?.(2);
}
else if(__eq(gameDriver?.etap , "one1"))
{
   gotoAndStop?.(2);
}
else if(__eq(gameDriver?.etap , "one2"))
{
   gotoAndStop?.(2);
}
else if(__eq(gameDriver?.etap , "one3"))
{
   gotoAndStop?.(2);
}
else if(__eq(gameDriver?.etap , "two1"))
{
   gotoAndStop?.(3);
}
else if(__eq(gameDriver?.etap , "two2"))
{
   gotoAndStop?.(4);
}
else if(__eq(gameDriver?.etap , "three1"))
{
   gotoAndStop?.(4);
}
else if(__eq(gameDriver?.etap , "three2") && __eq(_root?.shet , 1))
{
   (_root ?? __sink).shet = 10;
   gotoAndStop?.(6);
}
else if(__eq(gameDriver?.etap , "three2") && __eq(_global?.avir , true))
{
   (_global ?? __sink).avir = false;
   gotoAndStop?.(5);
}
else if(__eq(gameDriver?.etap , "three2"))
{
   gotoAndStop?.(7);
}
else if(__eq(gameDriver?.etap , "four1"))
{
   gotoAndStop?.(7);
}
else if(__eq(gameDriver?.etap , "four2"))
{
   gotoAndStop?.(7);
}
else if(__eq(gameDriver?.etap , "four3"))
{
   gotoAndStop?.(7);
}
else if(__eq(gameDriver?.etap , "five1"))
{
   gotoAndStop?.(7);
}
else if(__eq(gameDriver?.etap , "five2"))
{
   gotoAndStop?.(7);
}
else if(__eq(gameDriver?.etap , "five3"))
{
   gotoAndStop?.(7);
}
else if(__eq(gameDriver?.etap , "six1"))
{
   gotoAndStop?.(7);
}
else if(__eq(gameDriver?.etap , "six2"))
{
   gotoAndStop?.(7);
}
else if(__eq(gameDriver?.etap , "six3"))
{
   gotoAndStop?.(7);
}
else if(__eq(gameDriver?.etap , "six4") && !__eq(_global?.sixcontrol , true))
{
   (_global ?? __sink).sixcontrol = true;
   gotoAndStop?.(8);
}
else if(__eq(gameDriver?.etap , "six4"))
{
   gotoAndStop?.(9);
}
else if(__eq(gameDriver?.etap , "six5"))
{
   gotoAndStop?.(9);
}
else if(__eq(gameDriver?.etap , "seven1"))
{
   gotoAndStop?.(10);
}
else if(__eq(gameDriver?.etap , "final"))
{
   gotoAndStop?.(14);
}
else
{
   gotoAndStop?.(15);
}
`],"1322:4":[`stop?.();
`],"1322:12":[`stop?.();
turkmeny?.gotoAndPlay?.("off");
`],"1322:3":[`stop?.();
prin?.gotoAndPlay?.(1);
(cl ?? __sink).onRelease = function()
{
   (this?._parent ?? __sink)._visible = false;
   this?._parent?.prin?.gotoAndStop?.(1);
   _root?.schema_perehod?.gotoAndPlay?.(45);
};
`],"1322:15":[`stop?.();
`],"1322:2":[`(this ?? __sink)._visible = true;
`,`stop?.();
`],"1322:14":[`stop?.();
`],"1322:5":[`stop?.();
(cl ?? __sink).onRelease = function()
{
   (this?._parent ?? __sink)._visible = false;
   _root?.day2?.();
   _root?.schema_perehod?.gotoAndPlay?.(18);
};
`],"1322:13":[`stop?.();
secr?.gotoAndPlay?.("reconnect");
(cl ?? __sink).onRelease = function()
{
   (this?._parent ?? __sink)._visible = false;
   _root?.schema_perehod?.gotoAndPlay?.(18);
};
`],"0:52":[`stop?.();
(_root ?? __sink).m = 3;
(_root?.perehods ?? __sink)._visible = true;
_root?.perehods?.gotoAndStop?.(4);
`],"702:812":[`stop?.();
`],"46:6":[`gotoAndPlay?.(5);
`],"46:1":[`stop?.();
s = 0;
onEnterFrame = function()
{
   s++;
   if(__eq(s , po))
   {
      play?.();
   }
};
`],"46:5":[`stop?.();
my_sounds5 = new Sound();
my_sounds5?.attachSound?.("5");
my_sounds5?.setVolume?.(30);
my_sounds5?.start?.();
`],"683:1":[`stop?.();
`],"683:4":[`stop?.();
`],"683:3":[`stop?.();
`],"683:2":[`stop?.();
`],"683:5":[`stop?.();
`],"478:1":[`stop?.();
`],"822:127":[`stop?.();
`],"42:6":[`gotoAndPlay?.(5);
`],"42:1":[`stop?.();
s = 0;
onEnterFrame = function()
{
   s++;
   if(__eq(s , po))
   {
      play?.();
   }
};
`],"42:5":[`stop?.();
my_sounds4 = new Sound();
my_sounds4?.attachSound?.("4");
my_sounds4?.setVolume?.(30);
my_sounds4?.start?.();
`],"484:1":[`stop?.();
`],"1408:49":[`gotoAndPlay?.(5);
`],"1235:59":[`stop?.();
`],"1669:11":[`stop?.();
`],"2671:1":[`(reg_btn ?? __sink).onRelease = function()
{
   getURL?.("https://h41268.www4.hp.com/live/index.aspx?qid=5741", "_blank");
};
(bled_btn ?? __sink).onRelease = function()
{
   getURL?.("http://www.hp.ru/proliant/blades/bladesc3000/differences ", "_blank");
};
(priz_btn ?? __sink).onRelease = function()
{
   getURL?.("http://www.Intel.ru/itgalaxy", "_blank");
};
`],"876:61":[`stop?.();
`],"876:43":[`if(_parent?.angel)
{
   gotoAndPlay?.(1);
}
else
{
   play?.();
}
`],"2481:1":[`stop?.();
`],"2029:1":[`stop?.();
`],"885:269":[`angel = false;
`],"885:60":[`angel = true;
LSound?.getInstance?.()?.start?.("hell");
`],"885:379":[`stop?.();
`],"885:181":[`LSound?.getInstance?.()?.start?.("angel");
`],"2486:18":[`stop?.();
(this ?? __sink)._visible = false;
_root?.toDay3?.();
`],"2486:9":[`ReturnFunction = function ReturnFunction(obj)
{
   bablobj?.broadcastMessage?.("ready",conversation);
   clearTimeout?.(obj?.my_timedProcess);
};
ShowBabl = function ShowBabl(obj)
{
   obj?.pov?.gotoAndPlay?.(2);
};


this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpfast");
this?.mus?.start?.(0,1);
stop?.();
k = 0;
bablobj = new Object();
babl = new Object();


counter = 0;
(bablpers ?? __sink).counter = counter;
(babladmin ?? __sink).counter = counter;
conversation = 0;
LetterByLetter = function(obj, txtstr)
{
   var _loc1_;
   if(!__eq(obj?.txt?.text?.length , txtstr?.length))
   {
      _loc1_ = txtstr;
      _loc1_ = _loc1_?.split?.("");
      if(!__eq(_loc1_?.[k] , undefined))
      {
         (obj?.txt ?? __sink).text += _loc1_?.[k];
         s++;
      }
      k++;
      (obj ?? __sink).counter++;
   }
};
ShowText = function(obj, txtstr, interv)
{
   if(!__eq(intervalId , null))
   {
      clearInterval?.(intervalId);
   }
   (obj?.txt ?? __sink).text = "";
   (obj ?? __sink).counter = 0;
   intervalId = setInterval?.(this,"LetterByLetter",interv,obj,txtstr);
   (obj ?? __sink).useHandCursor = true;
   (big ?? __sink).onRelease = function()
   {
      var _loc1_;
      if(!__eq(obj?.txt?.text?.length , txtstr?.length))
      {
         if(__eq(pon , 1))
         {
            (obj ?? __sink).my_timedProcess = setTimeout?.(ReturnFunction,300,obj);
            pon = 0;
         }
         (obj?.txt ?? __sink).text = "";
         _loc1_ = txtstr;
         _loc1_ = _loc1_?.split?.("");
         i = 0;
         while(i < _loc1_?.length)
         {
            if(__eq(i , 40) || __eq(i , 80) || __eq(i , 120))
            {
               (obj?.txt ?? __sink).text += _loc1_?.[i];
            }
            else
            {
               (obj?.txt ?? __sink).text += _loc1_?.[i];
            }
            i++;
         }
         clearInterval?.(intervalId);
         (obj ?? __sink).counter = 0;
         pon = 1;
      }
      else
      {
         delete obj?.onKeyDown;
         delete obj?.onRelease;
         (obj ?? __sink).useHandCursor = false;
         clearTimeout?.(obj?.my_timedProcess);
         ReturnFunction?.(obj);
      }
   };
   (obj ?? __sink).onKeyDown = function()
   {
      if(Key?.isDown?.(32))
      {
         obj?.onRelease?.();
      }
   };
   Key?.addListener?.(obj);
};
(babl ?? __sink).ready = function(conv)
{
   var _loc2_;
   var _loc1_;
   switch(conv)
   {
      case 0:
         (pers?.pers ?? __sink).looper = 0;
         pers?.pers?.play?.();
         (pers ?? __sink).my_timedProcess = setTimeout?.(ReturnFunction,500,pers);
         _loc2_ = setTimeout?.(ShowBabl,300,babladmin);
         _loc1_ = setTimeout?.(ShowBabl,300,bablpers);
         conversation = 1;
         break;
      case 1:
         str = "чувааак!! У нас есть сервак!! +1 новый зеоновский хпшный блейд. Блин, круто – я прусь! сервер привезли, я его из коробки достал, установил в полку и все";
         ShowText?.(babladmin,str,1);
         conversation = 2;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 2:
         str = "он уже все настройки получил и в Интернет скоммутирован! Короче, могем рубиться!";
         ShowText?.(babladmin,str,1);
         conversation = 3;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 3:
         str = "круто!!! Блин, круто!! давай тада рубиться!";
         ShowText?.(bablpers,str,1);
         conversation = 4;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 4:
         str = "тока блин. я щас сообразил, на него же винду надо под контру. У меня дистрибутива нет.";
         ShowText?.(babladmin,str,1);
         s = 0;
         pon = 0;
         k = 0;
         conversation = 5;
         break;
      case 5:
         str = "ну у меня есть, но тока толку, ты ж за ним ко мне не поедешь.";
         ShowText?.(bablpers,str,1);
         conversation = 6;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 6:
         str = "есть? супер!! не надо ехать, можно операционку с удаленного образа заливать.";
         ShowText?.(babladmin,str,1);
         conversation = 7;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 7:
         str = "У меня же новый сервак - подключайся к процессору удаленного управления прямо из браузера и монтируй образ болванки прямо к серверу.";
         ShowText?.(babladmin,str,1);
         conversation = 8;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 8:
         str = "А я ща его перегружу и с тобой вместе за консолью наблюдать буду. Установим и загамаем!";
         ShowText?.(babladmin,str,1);
         conversation = 9;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 9:
         pers?._parent?.gotoAndPlay?.(pers?._parent?._currentframe + 1);
      default:
         return;
   }
};
AsBroadcaster?.initialize?.(bablobj);
bablobj?.addListener?.(babl);
bablobj?.broadcastMessage?.("ready",conversation);
this?.swapDepths?.(_root?.getNextHighestDepth?.());
`],"2486:10":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
pers?.pers?.gotoAndStop?.(1);
(phone ?? __sink).onRelease = function()
{
   phone?.gotoAndPlay?.(2);
   phone?._parent?.gotoAndPlay?.(phone?._parent?._currentframe + 1);
   delete phone?.onRelease;
   (phone ?? __sink).useHandCursor = false;
};
`],"2486:1":[`stop?.();
`],"2486:2":[`pers?.pers?.gotoAndStop?.(1);
`],"1667:11":[`stop?.();
`],"1409:1":[`stop?.();
`],"437:1":[`InitCable = function InitCable()
{
   pts_x = new Array(nseg + 1);
   pts_y = new Array(nseg + 1);
   pts_vx = new Array(nseg + 1);
   pts_vy = new Array(nseg + 1);
   i = 0;
   while(i < nseg)
   {
      attachMovie?.("lineseg","s" + i,100 + i);
      i++;
   }
   i = 0;
   while(i < nseg + 1)
   {
      (pts_x ?? __sink)[i] = jack?._x + unplugged_ofs_x;
      (pts_y ?? __sink)[i] = jack?._y + unplugged_ofs_y + i * seglen;
      (pts_vx ?? __sink)[i] = 0;
      (pts_vy ?? __sink)[i] = 0;
      i++;
   }
   deflen = this?.s0?._width;
   doUpdate = false;
   sndPlugIn = new Sound();
   sndPlugIn?.attachSound?.("plugin");
   sndPlugOut = new Sound();
   sndPlugOut?.attachSound?.("plugout");
   jack?.gotoAndStop?.(1);
   (jack ?? __sink).onPress = TakeCable;
   (jack ?? __sink).onRelease = DropCable;
   (jack ?? __sink).onReleaseOutside = DropCable;
   pluggedInto = -1;
   curve = Math?.random?.() * maxCurve;
   label?.swapDepths?.(1000);
};
TakeCable = function TakeCable()
{
   if(__eq(label?.io , "local"))
   {
      return undefined;
   }
   var _loc6_;
   if(__eq(this?._currentframe , 2))
   {
      (_parent?.["socket" + pluggedInto] ?? __sink).occupied = false;
      sndPlugOut?.start?.();
      _parent?.["socket" + pluggedInto]?.s?.gotoAndStop?.(1);
      (_root ?? __sink).m -= 1;
      _loc6_ = new Sound(this);
      _loc6_?.attachSound?.("plugout");
      _loc6_?.start?.();
      if(__eq(label?.io , "sekretar"))
      {
         _global?.sekrsw1?.gotoAndStop?.(2);
         (_root ?? __sink).s = 0;
      }
      else if(__eq(label?.io , "menedger"))
      {
         this?._parent?._parent?._parent?.pers?.gotoAndStop?.(2);
         _global?.man_sw1?.gotoAndStop?.(2);
      }
   }
   this?.gotoAndStop?.(1);
   this?._parent?.swapDepths?.(1000);
   var _loc5_ = {x:0,y:0};
   (_loc5_ ?? __sink).x = _parent?._parent?.bg?._x + 20;
   (_loc5_ ?? __sink).y = _parent?._parent?.bg?._y + 40;
   _parent?._parent?.localToGlobal?.(_loc5_);
   this?._parent?.globalToLocal?.(_loc5_);
   var _loc8_ = _parent?._parent?.bg?._width - 50;
   var _loc7_ = _parent?._parent?.bg?._height - 50;
   this?.startDrag?.(true,_loc5_?.x,_loc5_?.y,_loc5_?.x + _loc8_,_loc5_?.y + _loc7_);
   doUpdate = true;
   UpdateSegments?.();
   (_parent ?? __sink).onEnterFrame = UpdateSegments;
};
DropCable = function DropCable()
{
   var _loc12_ = 0;
   var _loc11_ = 1000000;
   var _loc14_;
   var _loc13_;
   var _loc9_;
   var _loc7_;
   var _loc6_;
   var _loc8_;
   var _loc5_ = {x:0,y:0};
   var _loc10_ = {x:0,y:0};
   (_loc10_ ?? __sink).x = this?._parent?._x + this?._x;
   (_loc10_ ?? __sink).y = this?._parent?._y + this?._y + jack_hotspot_ofs_y;
   i = 0;
   while(true)
   {
      _loc8_ = _parent?.["socket" + i];
      if(__eq(_loc8_ , undefined))
      {
         break;
      }
      (_loc5_ ?? __sink).x = _loc8_?._x;
      (_loc5_ ?? __sink).y = _loc8_?._y;
      _loc7_ = _loc10_?.x - _loc5_?.x;
      _loc6_ = _loc10_?.y - _loc5_?.y;
      _loc9_ = _loc7_ * _loc7_ + _loc6_ * _loc6_;
      if(_loc9_ < _loc11_)
      {
         _loc11_ = _loc9_;
         _loc14_ = _loc7_;
         _loc13_ = _loc6_;
         _loc12_ = i;
      }
      i++;
   }
   var _loc15_;
   if(Math?.abs?.(_loc13_) < jack_hit_dy && Math?.abs?.(_loc14_) < jack_hit_dx && !__eq(_parent?.["socket" + _loc12_]?.occupied , true))
   {
      (_root ?? __sink).m += 1;
      _loc15_ = new Sound(this);
      _loc15_?.attachSound?.("plugin");
      _loc15_?.start?.();
      this?._parent?.swapDepths?.(500 - _loc12_);
      this?.gotoAndStop?.(2);
      sndPlugIn?.start?.();
      (this ?? __sink)._x -= _loc14_;
      (this ?? __sink)._y -= _loc13_;
      pluggedInto = _loc12_;
      _parent?.["socket" + pluggedInto]?.s?.gotoAndStop?.(2);
      (_parent?.["socket" + pluggedInto] ?? __sink).occupied = true;
      if(__eq(label?.io , "sekretar"))
      {
         (_root ?? __sink).s = 1;
         _global?.sekrsw1?.gotoAndStop?.(1);
      }
      else if(__eq(label?.io , "menedger"))
      {
         this?._parent?._parent?._parent?.pers?.gotoAndStop?.(1);
         _global?.man_sw1?.gotoAndStop?.(1);
      }
   }
   this?.stopDrag?.();
   doUpdate = false;
   if(__eq(_root?.m , 10) && !__eq(_root?.s , 1))
   {
      (_global ?? __sink).zzz8 = true;
      _global?.swww1?.play?.();
      trace?.(111);
   }
};
UpdateSegments = function UpdateSegments()
{
   (pts_x ?? __sink)[0] = jack?._x;
   (pts_y ?? __sink)[0] = jack?._y;
   if(__eq(jack?._currentframe , 1))
   {
      (pts_x ?? __sink)[0] += unplugged_ofs_x;
      (pts_y ?? __sink)[0] += unplugged_ofs_y;
   }
   else
   {
      (pts_x ?? __sink)[0] += pluggedin_ofs_x;
      (pts_y ?? __sink)[0] += pluggedin_ofs_y;
   }
   var _loc3_ = 0;
   var _loc2_ = 0;
   i = 1;
   while(i < nseg + 1)
   {
      (pts_vx ?? __sink)[i] = k_inertia * pts_vx?.[i] + k_elastic * (pts_x?.[i - 1] + curve * i * i - pts_x?.[i]);
      (pts_vy ?? __sink)[i] = k_inertia * pts_vy?.[i] + k_elastic * (pts_y?.[i - 1] + seglen - pts_y?.[i]);
      (pts_x ?? __sink)[i] += pts_vx?.[i];
      (pts_y ?? __sink)[i] += pts_vy?.[i];
      _loc2_ = Math?.sqrt?.(pts_vx?.[i] * pts_vx?.[i] + pts_vy?.[i] * pts_vy?.[i]);
      if(_loc2_ > _loc3_)
      {
         _loc3_ = _loc2_;
      }
      i++;
   }
   PositionSegments?.();
   if(_loc3_ < 1 && __eq(doUpdate , false))
   {
      delete this?.onEnterFrame;
   }
};
PositionSegments = function PositionSegments()
{
   i = 0;
   var _loc3_;
   var _loc2_;
   var _loc5_;
   var _loc4_;
   while(i < nseg)
   {
      (this?.["s" + i] ?? __sink)._x = pts_x?.[i];
      (this?.["s" + i] ?? __sink)._y = pts_y?.[i];
      _loc3_ = pts_x?.[i + 1] - pts_x?.[i];
      _loc2_ = pts_y?.[i + 1] - pts_y?.[i];
      _loc5_ = Math?.sqrt?.(_loc3_ * _loc3_ + _loc2_ * _loc2_);
      _loc4_ = Math?.atan2?.(_loc2_,_loc3_);
      if(__eq(i , 2))
      {
         (label ?? __sink)._x = pts_x?.[i];
         (label ?? __sink)._y = pts_y?.[i];
         (label ?? __sink)._rotation = 180 * _loc4_ / 3.141592653589793;
      }
      (this?.["s" + i] ?? __sink)._xscale = 100 * _loc5_ / deflen;
      (this?.["s" + i] ?? __sink)._rotation = 180 * _loc4_ / 3.141592653589793;
      i++;
   }
};
dc = function dc()
{
   var _loc12_ = 0;
   var _loc11_ = 1000000;
   var _loc14_;
   var _loc13_;
   var _loc9_;
   var _loc7_;
   var _loc6_;
   var _loc8_;
   var _loc5_ = {x:0,y:0};
   var _loc10_ = {x:0,y:0};
   (_loc10_ ?? __sink).x = jack?._parent?._x + jack?._x;
   (_loc10_ ?? __sink).y = jack?._parent?._y + jack?._y + jack_hotspot_ofs_y;
   i = 0;
   while(true)
   {
      _loc8_ = _parent?.["socket" + i];
      if(__eq(_loc8_ , undefined))
      {
         break;
      }
      (_loc5_ ?? __sink).x = _loc8_?._x;
      (_loc5_ ?? __sink).y = _loc8_?._y;
      _loc7_ = _loc10_?.x - _loc5_?.x;
      _loc6_ = _loc10_?.y - _loc5_?.y;
      _loc9_ = _loc7_ * _loc7_ + _loc6_ * _loc6_;
      if(_loc9_ < _loc11_)
      {
         _loc11_ = _loc9_;
         _loc14_ = _loc7_;
         _loc13_ = _loc6_;
         _loc12_ = i;
      }
      i++;
   }
   if(Math?.abs?.(_loc13_) < jack_hit_dy && Math?.abs?.(_loc14_) < jack_hit_dx && !__eq(_parent?.["socket" + _loc12_]?.occupied , true))
   {
      jack?._parent?.swapDepths?.(500 - _loc12_);
      jack?.gotoAndStop?.(2);
      sndPlugIn?.start?.();
      (jack ?? __sink)._x -= _loc14_;
      (jack ?? __sink)._y -= _loc13_;
      pluggedInto = _loc12_;
      _parent?.["socket" + pluggedInto]?.s?.gotoAndStop?.(2);
      (_parent?.["socket" + pluggedInto] ?? __sink).occupied = true;
      if(__eq(label?.io , "sekretar"))
      {
         (_root ?? __sink).s = 1;
         _root?.sekretar?.gotoAndStop?.(1);
         _global?.sekrsw1?.gotoAndStop?.(1);
      }
      else if(__eq(label?.io , "menedger"))
      {
         this?._parent?._parent?._parent?.pers?.gotoAndStop?.(1);
         _global?.man_sw1?.gotoAndStop?.(1);
      }
   }
   UpdateSegments?.();
};






nseg = 20;
seglen = 20;
k_elastic = 0.6;
k_inertia = 0.2;
maxCurve = 0.04;
unplugged_ofs_x = 0;
unplugged_ofs_y = 28;
pluggedin_ofs_x = -10;
pluggedin_ofs_y = 7;
jack_hotspot_ofs_y = -10;
jack_hit_dx = 20;
jack_hit_dy = 40;
InitCable?.();
PositionSegments?.();
stop?.();
onEnterFrame = function()
{
   if(__eq(label?.io , "sekretar"))
   {
      _root?.sekretar?.gotoAndStop?.(1);
      _global?.sekrsw1?.gotoAndStop?.(1);
      dc?.();
      delete onEnterFrame;
   }
   else if(__eq(label?.io , "menedger"))
   {
      this?._parent?._parent?._parent?.pers?.gotoAndStop?.(1);
      _global?.man_sw1?.gotoAndStop?.(1);
      dc?.();
      delete onEnterFrame;
   }
   else
   {
      dc?.();
      delete onEnterFrame;
   }
};
`],"2612:85":[`sys?.play?.();
stop?.();
`],"682:167":[`stop?.();
_root?.day4Start?.();
`],"1407:4":[`stop?.();
`],"2615:1":[`stop?.();
`],"2427:11":[`stop?.();
`],"2028:120":[`gotoAndPlay?.(103);
`],"1661:10":[`stop?.();
`],"1661:1":[`stop?.();
`],"1668:1":[""],"2670:1":[`stop?.();
`],"1039:118":[`stop?.();
`],"1650:66":[`gotoAndPlay?.(55);
`],"1234:10":[`stop?.();
`],"1234:17":[`stop?.();
`],"613:3":[`stop?.();
`],"1686:20":[`(_parent ?? __sink).comn += "<br>64 bytes from " + ping + ": icmp_seq=2 ttl=64 time=0.028 ms";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1686:10":[`(_parent ?? __sink).comn += "64 bytes from " + ping + ": icmp_seq=1 ttl=64 time=0.049 ms";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1686:1":[`stop?.();
(_root ?? __sink).no = 0;
`],"1686:30":[`(_parent ?? __sink).comn += "<br>64 bytes from " + ping + ": icmp_seq=3 ttl=64 time=0.030 ms<br><br>--- 0.0.0.0  ping statistics ---<br>3 packets transmitted, 3 received, 0% packet loss, time 1998ms<br>rtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms<br>sysadmin@myhost:~$ ";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1686:2":[`(_root ?? __sink).no = 1;
`],"2655:29":[`ReturnFunction = function ReturnFunction(obj)
{
   bablobj?.broadcastMessage?.("ready",conversation);
   clearTimeout?.(obj?.my_timedProcess);
};
ShowBabl = function ShowBabl(obj)
{
   obj?.pov?.gotoAndPlay?.(2);
};


this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpfast");
this?.mus?.start?.(0,1);
stop?.();
k = 0;
bablobj = new Object();
babl = new Object();


counter = 0;
(bablpers ?? __sink).counter = counter;
(babladmin ?? __sink).counter = counter;
conversation = 0;
LetterByLetter = function(obj, txtstr)
{
   var _loc1_;
   if(!__eq(obj?.txt?.text?.length , txtstr?.length))
   {
      _loc1_ = txtstr;
      _loc1_ = _loc1_?.split?.("");
      if(!__eq(_loc1_?.[k] , undefined))
      {
         (obj?.txt ?? __sink).text += _loc1_?.[k];
         s++;
      }
      k++;
      (obj ?? __sink).counter++;
   }
};
ShowText = function(obj, txtstr, interv)
{
   if(!__eq(intervalId , null))
   {
      clearInterval?.(intervalId);
   }
   (obj?.txt ?? __sink).text = "";
   (obj ?? __sink).counter = 0;
   intervalId = setInterval?.(this,"LetterByLetter",interv,obj,txtstr);
   (obj ?? __sink).useHandCursor = true;
   (big ?? __sink).onRelease = function()
   {
      var _loc1_;
      if(!__eq(obj?.txt?.text?.length , txtstr?.length))
      {
         if(__eq(pon , 1))
         {
            (obj ?? __sink).my_timedProcess = setTimeout?.(ReturnFunction,300,obj);
            pon = 0;
         }
         (obj?.txt ?? __sink).text = "";
         _loc1_ = txtstr;
         _loc1_ = _loc1_?.split?.("");
         i = 0;
         while(i < _loc1_?.length)
         {
            if(__eq(i , 40) || __eq(i , 80) || __eq(i , 120))
            {
               (obj?.txt ?? __sink).text += _loc1_?.[i];
            }
            else
            {
               (obj?.txt ?? __sink).text += _loc1_?.[i];
            }
            i++;
         }
         clearInterval?.(intervalId);
         (obj ?? __sink).counter = 0;
         pon = 1;
      }
      else
      {
         delete obj?.onKeyDown;
         delete obj?.onRelease;
         (obj ?? __sink).useHandCursor = false;
         clearTimeout?.(obj?.my_timedProcess);
         ReturnFunction?.(obj);
      }
   };
   (obj ?? __sink).onKeyDown = function()
   {
      if(Key?.isDown?.(32))
      {
         obj?.onRelease?.();
      }
   };
   Key?.addListener?.(obj);
};
(babl ?? __sink).ready = function(conv)
{
   var _loc2_;
   var _loc1_;
   switch(conv)
   {
      case 0:
         (pers?.pers ?? __sink).looper = 0;
         pers?.pers?.play?.();
         (pers ?? __sink).my_timedProcess = setTimeout?.(ReturnFunction,2000,pers);
         _loc2_ = setTimeout?.(ShowBabl,1000,babladmin);
         _loc1_ = setTimeout?.(ShowBabl,1000,bablpers);
         conversation = 1;
         break;
      case 1:
         str = "Это системный администратор. Скажите, у Вас коммутатор в розетку подключен?";
         ShowText?.(babladmin,str,1);
         conversation = 2;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 2:
         str = "А что это такое?? Не поняла!!!";
         ShowText?.(bablpers,str,1);
         conversation = 3;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 3:
         str = "На прошлой неделе я объяснял вам, что ваш коммутатор должен быть всегда подключен в розетку. Помните?";
         ShowText?.(babladmin,str,1);
         conversation = 4;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 4:
         str = "На прошлой неделе?? Эта та черная коробочка?! Я сейчас посмотрю...";
         ShowText?.(bablpers,str,1);
         s = 0;
         pon = 0;
         k = 0;
         conversation = 5;
         break;
      case 5:
         str = "...да, она не подключена. Это девчата чай кипятили и оставили. Мне её включить?";
         ShowText?.(bablpers,str,1);
         conversation = 6;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 6:
         str = "Не выключайте её больше!";
         ShowText?.(babladmin,str,1);
         conversation = 7;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 7:
         pers?._parent?.gotoAndPlay?.(pers?._parent?._currentframe + 1);
      default:
         return;
   }
};
AsBroadcaster?.initialize?.(bablobj);
bablobj?.addListener?.(babl);
bablobj?.broadcastMessage?.("ready",conversation);
this?.swapDepths?.(_root?.getNextHighestDepth?.());
`],"2655:11":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
stop?.();
turkmeny?.gotoAndPlay?.("off");
(pers?.pers ?? __sink).looper = 0;
pers?.pers?.gotoAndStop?.(1);
phone?.gotoAndPlay?.(22);
phone?._parent?.gotoAndPlay?.(phone?._parent?._currentframe + 1);
delete phone?.onRelease;
(phone ?? __sink).useHandCursor = false;
pers?.pers?.stop?.();
_root?.blok?.ko?.play?.();
`],"2655:20":[`stop?.();
konsol?.gotoAndStop?.(1);
phone?.gotoAndStop?.(2);
(phone ?? __sink).onRelease = function()
{
   if(__eq(_root?.sqq , 1))
   {
      phone?._parent?.gotoAndPlay?.(phone?._parent?._currentframe + 1);
      phone?.gotoAndPlay?.(2);
      delete phone?.onRelease;
      (phone ?? __sink).useHandCursor = false;
   }
   else
   {
      phone?._parent?.gotoAndPlay?.(2);
      phone?.gotoAndPlay?.(2);
      delete phone?.onRelease;
      (phone ?? __sink).useHandCursor = false;
   }
};
`],"2655:21":[`pers?.pers?.gotoAndStop?.(1);
`],"2655:10":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpfast");
this?.mus?.start?.(0,1);
stop?.();
bablobj = new Object();
babl = new Object();
k = 0;


counter = 0;
(bablpers ?? __sink).counter = counter;
(babladmin ?? __sink).counter = counter;
conversation = 0;
(this ?? __sink).onRelease = function()
{
   (this ?? __sink)._visible = false;
   this?._parent?.nextFrame?.();
};
`],"2655:1":[`stop?.();
pers?.pers?.gotoAndStop?.(1);
`],"2655:38":[`stop?.();
`],"2655:30":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
stop?.();
pers?.pers?.gotoAndStop?.(1);
(phone ?? __sink).onRelease = function()
{
   phone?.gotoAndPlay?.(2);
   phone?._parent?.gotoAndPlay?.(phone?._parent?._currentframe + 1);
   delete phone?.onRelease;
   (phone ?? __sink).useHandCursor = false;
};
`],"2655:2":[`(pers?.pers ?? __sink).looper = 1;
(bablpers?.txt ?? __sink).text = "";
phone?.gotoAndPlay?.(2);
(_global ?? __sink).consEnabled = false;
`],"464:1":[""],"890:251":[`stop?.();
`],"890:53":[`LSound?.getInstance?.()?.start?.("angel");
`],"890:141":[`angel = false;
`],"890:48":[`angel = true;
`],"1227:18":[`if(__eq(_global?.swww3 , true))
{
   _global?.secretaty_comp?.play?.();
   this?._parent?.nextFrame?.();
}
else
{
   _parent?.gotoAndStop?.(12);
}
`],"1227:10":[`stop?.();
(_root ?? __sink).m = 7;
(_global ?? __sink).sssw = this;
(_root ?? __sink).bb = 7;
`],"1227:1":[`stop?.();
`],"1688:20":[`(_parent ?? __sink).comn += "<br>From 192.168.100.5 icmp_seq=2 Destination Host Unreachable";
(_root?.comns ?? __sink).html = true;
(_root?.comns ?? __sink).htmlText = _parent?.comn;
_root?.comns?.setTextFormat?.(_root?.main_x);
(_root?.comns ?? __sink).scroll = _root?.comns?.maxscroll;
(_root?.scr ?? __sink)._x = _root?.comns?.textWidth + 542;
(_root?.scr ?? __sink)._y = _root?.comns?.textHeight + 187;
`],"1688:10":[`(_parent ?? __sink).comn += "From 192.168.100.5 icmp_seq=1 Destination Host Unreachable";
(_root?.comns ?? __sink).html = true;
(_root?.comns ?? __sink).htmlText = _parent?.comn;
_root?.comns?.setTextFormat?.(_root?.main_x);
(_root?.comns ?? __sink).scroll = _root?.comns?.maxscroll;
(_root?.scr ?? __sink)._x = _root?.comns?.textWidth + 542;
(_root?.scr ?? __sink)._y = _root?.comns?.textHeight + 187;
`],"1688:1":[`stop?.();
(_root ?? __sink).no = 0;
`],"1688:30":[`(_parent ?? __sink).comn += "<br>From 192.168.100.5 icmp_seq=3 Destination Host Unreachable<br><br>--- 192.168.0.6  ping statistics ---<br>3 packets transmitted, 0 received, +3 errors, 100% packet loss, time 2999ms<br>, pipe 3<br>sysadmin@myhost:~$ ";
(_root?.comns ?? __sink).html = true;
(_root?.comns ?? __sink).htmlText = _parent?.comn;
_root?.comns?.setTextFormat?.(_root?.main_x);
(_root?.comns ?? __sink).scroll = _root?.comns?.maxscroll;
(_root?.scr ?? __sink)._x = _root?.comns?.textWidth + 542;
(_root?.scr ?? __sink)._y = _root?.comns?.textHeight + 187;
`],"1688:2":[`(_root ?? __sink).no = 1;
`],"30:6":[`gotoAndPlay?.(5);
`],"30:1":[`stop?.();
s = 0;
onEnterFrame = function()
{
   s++;
   if(__eq(s , po))
   {
      play?.();
   }
};
`],"30:5":[`stop?.();
my_sounds1 = new Sound();
my_sounds1?.attachSound?.("1");
my_sounds1?.setVolume?.(30);
my_sounds1?.start?.();
`],"2254:11":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
stop?.();
(pers?.pers ?? __sink).looper = 0;
pers?.pers?.gotoAndStop?.(1);
phone?.gotoAndPlay?.(22);
phone?._parent?.gotoAndPlay?.(phone?._parent?._currentframe + 1);
delete phone?.onRelease;
(phone ?? __sink).useHandCursor = false;
pers?.pers?.stop?.();
(_global ?? __sink).newTask = true;
_root?.blok?.gotoAndStop?.(1);
_root?.blok?.ko?.play?.();
`],"2254:20":[`stop?.();
konsol?.gotoAndStop?.(1);
phone?.gotoAndStop?.(2);
(_global ?? __sink).lastPhone = this;
(_global ?? __sink).consEnabled = true;
(gameDriver ?? __sink).nowLevel = 5;
(gameDriver ?? __sink).etap = "five1";
`],"2254:10":[`NextPhrase = function NextPhrase()
{
   switch(phrase)
   {
      case 0:
         ShowText?.(bablpers,"Привет! Слушай, у меня тут проблема, не могу на локальный веб-сервер зайти.");
         break;
      case 1:
         ShowText?.(bablpers,"Есть предположение, в чем причина? Посмотри, пожалуйста.");
         break;
      default:
         pers?._parent?.gotoAndPlay?.(pers?._parent?._currentframe + 1);
   }
   phrase++;
};
ShowBabl = function ShowBabl(obj)
{
   obj?.pov?.gotoAndPlay?.(2);
};
InitDialog = function InitDialog()
{
   this?.swapDepths?.(_root?.getNextHighestDepth?.());
   (big ?? __sink).useHandCursor = true;
   (big ?? __sink).onRelease = function()
   {
      if(current_object?.txt?.text?.length < current_text?.length)
      {
         clearInterval?.(intervalId);
         (current_object?.txt ?? __sink).text = current_text;
      }
      else
      {
         NextPhrase?.();
      }
   };
   (big ?? __sink).onKeyDown = function()
   {
      if(Key?.isDown?.(32))
      {
         big?.onRelease?.();
      }
   };
   Key?.addListener?.(big);
   (pers?.pers ?? __sink).looper = 0;
   pers?.pers?.play?.();
   setTimeout?.(NextPhrase,500);
};



intervalId = null;
phrase = 0;

current_text = "";
k = 0;
InitDialog?.();
setTimeout?.(ShowBabl,300,bablpers);
stop?.();
LetterByLetter = function()
{
   if(current_object?.txt?.text?.length < current_text?.length)
   {
      (current_object?.txt ?? __sink).text += current_text?.charAt?.(k);
      k++;
   }
   if(__eq(current_object?.txt?.text?.length , current_text?.length))
   {
      clearInterval?.(intervalId);
   }
};
ShowText = function(obj, txtstr)
{
   if(!__eq(intervalId , null))
   {
      clearInterval?.(intervalId);
   }
   current_object = obj;
   current_text = txtstr;
   (current_object?.txt ?? __sink).text = "";
   k = 0;
   intervalId = setInterval?.(this,"LetterByLetter",1);
};
`],"2254:1":[`stop?.();
`],"2254:2":[`pers?.gotoAndStop?.("buhgalter");
pers?.pers?.gotoAndStop?.(1);
(pers?.pers ?? __sink).looper = 1;
(bablpers?.txt ?? __sink).text = "";
phone?.gotoAndPlay?.(2);
(_global ?? __sink).consEnabled = false;
`],"1041:133":[`stop?.();
`],"1041:124":[`stop?.();
`],"1621:166":[`gotoAndPlay?.(149);
`],"830:118":[`stop?.();
`],"38:6":[`gotoAndPlay?.(5);
`],"38:1":[`stop?.();
s = 0;
onEnterFrame = function()
{
   s++;
   if(__eq(s , po))
   {
      play?.();
   }
};
`],"38:5":[`stop?.();
my_sounds3 = new Sound();
my_sounds3?.attachSound?.("3");
my_sounds3?.setVolume?.(30);
my_sounds3?.start?.();
`],"1070:1":[`stop?.();
(_global ?? __sink).sekrsw1 = this;
`],"2291:1":[`stop?.();
`],"1483:75":[`gotoAndPlay?.(51);
`],"1689:16":[`(_parent ?? __sink).comn += "??????? - redivider.mp3<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1689:7":[`(_parent ?? __sink).comn += "??????? - ?? ????.mp3<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1689:11":[`(_parent ?? __sink).comn += "??????? - ????? ????.mp3<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1689:18":[`(_parent ?? __sink).comn += "??? ?????? - SHAKE.mp3<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1689:9":[`(_parent ?? __sink).comn += "??????? - ????? ? ????????????.mp3<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1689:20":[`(_parent ?? __sink).comn += "??????? - ????? ???.mp3<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1689:21":[`(_parent ?? __sink).comn += "??????? - ??????.mp3<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1689:8":[`(_parent ?? __sink).comn += "??????? - ???? ? ???????.mp3<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1689:19":[`(_parent ?? __sink).comn += "??????? - ??? ???? ? ???????.mp3<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1689:6":[`(_parent ?? __sink).comn += "??????? - ? ?????? ? ????.mp3<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1689:10":[`(_parent ?? __sink).comn += "??????? - ????? ?????.mp3<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1689:1":[`stop?.();
(_root ?? __sink).no = 0;
`],"1689:17":[`(_parent ?? __sink).comn += "??????? - Waiting for tomorrow.mp3<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1689:4":[`(_parent ?? __sink).comn += "??????? - black normal.mp3<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1689:12":[`(_parent ?? __sink).comn += "??????? - ????? ????.mp3<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1689:3":[`(_parent ?? __sink).comn += "??????? - black.mp3<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1689:15":[`(_parent ?? __sink).comn += "??????? - ?????.mp3<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1689:23":[`(_parent ?? __sink).comn += "??????? - ?????.mp3<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1689:24":[`if(!__eq(_parent?.comand , "cd"))
{
   (_parent ?? __sink).comn += "<br>sysadmin@myhost:~$ <br>";
   (_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
}
`],"1689:22":[`(_parent ?? __sink).comn += "??????? - ?????.mp3<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1689:2":[`(_parent ?? __sink).comn += "pidgin-guifications_2.14-3_i386.deb<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
(_root ?? __sink).no = 1;
`],"1689:14":[`(_parent ?? __sink).comn += "??????? - ?????.mp3<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1689:5":[`(_parent ?? __sink).comn += "??????? - cemetary.mp3<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1689:13":[`(_parent ?? __sink).comn += "??????? - ?????????.mp3<br>";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1687:20":[`(_parent ?? __sink).comn += "<br>64 bytes from " + ping + ": icmp_seq=2 ttl=64 time=0.028 ms";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1687:10":[`(_parent ?? __sink).comn += "64 bytes from " + ping + ": icmp_seq=1 ttl=64 time=0.049 ms";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1687:1":[`stop?.();
(_root ?? __sink).no = 0;
`],"1687:30":[`(_parent ?? __sink).comn += "<br>64 bytes from " + ping + ": icmp_seq=3 ttl=64 time=0.030 ms<br><br>--- localhost ping statistics ---<br>3 packets transmitted, 3 received, 0% packet loss, time 1998ms<br>rtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms<br><br>sysadmin@myhost:~$ ";
(_parent?.comn ?? __sink).scroll = _parent?.comn?.maxscroll;
`],"1687:2":[`(_root ?? __sink).no = 1;
`],"2432:29":[`ReturnFunction = function ReturnFunction(obj)
{
   bablobj?.broadcastMessage?.("ready",conversation);
   clearTimeout?.(obj?.my_timedProcess);
};
ShowBabl = function ShowBabl(obj)
{
   obj?.pov?.gotoAndPlay?.(2);
};


this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpfast");
this?.mus?.start?.(0,1);
stop?.();
k = 0;
bablobj = new Object();
babl = new Object();


counter = 0;
(bablpers ?? __sink).counter = counter;
(babladmin ?? __sink).counter = counter;
conversation = 0;
LetterByLetter = function(obj, txtstr)
{
   var _loc1_;
   if(!__eq(obj?.txt?.text?.length , txtstr?.length))
   {
      _loc1_ = txtstr;
      _loc1_ = _loc1_?.split?.("");
      if(!__eq(_loc1_?.[k] , undefined))
      {
         (obj?.txt ?? __sink).text += _loc1_?.[k];
         s++;
      }
      k++;
      (obj ?? __sink).counter++;
   }
};
ShowText = function(obj, txtstr, interv)
{
   if(!__eq(intervalId , null))
   {
      clearInterval?.(intervalId);
   }
   (obj?.txt ?? __sink).text = "";
   (obj ?? __sink).counter = 0;
   intervalId = setInterval?.(this,"LetterByLetter",interv,obj,txtstr);
   (obj ?? __sink).useHandCursor = true;
   (big ?? __sink).onRelease = function()
   {
      var _loc1_;
      if(!__eq(obj?.txt?.text?.length , txtstr?.length))
      {
         if(__eq(pon , 1))
         {
            (obj ?? __sink).my_timedProcess = setTimeout?.(ReturnFunction,300,obj);
            pon = 0;
         }
         (obj?.txt ?? __sink).text = "";
         _loc1_ = txtstr;
         _loc1_ = _loc1_?.split?.("");
         i = 0;
         while(i < _loc1_?.length)
         {
            if(__eq(i , 40) || __eq(i , 80) || __eq(i , 120))
            {
               (obj?.txt ?? __sink).text += _loc1_?.[i];
            }
            else
            {
               (obj?.txt ?? __sink).text += _loc1_?.[i];
            }
            i++;
         }
         clearInterval?.(intervalId);
         (obj ?? __sink).counter = 0;
         pon = 1;
      }
      else
      {
         delete obj?.onKeyDown;
         delete obj?.onRelease;
         (obj ?? __sink).useHandCursor = false;
         clearTimeout?.(obj?.my_timedProcess);
         ReturnFunction?.(obj);
      }
   };
   (obj ?? __sink).onKeyDown = function()
   {
      if(Key?.isDown?.(32))
      {
         obj?.onRelease?.();
      }
   };
   Key?.addListener?.(obj);
};
(babl ?? __sink).ready = function(conv)
{
   var _loc2_;
   var _loc1_;
   switch(conv)
   {
      case 0:
         (pers?.pers ?? __sink).looper = 0;
         pers?.pers?.play?.();
         (pers ?? __sink).my_timedProcess = setTimeout?.(ReturnFunction,2000,pers);
         _loc2_ = setTimeout?.(ShowBabl,1000,babladmin);
         _loc1_ = setTimeout?.(ShowBabl,1000,bablpers);
         conversation = 1;
         break;
      case 1:
         str = "Это системный администратор. Скажите, у Вас коммутатор в розетку подключен?";
         ShowText?.(babladmin,str,1);
         conversation = 2;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 2:
         str = "А что это такое?? Не поняла!!!";
         ShowText?.(bablpers,str,1);
         conversation = 3;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 3:
         str = "На прошлой неделе я объяснял вам, что ваш коммутатор должен быть всегда подключен в розетку. Помните?";
         ShowText?.(babladmin,str,1);
         conversation = 4;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 4:
         str = "На прошлой неделе?? Эта та черная коробочка?! Я сейчас посмотрю...";
         ShowText?.(bablpers,str,1);
         s = 0;
         pon = 0;
         k = 0;
         conversation = 5;
         break;
      case 5:
         str = "...да, она не подключена. Это девчата чай кипятили и оставили. Мне её включить?";
         ShowText?.(bablpers,str,1);
         conversation = 6;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 6:
         str = "Не выключайте её больше!";
         ShowText?.(babladmin,str,1);
         conversation = 7;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 7:
         pers?._parent?.gotoAndPlay?.(pers?._parent?._currentframe + 1);
      default:
         return;
   }
};
AsBroadcaster?.initialize?.(bablobj);
bablobj?.addListener?.(babl);
bablobj?.broadcastMessage?.("ready",conversation);
this?.swapDepths?.(_root?.getNextHighestDepth?.());
`],"2432:11":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
stop?.();
(pers?.pers ?? __sink).looper = 0;
pers?.pers?.gotoAndStop?.(1);
phone?.gotoAndPlay?.(22);
phone?._parent?.gotoAndPlay?.(phone?._parent?._currentframe + 1);
delete phone?.onRelease;
(phone ?? __sink).useHandCursor = false;
pers?.pers?.stop?.();
_root?.blok?.ko?.play?.();
`],"2432:20":[`stop?.();
konsol?.gotoAndStop?.(1);
phone?.gotoAndStop?.(2);
(phone ?? __sink).onRelease = function()
{
   if(__eq(_root?.sqq , 1))
   {
      phone?._parent?.gotoAndPlay?.(phone?._parent?._currentframe + 1);
      phone?.gotoAndPlay?.(2);
      delete phone?.onRelease;
      (phone ?? __sink).useHandCursor = false;
   }
   else
   {
      phone?._parent?.gotoAndPlay?.(2);
      phone?.gotoAndPlay?.(2);
      delete phone?.onRelease;
      (phone ?? __sink).useHandCursor = false;
   }
};
`],"2432:21":[`pers?.pers?.gotoAndStop?.(1);
`],"2432:10":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpfast");
this?.mus?.start?.(0,1);
stop?.();
bablobj = new Object();
babl = new Object();
k = 0;


counter = 0;
(bablpers ?? __sink).counter = counter;
(babladmin ?? __sink).counter = counter;
conversation = 0;
(this ?? __sink).onRelease = function()
{
   (this ?? __sink)._visible = false;
   _root?.nextFrame?.();
};
`],"2432:1":[`stop?.();
pers?.pers?.gotoAndStop?.(1);
`],"2432:38":[`stop?.();
`],"2432:30":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
stop?.();
pers?.pers?.gotoAndStop?.(1);
(phone ?? __sink).onRelease = function()
{
   phone?.gotoAndPlay?.(2);
   phone?._parent?.gotoAndPlay?.(phone?._parent?._currentframe + 1);
   delete phone?.onRelease;
   (phone ?? __sink).useHandCursor = false;
};
`],"2432:2":[`(pers?.pers ?? __sink).looper = 1;
(bablpers?.txt ?? __sink).text = "";
phone?.gotoAndPlay?.(2);
(_global ?? __sink).consEnabled = false;
`],"2290:105":[`gotoAndPlay?.(83);
`],"2435:4":[`stop?.();
`],"2607:11":[`stop?.();
`],"2607:1":[`stop?.();
`],"663:170":[`stop?.();
(this?._parent ?? __sink)._visible = false;
_root?.day2Begin?.();
`],"1040:1":[`stop?.();
`],"2252:1":[`stop?.();
`],"0:70":[`gotoAndStop?.(50);
`],"1135:175":[`stop?.();
`],"54:6":[`gotoAndPlay?.(5);
`],"54:1":[`stop?.();
s = 0;
onEnterFrame = function()
{
   s++;
   if(__eq(s , po))
   {
      play?.();
   }
};
`],"54:5":[`stop?.();
my_sounds7 = new Sound();
my_sounds7?.attachSound?.("7");
my_sounds7?.setVolume?.(30);
my_sounds7?.start?.();
`],"1556:313":[`gotoAndPlay?.(312);
`],"718:1":[`num = int?.(random?.(9));
`],"0:48":[`stop?.();
(_root ?? __sink).m = 3;
`],"487:1":[`stop?.();
`],"0:41":[`stop?.();
(_global?.lastPhone ?? __sink)._y = -5000;
`],"50:6":[`gotoAndPlay?.(5);
`],"50:1":[`stop?.();
s = 0;
onEnterFrame = function()
{
   s++;
   if(__eq(s , po))
   {
      play?.();
   }
};
`],"50:5":[`stop?.();
my_sounds6 = new Sound();
my_sounds6?.attachSound?.("6");
my_sounds6?.setVolume?.(30);
my_sounds6?.start?.();
`],"0:46":[`stop?.();
(_global?.lastPhone ?? __sink)._y = -5000;
`],"1331:20":["",`gotoAndStop?.(1);
(_root?.stikers ?? __sink)._visible = true;
`],"1331:1":[`stop?.();
(this ?? __sink).onRelease = function()
{
   this?.play?.();
};
`],"1331:12":[`stop?.();
`],"716:21":[`stop?.();
`],"716:1":[`stop?.();
`],"0:4":[`stopAllSounds?.();
`],"1365:1":[`stop?.();
(this ?? __sink).onRollOut = function()
{
   this?.gotoAndPlay?.(2);
   delete this?.onRollOut;
};
(this ?? __sink).useHandCursor = false;
`],"570:1":[`stop?.();
trace?.("snd 1 frame");
trace?.(_global?.ssss);
trace?.(this);
if(!__eq(_global?.ssss , undefined) && !__eq(_global?.ssss , this))
{
   (this ?? __sink)._y = -5000;
   this?.unloadMovie?.();
   this?.removeMovieClip;
   (_global?.ssss ?? __sink)._visible = true;
}
else
{
   (_global ?? __sink).ssss = this;
   (this ?? __sink)._visible = false;
}
`],"910:1":[`stop?.();
`],"910:15":[`stop?.();
_root?.toEnd?.();
`,`stop?.();
`],"0:3":[`(_global ?? __sink).ssss = so;
`,""],"1739:5":[`stop?.();
`],"745:16":[`_parent?.smoke?.play?.();
`],"745:1":[`stop?.();
`],"745:31":[`_parent?.serv1?.play?.();
`],"745:131":[`stop?.();
`],"2513:28":[`stop?.();
`],"2513:1":[`(_global ?? __sink).schFinn = this;
`],"2513:2":[`this?.swapDepths?.(_root?.getNextHighestDepth?.());
`],"2513:14":[`stop?.();
trace?.("cent");
`],"583:4":[`stop?.();
`],"1159:1":[`(_global ?? __sink).bgswitch2 = this;
`],"2525:18":[`stop?.();
`],"2525:27":[`ReturnFunction = function ReturnFunction(obj)
{
   bablobj?.broadcastMessage?.("ready",conversation);
   clearTimeout?.(obj?.my_timedProcess);
};
ShowBabl = function ShowBabl(obj)
{
   obj?.pov?.gotoAndPlay?.(2);
};


this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpfast");
this?.mus?.start?.(0,1);
stop?.();
k = 0;
bablobj = new Object();
babl = new Object();


counter = 0;
(bablpers ?? __sink).counter = counter;
(babladmin ?? __sink).counter = counter;
conversation = 0;
LetterByLetter = function(obj, txtstr)
{
   var _loc2_;
   if(!__eq(obj?.txt?.text?.length , txtstr?.length))
   {
      _loc2_ = txtstr;
      _loc2_ = _loc2_?.split?.("");
      if(__eq(s , 40))
      {
         (obj?.txt ?? __sink).text += "\\n" + _loc2_?.[k];
         s = 1;
      }
      else
      {
         (obj?.txt ?? __sink).text += _loc2_?.[k];
         s++;
      }
      k++;
      (obj ?? __sink).counter++;
   }
};
ShowText = function(obj, txtstr, interv)
{
   if(!__eq(intervalId , null))
   {
      clearInterval?.(intervalId);
   }
   (obj?.txt ?? __sink).text = "";
   (obj ?? __sink).counter = 0;
   intervalId = setInterval?.(this,"LetterByLetter",interv,obj,txtstr);
   (obj ?? __sink).useHandCursor = true;
   (obj ?? __sink).onRelease = function()
   {
      var _loc1_;
      if(!__eq(obj?.txt?.text?.length , txtstr?.length))
      {
         if(__eq(pon , 1))
         {
            (obj ?? __sink).my_timedProcess = setTimeout?.(ReturnFunction,300,obj);
            pon = 0;
         }
         (obj?.txt ?? __sink).text = "";
         _loc1_ = txtstr;
         _loc1_ = _loc1_?.split?.("");
         i = 0;
         while(i < _loc1_?.length)
         {
            if(__eq(i , 40) || __eq(i , 80) || __eq(i , 120))
            {
               (obj?.txt ?? __sink).text += "\\n" + _loc1_?.[i];
            }
            else
            {
               (obj?.txt ?? __sink).text += _loc1_?.[i];
            }
            i++;
         }
         clearInterval?.(intervalId);
         (obj ?? __sink).counter = 0;
         pon = 1;
      }
      else
      {
         delete obj?.onKeyDown;
         delete obj?.onRelease;
         (obj ?? __sink).useHandCursor = false;
         clearTimeout?.(obj?.my_timedProcess);
         ReturnFunction?.(obj);
      }
   };
   (obj ?? __sink).onKeyDown = function()
   {
      if(Key?.isDown?.(32))
      {
         obj?.onRelease?.();
      }
   };
   Key?.addListener?.(obj);
};
(babl ?? __sink).ready = function(conv)
{
   var _loc2_;
   var _loc1_;
   switch(conv)
   {
      case 0:
         (pers?.pers ?? __sink).looper = 0;
         pers?.pers?.play?.();
         (pers ?? __sink).my_timedProcess = setTimeout?.(ReturnFunction,2000,pers);
         _loc2_ = setTimeout?.(ShowBabl,1000,babladmin);
         _loc1_ = setTimeout?.(ShowBabl,1000,bablpers);
         conversation = 1;
         break;
      case 1:
         str = "Это системный администратор. Скажите, у Вас коммутатор в розетку подключен?";
         ShowText?.(babladmin,str,80);
         conversation = 2;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 2:
         str = "А что это такое?? Не поняла!!!";
         ShowText?.(bablpers,str,80);
         conversation = 3;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 3:
         str = "На прошлой неделе я объяснял вам, что ваш коммутатор должен быть всегда подключен в розетку. Помните?";
         ShowText?.(babladmin,str,80);
         conversation = 4;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 4:
         str = "На прошлой неделе?? Эта та черная коробочка?! Я сейчас посмотрю...";
         ShowText?.(bablpers,str,80);
         s = 0;
         pon = 0;
         k = 0;
         conversation = 5;
         break;
      case 5:
         str = "...да, она не подключена. Это девчата чай кипятили и оставили. Мне её включить?";
         ShowText?.(bablpers,str,80);
         conversation = 6;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 6:
         str = "Не выключайте её больше!";
         ShowText?.(babladmin,str,80);
         conversation = 7;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 7:
         pers?._parent?.gotoAndPlay?.(pers?._parent?._currentframe + 1);
      default:
         return;
   }
};
AsBroadcaster?.initialize?.(bablobj);
bablobj?.addListener?.(babl);
bablobj?.broadcastMessage?.("ready",conversation);
this?.swapDepths?.(_root?.getNextHighestDepth?.());
`],"2525:9":[`ReturnFunction = function ReturnFunction(obj)
{
   bablobj?.broadcastMessage?.("ready",conversation);
   clearTimeout?.(obj?.my_timedProcess);
};
ShowBabl = function ShowBabl(obj)
{
   obj?.pov?.gotoAndPlay?.(2);
};


this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpfast");
this?.mus?.start?.(0,1);
stop?.();
k = 0;
bablobj = new Object();
babl = new Object();


counter = 0;
(bablpers ?? __sink).counter = counter;
(babladmin ?? __sink).counter = counter;
conversation = 0;
LetterByLetter = function(obj, txtstr)
{
   var _loc2_;
   if(!__eq(obj?.txt?.text?.length , txtstr?.length))
   {
      _loc2_ = txtstr;
      _loc2_ = _loc2_?.split?.("");
      if(__eq(s , 40))
      {
         (obj?.txt ?? __sink).text += "\\n" + _loc2_?.[k];
         s = 1;
      }
      else
      {
         (obj?.txt ?? __sink).text += _loc2_?.[k];
         s++;
      }
      k++;
      (obj ?? __sink).counter++;
   }
};
ShowText = function(obj, txtstr, interv)
{
   if(!__eq(intervalId , null))
   {
      clearInterval?.(intervalId);
   }
   (obj?.txt ?? __sink).text = "";
   (obj ?? __sink).counter = 0;
   intervalId = setInterval?.(this,"LetterByLetter",interv,obj,txtstr);
   (obj ?? __sink).useHandCursor = true;
   (obj ?? __sink).onRelease = function()
   {
      var _loc1_;
      if(!__eq(obj?.txt?.text?.length , txtstr?.length))
      {
         if(__eq(pon , 1))
         {
            (obj ?? __sink).my_timedProcess = setTimeout?.(ReturnFunction,300,obj);
            pon = 0;
         }
         (obj?.txt ?? __sink).text = "";
         _loc1_ = txtstr;
         _loc1_ = _loc1_?.split?.("");
         i = 0;
         while(i < _loc1_?.length)
         {
            if(__eq(i , 40) || __eq(i , 80) || __eq(i , 120))
            {
               (obj?.txt ?? __sink).text += "\\n" + _loc1_?.[i];
            }
            else
            {
               (obj?.txt ?? __sink).text += _loc1_?.[i];
            }
            i++;
         }
         clearInterval?.(intervalId);
         (obj ?? __sink).counter = 0;
         pon = 1;
      }
      else
      {
         delete obj?.onKeyDown;
         delete obj?.onRelease;
         (obj ?? __sink).useHandCursor = false;
         clearTimeout?.(obj?.my_timedProcess);
         ReturnFunction?.(obj);
      }
   };
   (obj ?? __sink).onKeyDown = function()
   {
      if(Key?.isDown?.(32))
      {
         obj?.onRelease?.();
      }
   };
   Key?.addListener?.(obj);
};
(babl ?? __sink).ready = function(conv)
{
   var _loc2_;
   var _loc1_;
   switch(conv)
   {
      case 0:
         (pers?.pers ?? __sink).looper = 0;
         pers?.pers?.play?.();
         (pers ?? __sink).my_timedProcess = setTimeout?.(ReturnFunction,2000,pers);
         _loc2_ = setTimeout?.(ShowBabl,1000,babladmin);
         _loc1_ = setTimeout?.(ShowBabl,1000,bablpers);
         conversation = 1;
         break;
      case 1:
         str = "Привет, как дела? слушай, представляешь, я на корпоративную почту не могу зайти.";
         ShowText?.(bablpers,str,80);
         conversation = 2;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 2:
         str = "Забыла пароль, представляешь? Такая дура! Помоги, пожалуйста!";
         ShowText?.(bablpers,str,80);
         conversation = 3;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 3:
         str = "Гы. Адрес почты какой?";
         ShowText?.(babladmin,str,80);
         conversation = 4;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 4:
         str = "Не понимаю, кто? кто какой? ты о чем? объясни, пожалуйста, подробнее. Дело в том, что я такая дура..";
         ShowText?.(bablpers,str,80);
         s = 0;
         pon = 0;
         k = 0;
         conversation = 5;
         break;
      case 5:
         str = "Гы-гы. Когда в почту заходишь, там две вещи нужно вписать.";
         ShowText?.(babladmin,str,80);
         conversation = 6;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 6:
         str = "Вторая вещь – пароль, а до него – а до него – еще какое-то слово, перед знакомсобачки стоит, какое у тебя?";
         ShowText?.(babladmin,str,80);
         conversation = 7;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 7:
         str = "Аа, я поняла! у меня – kotenok_mur!";
         ShowText?.(bablpers,str,80);
         conversation = 8;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 8:
         str = "О’кей, жди, перезвоню.";
         ShowText?.(babladmin,str,80);
         conversation = 9;
         s = 0;
         pon = 0;
         k = 0;
         break;
      case 9:
         pers?._parent?.gotoAndPlay?.(pers?._parent?._currentframe + 1);
      default:
         return;
   }
};
AsBroadcaster?.initialize?.(bablobj);
bablobj?.addListener?.(babl);
bablobj?.broadcastMessage?.("ready",conversation);
this?.swapDepths?.(_root?.getNextHighestDepth?.());
`],"2525:19":[`pers?.pers?.gotoAndStop?.(1);
`],"2525:10":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
stop?.();
pers?.pers?.gotoAndStop?.(1);
(phone ?? __sink).onRelease = function()
{
   phone?.gotoAndPlay?.(2);
   phone?._parent?.gotoAndPlay?.(phone?._parent?._currentframe + 1);
   delete phone?.onRelease;
   (phone ?? __sink).useHandCursor = false;
};
`],"2525:28":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
stop?.();
pers?.pers?.gotoAndStop?.(1);
(phone ?? __sink).onRelease = function()
{
   phone?.gotoAndPlay?.(2);
   phone?._parent?.gotoAndPlay?.(phone?._parent?._currentframe + 1);
   delete phone?.onRelease;
   (phone ?? __sink).useHandCursor = false;
};
`],"2525:1":[`pers?.pers?.gotoAndStop?.(1);
`],"2525:36":[`stop?.();
`],"0:47":[`stop?.();
(_global?.lastPhone ?? __sink)._y = -5000;
`],"0:40":[`stop?.();
(_global?.lastPhone ?? __sink)._y = -5000;
`],"2122:18":[`stop?.();
(gameDriver ?? __sink).etap = "four3";
(_global ?? __sink).lastPhone = this;
mc = this?._parent?.createEmptyMovieClip?.("timer",this?._parent?.getNextHighestDepth?.());
(mc ?? __sink).it = 0;
(_global ?? __sink).consEnabled = true;
(mc ?? __sink).tlf = this;
(mc ?? __sink).onEnterFrame = function()
{
   (this ?? __sink).it++;
   if(this?.it > 200)
   {
      (this?.tlf ?? __sink)._visible = false;
      (this?.tlf ?? __sink)._y = -5000;
      _root?.gotoAndStop?.(37);
      delete this?.onEnterFrame;
      this?.removeMovieClip?.();
   }
};
`],"2122:9":[`NextPhrase = function NextPhrase()
{
   switch(phrase)
   {
      case 0:
         ShowText?.(bablpers,"Мосглавсветстройрыбэнерго, Кристина!");
         break;
      case 1:
         ShowText?.(babladmin,"Это внутренний телефон, можно просто говорить \\"Алё\\".");
         break;
      case 2:
         ShowText?.(bablpers,"Чё?");
         break;
      case 3:
         ShowText?.(babladmin,"Ладно, проехали. Пароль у тебя такой же, как и логин: kotenok_mur");
         break;
      case 4:
         ShowText?.(bablpers,"Ооо, ничего себе! Какое совпадение!! Ничего себе! Такая дура! Ничего себе!");
         break;
      default:
         pers?._parent?.gotoAndPlay?.(pers?._parent?._currentframe + 1);
   }
   phrase++;
};
ShowBabl = function ShowBabl(obj)
{
   obj?.pov?.gotoAndPlay?.(2);
};
InitDialog = function InitDialog()
{
   this?.swapDepths?.(_root?.getNextHighestDepth?.());
   (big ?? __sink).useHandCursor = true;
   (big ?? __sink).onRelease = function()
   {
      if(current_object?.txt?.text?.length < current_text?.length)
      {
         clearInterval?.(intervalId);
         (current_object?.txt ?? __sink).text = current_text;
      }
      else
      {
         NextPhrase?.();
      }
   };
   (big ?? __sink).onKeyDown = function()
   {
      if(Key?.isDown?.(32))
      {
         big?.onRelease?.();
      }
   };
   Key?.addListener?.(big);
   (pers?.pers ?? __sink).looper = 0;
   pers?.pers?.play?.();
   setTimeout?.(NextPhrase,500);
};



intervalId = null;
phrase = 0;

current_text = "";
k = 0;
InitDialog?.();
setTimeout?.(ShowBabl,300,babladmin);
setTimeout?.(ShowBabl,300,bablpers);
stop?.();
LetterByLetter = function()
{
   if(current_object?.txt?.text?.length < current_text?.length)
   {
      (current_object?.txt ?? __sink).text += current_text?.charAt?.(k);
      k++;
   }
   if(__eq(current_object?.txt?.text?.length , current_text?.length))
   {
      clearInterval?.(intervalId);
   }
};
ShowText = function(obj, txtstr)
{
   if(!__eq(intervalId , null))
   {
      clearInterval?.(intervalId);
   }
   current_object = obj;
   current_text = txtstr;
   (current_object?.txt ?? __sink).text = "";
   k = 0;
   intervalId = setInterval?.(this,"LetterByLetter",1);
};
`],"2122:10":[`this?.mus?.stop?.();
this?.mus?.attachSound?.("snd_hpcalm");
this?.mus?.start?.(0,1);
(pers?.pers ?? __sink).looper = 0;
pers?.pers?.gotoAndStop?.(1);
delete phone?.onRelease;
(phone ?? __sink).useHandCursor = false;
pers?.pers?.stop?.();
`],"2122:1":[`stop?.();
pers?.pers?.gotoAndStop?.(1);
`],"2122:2":[`(_global ?? __sink).consEnabled = false;
`],"489:1":[`stop?.();
`],"0:49":["",`stop?.();
`],"2321:66":[`gotoAndPlay?.(55);
`],"721:21":[`stop?.();
`],"721:1":[`stop?.();
`],"2524:1":[`stop?.();
`],"1738:4":[`stop?.();
`],"911:7":[`stop?.();
`],"911:1":[`stop?.();
(_global ?? __sink).secretaty_comp = this;
`],"911:22":[`stop?.();
Selection?.setFocus?.("t1");
(this ?? __sink).onEnterFrame = function()
{
   var _loc3_ = t1?.text;
   var _loc4_ = _loc3_?.substr?.(0,12);
   var _loc5_ = _loc3_?.substring?.(12);
   var _loc2_;
   if(__eq(_loc4_ , "192.168.100."))
   {
      _loc2_ = Number?.(_loc5_);
      if(!__eq(_loc2_ , 1) && !__eq(_loc2_ , 5) && !__eq(_loc2_ , 10) && !__eq(_loc2_ , 11) && !__eq(_loc2_ , 50) && !__eq(_loc2_ , 70) && !__eq(_loc2_ , 71) && !__eq(_loc2_ , 72) && !__eq(_loc2_ , 73) && !__eq(_loc2_ , 74) && !__eq(_loc2_ , 75) && _loc2_ > 0 && !(_loc2_ > 255))
      {
         delete this?.onEnterFrame;
         trace?.("go");
         comp1?.play?.();
      }
   }
};
`],"0:2":[`stop?.();
`,`stop?.();
`],"1151:1":[`stop?.();
`],"1151:15":[`stop?.();
`,`stop?.();
`],"2512:7":[`stop?.();
(cl ?? __sink).onRelease = function()
{
   (this?._parent ?? __sink)._visible = false;
   _root?.schema_perehod?.gotoAndPlay?.(18);
};
`],"2512:11":[`stop?.();
secr?.gotoAndPlay?.("disconnect");
turkmeny?.play?.();
(cl ?? __sink).onRelease = function()
{
   (this?._parent ?? __sink)._visible = false;
   _root?.schema_perehod?.gotoAndPlay?.(18);
};
`],"2512:9":[`stop?.();
`],"2512:8":[`stop?.();
(cl ?? __sink).onRelease = function()
{
   (this?._parent ?? __sink)._visible = false;
   (_root?.schema_perehod ?? __sink)._visible = false;
   _root?.day3end?.();
};
`],"2512:6":[`stop?.();
(cl ?? __sink).onRelease = function()
{
   (this?._parent ?? __sink)._visible = false;
   _root?.day2Start?.();
   _root?.schema_perehod?.gotoAndPlay?.(18);
};
`],"2512:10":[`stop?.();
`],"2512:1":[`stop?.();
if(__eq(_global?.finsch , true))
{
   gotoAndStop?.(14);
}
if(__eq(gameDriver?.etap , "zero"))
{
   gotoAndStop?.(2);
}
else if(__eq(gameDriver?.etap , "one1"))
{
   gotoAndStop?.(2);
}
else if(__eq(gameDriver?.etap , "one2"))
{
   gotoAndStop?.(2);
}
else if(__eq(gameDriver?.etap , "one3"))
{
   gotoAndStop?.(2);
}
else if(__eq(gameDriver?.etap , "two1"))
{
   gotoAndStop?.(3);
}
else if(__eq(gameDriver?.etap , "two2"))
{
   gotoAndStop?.(4);
}
else if(__eq(gameDriver?.etap , "three1"))
{
   gotoAndStop?.(4);
}
else if(__eq(gameDriver?.etap , "three2") && __eq(_root?.shet , 1))
{
   (_root ?? __sink).shet = 10;
   gotoAndStop?.(6);
}
else if(__eq(gameDriver?.etap , "three2") && __eq(_global?.avir , true))
{
   (_global ?? __sink).avir = false;
   gotoAndStop?.(5);
}
else if(__eq(gameDriver?.etap , "three2"))
{
   gotoAndStop?.(7);
}
else if(__eq(gameDriver?.etap , "four1"))
{
   gotoAndStop?.(7);
}
else if(__eq(gameDriver?.etap , "four2"))
{
   gotoAndStop?.(7);
}
else if(__eq(gameDriver?.etap , "four3"))
{
   gotoAndStop?.(7);
}
else if(__eq(gameDriver?.etap , "five1"))
{
   gotoAndStop?.(7);
}
else if(__eq(gameDriver?.etap , "five2"))
{
   gotoAndStop?.(7);
}
else if(__eq(gameDriver?.etap , "five3"))
{
   gotoAndStop?.(7);
}
else if(__eq(gameDriver?.etap , "six1"))
{
   gotoAndStop?.(7);
}
else if(__eq(gameDriver?.etap , "six2"))
{
   gotoAndStop?.(7);
}
else if(__eq(gameDriver?.etap , "six3"))
{
   gotoAndStop?.(7);
}
else if(__eq(gameDriver?.etap , "six4") && !__eq(_global?.sixcontrol , true))
{
   (_global ?? __sink).sixcontrol = true;
   gotoAndStop?.(8);
}
else if(__eq(gameDriver?.etap , "six4"))
{
   gotoAndStop?.(9);
}
else if(__eq(gameDriver?.etap , "six5"))
{
   gotoAndStop?.(9);
}
else if(__eq(gameDriver?.etap , "seven1"))
{
   gotoAndStop?.(10);
}
else if(__eq(gameDriver?.etap , "final"))
{
   gotoAndStop?.(14);
}
else
{
   gotoAndStop?.(15);
}
`],"2512:4":[`stop?.();
`],"2512:12":[`stop?.();
turkmeny?.gotoAndPlay?.("off");
`],"2512:3":[`stop?.();
prin?.gotoAndPlay?.(1);
(cl ?? __sink).onRelease = function()
{
   (this?._parent ?? __sink)._visible = false;
   this?._parent?.prin?.gotoAndStop?.(1);
   _root?.schema_perehod?.gotoAndPlay?.(45);
};
`],"2512:15":[`stop?.();
`],"2512:2":[`(this ?? __sink)._visible = true;
`,`stop?.();
`],"2512:14":[`stop?.();
`],"2512:5":[`stop?.();
(cl ?? __sink).onRelease = function()
{
   (this?._parent ?? __sink)._visible = false;
   _root?.day2?.();
   _root?.schema_perehod?.gotoAndPlay?.(18);
};
`],"2512:13":[`stop?.();
secr?.gotoAndPlay?.("reconnect");
(cl ?? __sink).onRelease = function()
{
   (this?._parent ?? __sink)._visible = false;
   _root?.schema_perehod?.gotoAndPlay?.(18);
};
`],"1999:318":[`gotoAndPlay?.(301);
`],"788:1":[`(msk ?? __sink).cacheAsBitmap = (tr ?? __sink).cacheAsBitmap = true;
tr?.setMask?.(msk);
`],"788:31":[`stop?.();
`],"743:203":[`_parent?.mon2?.play?.();
`],"743:67":[`_parent?.mon6?.play?.();
`],"743:69":[`_parent?.aura6?.gotoAndPlay?.(1);
`],"743:145":[`_parent?.mon4?.play?.();
_parent?.mon5?.play?.();
`],"743:187":[`_parent?.electro?.play?.();
`],"743:129":[`_parent?.aura4?.gotoAndPlay?.(1);
`],"743:175":[`_parent?.mon1?.play?.();
`],"743:128":[`_parent?.aura5?.gotoAndPlay?.(1);
`],"743:161":[`_parent?.aura1?.gotoAndPlay?.(1);
`],"743:244":[`stop?.();
`],"743:243":[`_parent?.aura2?.gotoAndPlay?.(1);
`],"743:209":[`_parent?.electro2?.play?.();
`],"743:206":[`_parent?.aura1?.gotoAndPlay?.(1);
`],"743:123":[`_parent?.mon3?.play?.();
`],"743:146":[`_parent?.aura3?.gotoAndPlay?.(1);
`],"743:113":[`_parent?.aura6?.gotoAndPlay?.(1);
`],"743:198":[`_parent?.aura2?.gotoAndPlay?.(1);
`],"743:101":[`_parent?.aura3?.gotoAndPlay?.(1);
`],"743:84":[`_parent?.aura4?.gotoAndPlay?.(1);
`],"743:83":[`_parent?.aura5?.gotoAndPlay?.(1);
`]},clips:{"1720:2:2":{load:[`
   (this ?? __sink).useHandCursor = false;
`],release:[`
   a = 0;
`]},"492:2:53":{initialize:[`
   icon = "";
   label = "Button";
   labelPlacement = "right";
   selected = false;
   toggle = false;
   enabled = true;
   visible = true;
   minHeight = 0;
   minWidth = 0;
`]},"442:1:1":{load:[`
   if(!__eq(_global?.ist , true))
   {
      (_global ?? __sink).ist = true;
      xvol = Math?.round?.(this?._x);
      left = this?._x - 72;
      right = this?._x;
      (_global ?? __sink).xvol_g = xvol;
      (_global ?? __sink).left_g = left;
      (_global ?? __sink).right_g = right;
   }
   else
   {
      (this ?? __sink)._x = _global?.xvol_g;
      xvol = _global?.xvol_g;
      left = _global?.left_g;
      right = _global?.right_g;
   }
`],enterFrame:[`
   if(!__eq(_global?.sndcheck , false))
   {
      xvol = Math?.round?.(this?._x);
      (_root ?? __sink).alpha = xvol * 3;
      _root?.mys7?.setVolume?.(_root?.alpha);
      if(xvol > 100)
      {
         xvol = 100;
      }
   }
   else
   {
      _root?.mys7?.setVolume?.(0);
   }
`]},"491:2:1":{initialize:[`
   selected = false;
   toggle = false;
   enabled = true;
   visible = true;
   minHeight = 0;
   minWidth = 0;
`]},"0:28:2":{enterFrame:[`
   if(__eq(_parent?._currentframe , 27))
   {
      removeMovieClip?.(this);
   }
   else if(__eq(_parent?._currentframe , 28))
   {
      this?.swapDepths?.(10);
      trace?.(":");
   }
   else
   {
      removeMovieClip?.(this);
   }
`]},"2508:1:69":{release:[`
   _root?.gotoAndStop?.(52);
`]},"1323:2:8":{load:[`
   (this ?? __sink).useHandCursor = false;
`],release:[`
   (this ?? __sink).a = 1;
`]},"0:30:73":{keyUp:[`
   k = 0;
`],keyDown:[`
   (_root ?? __sink).nom = Key?.getAscii?.();
   if(__eq(k , 0))
   {
      _root?.skeyReg?.();
      k = 1;
   }
`]},"1322:7:1038":{release:[`
   this?._parent?._parent?.gotoAndPlay?.(15);
   this?._parent?.gotoAndStop?.(15);
`]},"1322:9:1038":{release:[`
   this?._parent?._parent?.gotoAndPlay?.(15);
   this?._parent?.gotoAndStop?.(15);
`]},"1322:2:1038":{release:[`
   _root?.schema_perehod?.gotoAndPlay?.(15);
   this?._parent?.gotoAndStop?.(15);
`]},"1322:2:1":{load:[`
   (this ?? __sink).useHandCursor = false;
`],release:[`
   a = 0;
`]},"683:2:13":{load:[`
   (this ?? __sink).useHandCursor = false;
`],release:[`
   a = 0;
`]},"2671:1:11":{release:[`
   getURL?.("http://www.hp.ru/proliant/blades/bladesc3000/seminars/index.html","_blank","POST");
`]},"885:379:516":{release:[`
   (_root ?? __sink).shet = 10;
   _root?.day2Start?.();
   _root?.schema_perehod?.gotoAndPlay?.(15);
   _root?.schema10?.gotoAndStop?.(15);
`]},"890:251:511":{release:[`
   _root?.nextFrame?.();
   this?._parent?._parent?._parent?.gotoAndPlay?.(15);
   this?._parent?.gotoAndStop?.(15);
`]},"1331:2:1":{load:[`
   (this ?? __sink).useHandCursor = false;
`],release:[`
   a = 0;
`]},"2512:7:1038":{release:[`
   this?._parent?._parent?.gotoAndPlay?.(15);
   this?._parent?.gotoAndStop?.(15);
`]},"2512:9:1038":{release:[`
   this?._parent?._parent?.gotoAndPlay?.(15);
   this?._parent?.gotoAndStop?.(15);
`]},"2512:2:1038":{release:[`
   _root?.schema_perehod?.gotoAndPlay?.(15);
   this?._parent?.gotoAndStop?.(15);
`]},"2512:2:1":{load:[`
   (this ?? __sink).useHandCursor = false;
`],release:[`
   a = 0;
`]},"743:244:1":{release:[`
   _root?.day2?.();
   _root?.schema_perehod?.gotoAndPlay?.(15);
   _root?.schema10?.gotoAndStop?.(15);
`]}},buttons:{27:{release:[`
   if(!(_parent?.nom - 1 > _parent?.["s" + h?.[1]]?.n))
   {
      if(!(_parent?.nom < 8))
      {
         (_parent?.al ?? __sink)._visible = true;
      }
      else
      {
         (_parent?.al ?? __sink)._visible = false;
      }
      var h = String?.(this);
      var h = h?.split?.("g");
      if(__eq(hs , 1))
      {
         if(__eq(_parent?.["s" + h?.[1]]?.n + 1 , Number?.(_parent?.nom)))
         {
            hs = 0;
            _parent?.["s" + h?.[1]]?.gotoAndStop?.(1);
            (_parent?.["s" + h?.[1]] ?? __sink).n = "";
            (_parent ?? __sink).nom--;
            (_parent?.al ?? __sink)._visible = false;
            var l = _parent?.m_gas;
            var l = l?.split?.(",");
            i = 0;
            while(i < l?.length)
            {
               if(__eq(l?.[i] , "1"))
               {
                  l?.splice?.(i,1);
                  (_parent ?? __sink).m_gas = l;
               }
               i++;
            }
         }
      }
      else
      {
         _parent?.["s" + h?.[1]]?.gotoAndStop?.(2);
         (_parent?.["s" + h?.[1]] ?? __sink).n = _parent?.nom;
         f = _parent?.["s" + h?.[1]]?.n;
         (_parent ?? __sink).nom++;
         (_parent ?? __sink).m_gas += "1,";
         hs = 1;
      }
   }
`,`
   if(!__eq(_root?.sound_n , 1))
   {
      var my1 = new Sound();
      my1?.attachSound?.("1");
      my1?.setVolume?.(30);
      my1?.start?.();
   }
`]},33:{release:[`
   if(!(_parent?.nom - 1 > _parent?.["s" + h?.[1]]?.n))
   {
      if(!(_parent?.nom < 8))
      {
         (_parent?.al ?? __sink)._visible = true;
      }
      else
      {
         (_parent?.al ?? __sink)._visible = false;
      }
      var h = String?.(this);
      var h = h?.split?.("g");
      if(__eq(hs , 1))
      {
         if(__eq(_parent?.["s" + h?.[1]]?.n + 1 , Number?.(_parent?.nom)))
         {
            hs = 0;
            _parent?.["s" + h?.[1]]?.gotoAndStop?.(1);
            (_parent?.["s" + h?.[1]] ?? __sink).n = "";
            (_parent ?? __sink).nom--;
            (_parent?.al ?? __sink)._visible = false;
            var l = _parent?.m_gas;
            var l = l?.split?.(",");
            i = 0;
            while(i < l?.length)
            {
               if(__eq(l?.[i] , "2"))
               {
                  l?.splice?.(i,1);
                  (_parent ?? __sink).m_gas = l;
               }
               i++;
            }
         }
      }
      else
      {
         _parent?.["s" + h?.[1]]?.gotoAndStop?.(2);
         (_parent?.["s" + h?.[1]] ?? __sink).n = _parent?.nom;
         f = _parent?.["s" + h?.[1]]?.n;
         (_parent ?? __sink).nom++;
         (_parent ?? __sink).m_gas += "2,";
         hs = 1;
      }
      trace?.(_parent?.m_gas);
   }
`,`
   if(!__eq(_root?.sound_n , 1))
   {
      var my_sounds = new Sound();
      my_sounds?.attachSound?.("2");
      my_sounds?.start?.();
   }
`]},37:{release:[`
   if(!__eq(_root?.sound_n , 1))
   {
      var my_sounds = new Sound();
      my_sounds?.attachSound?.("3");
      my_sounds?.start?.();
   }
`,`
   if(!(_parent?.nom - 1 > _parent?.["s" + h?.[1]]?.n))
   {
      if(!(_parent?.nom < 8))
      {
         (_parent?.al ?? __sink)._visible = true;
      }
      else
      {
         (_parent?.al ?? __sink)._visible = false;
      }
      var h = String?.(this);
      var h = h?.split?.("g");
      if(__eq(hs , 1))
      {
         if(__eq(_parent?.["s" + h?.[1]]?.n + 1 , Number?.(_parent?.nom)))
         {
            hs = 0;
            _parent?.["s" + h?.[1]]?.gotoAndStop?.(1);
            (_parent?.["s" + h?.[1]] ?? __sink).n = "";
            (_parent ?? __sink).nom--;
            (_parent?.al ?? __sink)._visible = false;
            var l = _parent?.m_gas;
            var l = l?.split?.(",");
            i = 0;
            while(i < l?.length)
            {
               if(__eq(l?.[i] , "3"))
               {
                  l?.splice?.(i,1);
                  (_parent ?? __sink).m_gas = l;
               }
               i++;
            }
         }
      }
      else
      {
         _parent?.["s" + h?.[1]]?.gotoAndStop?.(2);
         (_parent?.["s" + h?.[1]] ?? __sink).n = _parent?.nom;
         f = _parent?.["s" + h?.[1]]?.n;
         (_parent ?? __sink).nom++;
         (_parent ?? __sink).m_gas += "3,";
         hs = 1;
      }
      trace?.(_parent?.m_gas);
   }
`]},41:{release:[`
   if(!__eq(_root?.sound_n , 1))
   {
      var my_sounds = new Sound();
      my_sounds?.attachSound?.("4");
      my_sounds?.start?.();
   }
`,`
   if(!(_parent?.nom - 1 > _parent?.["s" + h?.[1]]?.n))
   {
      if(!(_parent?.nom < 8))
      {
         (_parent?.al ?? __sink)._visible = true;
      }
      else
      {
         (_parent?.al ?? __sink)._visible = false;
      }
      var h = String?.(this);
      var h = h?.split?.("g");
      if(__eq(hs , 1))
      {
         if(__eq(_parent?.["s" + h?.[1]]?.n + 1 , Number?.(_parent?.nom)))
         {
            hs = 0;
            _parent?.["s" + h?.[1]]?.gotoAndStop?.(1);
            (_parent?.["s" + h?.[1]] ?? __sink).n = "";
            (_parent ?? __sink).nom--;
            (_parent?.al ?? __sink)._visible = false;
            var l = _parent?.m_gas;
            var l = l?.split?.(",");
            i = 0;
            while(i < l?.length)
            {
               if(__eq(l?.[i] , "4"))
               {
                  l?.splice?.(i,1);
                  (_parent ?? __sink).m_gas = l;
               }
               i++;
            }
         }
      }
      else
      {
         _parent?.["s" + h?.[1]]?.gotoAndStop?.(2);
         (_parent?.["s" + h?.[1]] ?? __sink).n = _parent?.nom;
         f = _parent?.["s" + h?.[1]]?.n;
         (_parent ?? __sink).nom++;
         (_parent ?? __sink).m_gas += "4,";
         hs = 1;
      }
      trace?.(_parent?.m_gas);
   }
`]},45:{release:[`
   if(!__eq(_root?.sound_n , 1))
   {
      var my_sounds = new Sound();
      my_sounds?.attachSound?.("5");
      my_sounds?.start?.();
   }
`,`
   if(!(_parent?.nom - 1 > _parent?.["s" + h?.[1]]?.n))
   {
      if(!(_parent?.nom < 8))
      {
         (_parent?.al ?? __sink)._visible = true;
      }
      else
      {
         (_parent?.al ?? __sink)._visible = false;
      }
      var h = String?.(this);
      var h = h?.split?.("g");
      if(__eq(hs , 1))
      {
         if(__eq(_parent?.["s" + h?.[1]]?.n + 1 , Number?.(_parent?.nom)))
         {
            hs = 0;
            _parent?.["s" + h?.[1]]?.gotoAndStop?.(1);
            (_parent?.["s" + h?.[1]] ?? __sink).n = "";
            (_parent ?? __sink).nom--;
            (_parent?.al ?? __sink)._visible = false;
            var l = _parent?.m_gas;
            var l = l?.split?.(",");
            i = 0;
            while(i < l?.length)
            {
               if(__eq(l?.[i] , "5"))
               {
                  l?.splice?.(i,1);
                  (_parent ?? __sink).m_gas = l;
               }
               i++;
            }
         }
      }
      else
      {
         _parent?.["s" + h?.[1]]?.gotoAndStop?.(2);
         (_parent?.["s" + h?.[1]] ?? __sink).n = _parent?.nom;
         f = _parent?.["s" + h?.[1]]?.n;
         (_parent ?? __sink).nom++;
         (_parent ?? __sink).m_gas += "5,";
         hs = 1;
      }
      trace?.(_parent?.m_gas);
   }
`]},49:{release:[`
   if(!__eq(_root?.sound_n , 1))
   {
      var my_sounds = new Sound();
      my_sounds?.attachSound?.("6");
      my_sounds?.start?.();
   }
`,`
   if(!(_parent?.nom - 1 > _parent?.["s" + h?.[1]]?.n))
   {
      if(!(_parent?.nom < 8))
      {
         (_parent?.al ?? __sink)._visible = true;
      }
      else
      {
         (_parent?.al ?? __sink)._visible = false;
      }
      var h = String?.(this);
      var h = h?.split?.("g");
      if(__eq(hs , 1))
      {
         if(__eq(_parent?.["s" + h?.[1]]?.n + 1 , Number?.(_parent?.nom)))
         {
            hs = 0;
            _parent?.["s" + h?.[1]]?.gotoAndStop?.(1);
            (_parent?.["s" + h?.[1]] ?? __sink).n = "";
            (_parent ?? __sink).nom--;
            (_parent?.al ?? __sink)._visible = false;
            var l = _parent?.m_gas;
            var l = l?.split?.(",");
            i = 0;
            while(i < l?.length)
            {
               if(__eq(l?.[i] , "6"))
               {
                  l?.splice?.(i,1);
                  (_parent ?? __sink).m_gas = l;
               }
               i++;
            }
         }
      }
      else
      {
         _parent?.["s" + h?.[1]]?.gotoAndStop?.(2);
         (_parent?.["s" + h?.[1]] ?? __sink).n = _parent?.nom;
         f = _parent?.["s" + h?.[1]]?.n;
         (_parent ?? __sink).nom++;
         (_parent ?? __sink).m_gas += "6,";
         hs = 1;
      }
      trace?.(_parent?.m_gas);
   }
`]},53:{release:[`
   if(!__eq(_root?.sound_n , 1))
   {
      var my_sounds = new Sound();
      my_sounds?.attachSound?.("7");
      my_sounds?.start?.();
   }
`,`
   if(!(_parent?.nom - 1 > _parent?.["s" + h?.[1]]?.n))
   {
      if(!(_parent?.nom < 8))
      {
         (_parent?.al ?? __sink)._visible = true;
      }
      else
      {
         (_parent?.al ?? __sink)._visible = false;
      }
      var h = String?.(this);
      var h = h?.split?.("g");
      if(__eq(hs , 1))
      {
         if(__eq(_parent?.["s" + h?.[1]]?.n + 1 , Number?.(_parent?.nom)))
         {
            hs = 0;
            _parent?.["s" + h?.[1]]?.gotoAndStop?.(1);
            (_parent?.["s" + h?.[1]] ?? __sink).n = "";
            (_parent ?? __sink).nom--;
            var l = _parent?.m_gas;
            (_parent?.al ?? __sink)._visible = false;
            var l = l?.split?.(",");
            i = 0;
            while(i < l?.length)
            {
               if(__eq(l?.[i] , "7"))
               {
                  l?.splice?.(i,1);
                  (_parent ?? __sink).m_gas = l;
               }
               i++;
            }
         }
      }
      else
      {
         _parent?.["s" + h?.[1]]?.gotoAndStop?.(2);
         (_parent?.["s" + h?.[1]] ?? __sink).n = _parent?.nom;
         f = _parent?.["s" + h?.[1]]?.n;
         (_parent ?? __sink).nom++;
         (_parent ?? __sink).m_gas += "7,";
         hs = 1;
      }
      trace?.(_parent?.m_gas);
   }
`]},57:{release:[`
   if(!__eq(_root?.sound_n , 1))
   {
      var my_sounds = new Sound();
      my_sounds?.attachSound?.("8");
      my_sounds?.start?.();
   }
`,`
   if(!(_parent?.nom - 1 > _parent?.["s" + h?.[1]]?.n))
   {
      if(!(_parent?.nom < 8))
      {
         (_parent?.al ?? __sink)._visible = true;
      }
      else
      {
         (_parent?.al ?? __sink)._visible = false;
      }
      var h = String?.(this);
      var h = h?.split?.("g");
      if(__eq(hs , 1))
      {
         if(__eq(_parent?.["s" + h?.[1]]?.n + 1 , Number?.(_parent?.nom)))
         {
            hs = 0;
            _parent?.["s" + h?.[1]]?.gotoAndStop?.(1);
            (_parent?.["s" + h?.[1]] ?? __sink).n = "";
            (_parent ?? __sink).nom--;
            (_parent?.al ?? __sink)._visible = false;
            var l = _parent?.m_gas;
            var l = l?.split?.(",");
            i = 0;
            while(i < l?.length)
            {
               if(__eq(l?.[i] , "8"))
               {
                  l?.splice?.(i,1);
                  (_parent ?? __sink).m_gas = l;
               }
               i++;
            }
         }
      }
      else
      {
         _parent?.["s" + h?.[1]]?.gotoAndStop?.(2);
         (_parent?.["s" + h?.[1]] ?? __sink).n = _parent?.nom;
         f = _parent?.["s" + h?.[1]]?.n;
         (_parent ?? __sink).nom++;
         (_parent ?? __sink).m_gas += "8,";
         hs = 1;
      }
      trace?.(_parent?.m_gas);
   }
`]},440:{release:[`
   stopDrag?.();
`],releaseOutside:[`
   stopDrag?.();
`],press:[`
   startDrag?.(this,1,left,top,right,bottom);
`]},481:{'keyPress "<Tab>"':[`
   this?.tabHandler?.();
`]},567:{release:[`
   (_global ?? __sink).sndcheck = false;
   gotoAndStop?.(2);
`]},568:{release:[`
   (_global ?? __sink).sndcheck = true;
   gotoAndStop?.(1);
`]},585:{release:[`
   gotoAndPlay?.(4);
`]},604:{release:[`
   if(__eq(nom , 9))
   {
      trace?.(m_gas);
      if(__eq(m_gas , "4,3,1,5,6,2,8,7,") || __eq(m_gas , "1,2,4,5,6,3,8,7,"))
      {
         gotoAndStop?.(29);
      }
      else
      {
         gotoAndStop?.(28);
      }
   }
`]},631:{release:[`
   _root?.prevFrame?.();
`]},635:{release:[`
   _root?.delChick?.();
   (_root?.perehods ?? __sink)._visible = true;
   _global?.zvon?.stop?.();
   _root?.perehods?.gotoAndPlay?.(2);
`]},1043:{release:[`
   play?.();
`]},1324:{release:[`
   play?.();
   (_root?.stikers ?? __sink)._visible = false;
`]},1410:{release:[`
   _parent?.play?.();
`],rollOver:[`
   gotoAndStop?.(30);
`],rollOut:[`
   gotoAndPlay?.(1);
`]},1417:{release:[`
   _parent?.play?.();
`],rollOver:[`
   gotoAndStop?.(30);
`],rollOut:[`
   gotoAndPlay?.(1);
`]},1698:{release:[`
   play?.();
`]},1741:{release:[`
   _parent?.play?.();
`],rollOver:[`
   gotoAndStop?.(30);
`],rollOut:[`
   gotoAndPlay?.(1);
`]},2356:{release:[`
   _parent?.play?.();
`],rollOver:[`
   gotoAndStop?.(30);
`],rollOut:[`
   gotoAndPlay?.(1);
`]},2357:{release:[`
   _parent?.play?.();
`],rollOver:[`
   gotoAndStop?.(30);
`],rollOut:[`
   gotoAndPlay?.(1);
`]},2436:{release:[`
   _parent?.play?.();
`],rollOver:[`
   gotoAndStop?.(30);
`],rollOut:[`
   gotoAndPlay?.(1);
`]},2437:{release:[`
   _parent?.play?.();
`],rollOver:[`
   gotoAndStop?.(30);
`],rollOut:[`
   gotoAndPlay?.(1);
`]},2483:{release:[`
   _parent?.play?.();
`],rollOver:[`
   gotoAndStop?.(30);
`],rollOut:[`
   gotoAndPlay?.(1);
`]},2509:{release:[`
   play?.();
`]}}},Ke=`class gameDriver
{



   static nowLevel = 1;
   static etap = "zero";
   constructor()
   {
   }
   static endOfLevel(levnum)
   {
      var _loc5_;
      var _loc6_;
      if(__eq(levnum , 1))
      {
         _root?.gotoAndStop?.(31);
         _root?.blok?.gotoAndStop?.(1);
         _root?.blok?.ko?.gotoAndPlay?.(1);
         (gameDriver ?? __sink).etap = "one2";
      }
      else if(__eq(levnum , 2))
      {
         (gameDriver ?? __sink).etap = "two2";
         _root?.blok?.gotoAndStop?.(1);
         _root?.blok?.ko?.gotoAndPlay?.(1);
         (_global?.phone ?? __sink).nowplay = 60;
         _loc5_ = _root?.createEmptyMovieClip?.("timer",_root?.getNextHighestDepth?.());
         (_loc5_ ?? __sink).it = 0;
         (_loc5_ ?? __sink).onEnterFrame = function()
         {
            (this ?? __sink).it++;
            if(this?.it > 200)
            {
               _root?.nextFrame?.();
               delete this?.onEnterFrame;
               this?.removeMovieClip?.();
            }
         };
      }
      else if(__eq(levnum , 3))
      {
         (gameDriver ?? __sink).etap = "three2";
         (_global ?? __sink).avir = true;
         _root?.createEmptyMovieClip?.("nzv",_root?.getNextHighestDepth?.());
         _loc6_ = new Sound(_root?.nzv);
         _loc6_?.attachSound?.("zvuk_new_zadan");
         _loc6_?.start?.();
         (_root?.schema_perehod ?? __sink)._visible = true;
         _root?.schema_perehod?.gotoAndPlay?.(2);
      }
      else if(__eq(levnum , 4))
      {
         (gameDriver ?? __sink).etap = "four2";
         (_global?.nowPhone ?? __sink)._visible = false;
         (_global?.nowPhone ?? __sink)._y -= 100;
         _root?.gotoAndStop?.(36);
         _root?.blok?.gotoAndStop?.(1);
         _root?.blok?.ko?.gotoAndPlay?.(1);
      }
      else if(__eq(levnum , 5))
      {
         (gameDriver ?? __sink).etap = "five2";
         _root?.gotoAndStop?.(38);
         _root?.blok?.gotoAndStop?.(1);
         _root?.blok?.ko?.gotoAndPlay?.(1);
      }
      else if(__eq(levnum , 6))
      {
         (gameDriver ?? __sink).etap = "six2";
         (_global?.gteln ?? __sink)._visible = false;
         (_global?.gteln ?? __sink)._y = -5000;
         _root?.gotoAndStop?.(40);
      }
      (gameDriver ?? __sink).nowLevel = levnum + 1;
      (Console ?? __sink).level = gameDriver?.nowLevel;
   }
}

class Command
{


   constructor(nm, ar)
   {
      if(!__eq(nm , undefined))
      {
         (this ?? __sink).name = nm;
      }
      if(!__eq(ar , undefined))
      {
         (this ?? __sink).args = ar;
      }
   }
   initCommandFromString(str)
   {
      var _loc3_ = str?.split?.(" ");
      (this ?? __sink).args = new Array();
      var _loc2_;
      if(_loc3_?.length > 0)
      {
         (this ?? __sink).name = _loc3_?.[0];
         if(_loc3_?.length > 1)
         {
            _loc2_ = 1;
            while(_loc2_ < _loc3_?.length)
            {
               this?.args?.push?.(_loc3_?.[_loc2_]);
               _loc2_ = _loc2_ + 1;
            }
         }
         return true;
      }
      return false;
   }
}

class ConsoleCommands
{
   static commands;
   constructor()
   {
      ConsoleCommands?.init?.();
   }
   static init()
   {
      var _loc1_ = new Object();
      (_loc1_ ?? __sink).number = 1;
      (_loc1_ ?? __sink).name = "man";
      (_loc1_ ?? __sink).isMan = true;
      ConsoleCommands?.commands?.push?.(_loc1_);
      _loc1_ = new Object();
      (_loc1_ ?? __sink).number = 2;
      (_loc1_ ?? __sink).name = "ping";
      (_loc1_ ?? __sink).isMan = true;
      ConsoleCommands?.commands?.push?.(_loc1_);
      _loc1_ = new Object();
      (_loc1_ ?? __sink).number = 3;
      (_loc1_ ?? __sink).name = "ifconfig";
      (_loc1_ ?? __sink).isMan = true;
      ConsoleCommands?.commands?.push?.(_loc1_);
      _loc1_ = new Object();
      (_loc1_ ?? __sink).number = 4;
      (_loc1_ ?? __sink).name = "ls";
      (_loc1_ ?? __sink).isMan = true;
      ConsoleCommands?.commands?.push?.(_loc1_);
      _loc1_ = new Object();
      (_loc1_ ?? __sink).number = 5;
      (_loc1_ ?? __sink).name = "sudo";
      (_loc1_ ?? __sink).isMan = true;
      ConsoleCommands?.commands?.push?.(_loc1_);
      _loc1_ = new Object();
      (_loc1_ ?? __sink).number = 6;
      (_loc1_ ?? __sink).name = "su";
      (_loc1_ ?? __sink).isMan = true;
      ConsoleCommands?.commands?.push?.(_loc1_);
      _loc1_ = new Object();
      (_loc1_ ?? __sink).number = 7;
      (_loc1_ ?? __sink).name = "chmod";
      (_loc1_ ?? __sink).isMan = true;
      ConsoleCommands?.commands?.push?.(_loc1_);
      _loc1_ = new Object();
      (_loc1_ ?? __sink).number = 8;
      (_loc1_ ?? __sink).name = "grep";
      (_loc1_ ?? __sink).isMan = true;
      ConsoleCommands?.commands?.push?.(_loc1_);
      _loc1_ = new Object();
      (_loc1_ ?? __sink).number = 9;
      (_loc1_ ?? __sink).name = "ps";
      (_loc1_ ?? __sink).isMan = true;
      ConsoleCommands?.commands?.push?.(_loc1_);
      _loc1_ = new Object();
      (_loc1_ ?? __sink).number = 10;
      (_loc1_ ?? __sink).name = "route";
      (_loc1_ ?? __sink).isMan = true;
      ConsoleCommands?.commands?.push?.(_loc1_);
      _loc1_ = new Object();
      (_loc1_ ?? __sink).number = 11;
      (_loc1_ ?? __sink).name = "telnet";
      (_loc1_ ?? __sink).isMan = true;
      ConsoleCommands?.commands?.push?.(_loc1_);
      _loc1_ = new Object();
      (_loc1_ ?? __sink).number = 12;
      (_loc1_ ?? __sink).name = "ssh";
      (_loc1_ ?? __sink).isMan = true;
      ConsoleCommands?.commands?.push?.(_loc1_);
      _loc1_ = new Object();
      (_loc1_ ?? __sink).number = 13;
      (_loc1_ ?? __sink).name = "cd";
      (_loc1_ ?? __sink).isMan = false;
      ConsoleCommands?.commands?.push?.(_loc1_);
      _loc1_ = new Object();
      (_loc1_ ?? __sink).number = 14;
      (_loc1_ ?? __sink).name = "apachectl";
      (_loc1_ ?? __sink).isMan = false;
      ConsoleCommands?.commands?.push?.(_loc1_);
      _loc1_ = new Object();
      (_loc1_ ?? __sink).number = 15;
      (_loc1_ ?? __sink).name = "list";
      (_loc1_ ?? __sink).isMan = false;
      ConsoleCommands?.commands?.push?.(_loc1_);
      _loc1_ = new Object();
      (_loc1_ ?? __sink).number = 16;
      (_loc1_ ?? __sink).name = "clear";
      (_loc1_ ?? __sink).isMan = false;
      ConsoleCommands?.commands?.push?.(_loc1_);
      _loc1_ = new Object();
      (_loc1_ ?? __sink).number = 17;
      (_loc1_ ?? __sink).name = "restart";
      (_loc1_ ?? __sink).isMan = false;
      ConsoleCommands?.commands?.push?.(_loc1_);
   }
   static addCommand(num, nm, isM)
   {
      var _loc1_ = new Object();
      (_loc1_ ?? __sink).number = num;
      (_loc1_ ?? __sink).name = nm;
      (_loc1_ ?? __sink).isMan = isM;
      ConsoleCommands?.commands?.push?.(_loc1_);
   }
}

class commandProcessor
{

   constructor(cons)
   {
      (this ?? __sink).console = cons;
   }
   doStringCommand(str)
   {
      var _loc2_ = new Command();
      if(_loc2_?.initCommandFromString?.(str))
      {
         this?.doCommand?.(_loc2_);
      }
   }
   doCommand(com)
   {
      var _loc4_;
      var _loc3_;
      var _loc5_;
      if(__eq(com?.name , "man"))
      {
         if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
         {
            this?.console?.setSystemAnswer?.("What manual page do you want?");
            this?.console?.closeRow?.();
         }
         else if(__eq(com?.args?.[0] , "man"))
         {
            _loc4_ = "NAME\\rman - an interface to the on-line reference manuals\\r\\rDESCRIPTION\\rman is the system’s manual pager. Each page argument given to man is normally  the name  of  a  program, utility or function.  The manual page associated with each of these arguments is then found and displayed. A section, if  provided,  will  direct man to look only in that section of the manual.  The default action is to search in all of the available sections, following a predefined order and to show  only  the first page found, even if page exists in several sections.\\r\\rman | man\\rWhat manual page do you want?";
            this?.console?.setSystemAnswerMan?.(_loc4_);
         }
         else if(__eq(com?.args?.[0] , "ping"))
         {
            _loc4_ = "NAME\\rping, - send ICMP ECHO_REQUEST to network hosts\\rSYNOPSIS\\rping destination\\rDESCRIPTION\\rping uses the ICMP protocol’s mandatory ECHO_REQUEST datagram to elicitan  ICMP  ECHO_RESPONSE from a host or gateway.  ECHO_REQUEST datagrams (‘‘pings’’) have an IP and ICMP header, followed by  a  struct  timeval and  then  an  arbitrary  number  of ‘‘pad’’ bytes used to fill out the packet.";
            this?.console?.setSystemAnswerMan?.(_loc4_);
         }
         else if(__eq(com?.args?.[0] , "ifconfig"))
         {
            _loc4_ = "NAME\\rifconfig - configure a network interface\\r\\rSYNOPSIS\\rifconfig [interface]\\r\\rifconfig interface options | address ...\\r\\rDESCRIPTION\\rIfconfig  is  used to configure the kernel-resident network interfaces. It is used at boot time to set up interfaces as necessary.  After that, it  is  usually  only  needed  when  debugging or when system tuning is needed.\\r\\rIf no arguments are given, ifconfig displays the  status  of  the  currently  active interfaces.  If a single interface argument is given, it displays the status of the given interface only; if a single  -a  argument  is  given,  it  displays the status of all interfaces, even those that are down.  Otherwise, it configures an interface.\\r\\rOPTIONS\\r-a     display  all  interfaces  which are currently available, even if\\rdown\\r\\rinterface\\rThe name of the interface.  This is usually a driver  name  followed  by a unit number, for example eth0 for the first Ethernet interface. If your kernel supports  alias  interfaces,  you  can specify  them  with  eth0:0 for the first alias of eth0. You can use them to assign a second address. To delete an  alias  interface use ifconfig eth0:0 down aliases are deleted, if you delete the first (primary).\\r\\rup     This flag causes the interface to be activated.  It  is  implicitly specified if an address is assigned to the interface.\\r\\rdown   This  flag causes the driver for this interface to be shut down.";
            this?.console?.setSystemAnswerMan?.(_loc4_);
         }
         else if(__eq(com?.args?.[0] , "ls"))
         {
            _loc4_ = "NAME\\rls - list directory contents\\r\\rSYNOPSIS\\rls\\r\\rDESCRIPTION\\rList  information about the FILEs (the current directory by default).\\r";
            this?.console?.setSystemAnswerMan?.(_loc4_);
         }
         else if(__eq(com?.args?.[0] , "sudo"))
         {
            _loc4_ = "NAME\\rsudo, sudoedit - execute a command as another user\\r\\rSYNOPSIS\\rsudo command\\r\\rDESCRIPTION\\r sudo allows a permitted user to execute a command as the superuser or another user, as specified in the sudoers file.  The real and effective uid and gid are set to match those of the target user as specified in the passwd file and the group vector is initialized based on the group file (unless the -P option was specified).  If the invoking user is root or if the target user is the same as the invoking user, no password is required.  Otherwise, sudo requires that users authenticate themselves with a password by default (NOTE: in the default configuration this is the user’s password, not the root password).  Once a user has been authenticated, a timestamp is updated and the user may then use sudo without a password for a short period of time (15 minutes unless overridden in sudoers).";
            this?.console?.setSystemAnswerMan?.(_loc4_);
         }
         else if(__eq(com?.args?.[0] , "su"))
         {
            _loc4_ = "NAME\\rsu - Change user ID or become super-user\\r\\rSYNOPSIS\\rsu [OPTS] [-] [username [ARGS]]\\r\\rDESCRIPTION\\rsu  is  used  to  become  another user during a login session.  Invoked without a username, su  defaults  to  becoming  the  super  user.   The optional  argument  - may be used to provide an environment similiar to what the user would expect had the user logged in directly.\\r\\rThe user will be prompted for  a  password,  if  appropriate.   Invalid passwords  will produce an error message.  All attempts, both valid and invalid, are logged to detect abuses of the system.";
            this?.console?.setSystemAnswerMan?.(_loc4_);
         }
         else if(__eq(com?.args?.[0] , "chmod"))
         {
            _loc4_ = "NAME\\rchmod - change file access permissions\\r\\r\\rSYNOPSIS\\rchmod [OPTION]... MODE[,MODE]... FILE...\\rchmod [OPTION]... OCTAL-MODE FILE...\\rchmod [OPTION]... --reference=RFILE FILE...\\r\\rDESCRIPTION\\rThis manual page documents the GNU version of chmod. chmod changes the permissions of each given file according to mode, which is an octal number representing the bit pattern for the new permissions.\\r\\rOPTIONS\\rChange the mode of each FILE to MODE.\\r-R, --recursive\\rchange files and directories recursively\\r\\rEXAMPLE\\rchmod -R 444 /var/object";
            this?.console?.setSystemAnswerMan?.(_loc4_);
         }
         else if(__eq(com?.args?.[0] , "grep"))
         {
            _loc4_ = "NAME\\rgrep - print lines matching a pattern\\r\\rSYNOPSIS\\rgrep PATTERN [FILE...]\\r\\rDESCRIPTION\\rgrep  searches  the  named input FILEs (or standard input if no files are named, or the file name - is given) for lines containing a match to the  given  PATTERN.   By default, grep prints the matching lines.";
            this?.console?.setSystemAnswerMan?.(_loc4_);
         }
         else if(__eq(com?.args?.[0] , "ps"))
         {
            _loc4_ = "NAME\\rps - report a snapshot of the current processes.\\r\\rSYNOPSIS\\rps [options]\\r\\rDESCRIPTION\\rps displays information about a selection of the active processes.\\r\\rEXAMPLES\\rTo see every process on the system using standard syntax:\\rps -e";
            this?.console?.setSystemAnswerMan?.(_loc4_);
         }
         else if(__eq(com?.args?.[0] , "route"))
         {
            _loc4_ = "NAME\\rroute - show / manipulate the IP routing table\\r\\rSYNOPSIS\\rroute add  [-net] target [netmask Nm] [gw Gw]\\r\\rDESCRIPTION\\rRoute  manipulates  the  kernel’s  IP routing tables.  Its primary use is to set up static routes to specific hosts or networks via an interface after it has been configured with the ifconfig(8) program.\\r\\rWhen  the  add or del options are used, route modifies the routing tables.  Without these options, route displays the current contents of the routing tables.\\r\\rOPTIONS\\radd    add a new route.\\r\\rtarget the destination network or host. You can provide IP addresses in dotted decimal or host/network names.\\r\\r-net   the target is a network.\\r\\rgw GW  route packets via a gateway.  NOTE: The specified gateway must be  reachable first.  This  usually  means  that  you have to set up a static route to the gateway beforehand. If  you  specify  the  address  of  one  of  your  local interfaces, it will be used to decide about the interface to which the packets should be routed to. This is a BSDism compatibility hack.\\r\\rEXAMPLES\\r\\rroute add default gw 172.16.0.1\\radds a default route (which will be used if no other  route  matches).   All packets  using  this  route will be gatewayed through \\"mango-gw\\". The device which will actually be used for that route  depends  on  how  we  can  reach\\r\\"mango-gw\\" - the static route to \\"mango-gw\\" will have to be set up before.";
            this?.console?.setSystemAnswerMan?.(_loc4_);
         }
         else if(__eq(com?.args?.[0] , "telnet"))
         {
            _loc4_ = "NAME\\rtelnet - user interface to the TELNET protocol\\r\\r\\rSYNOPSIS\\rtelnet host\\r\\rDESCRIPTION\\rThe telnet command is used for interactive communication with another host using the TELNET protocol. It begins in command mode, where it prints a telnet prompt (\\"telnet>\\"). If telnet is invoked with a host argument, it performs an open command implicitly; see the description below.";
            this?.console?.setSystemAnswerMan?.(_loc4_);
         }
         else if(__eq(com?.args?.[0] , "ssh"))
         {
            _loc4_ = "NAME\\rssh - OpenSSH SSH client (remote login program)\\r\\rSYNOPSIS\\rssh [-l login_name] host\\r\\rDESCRIPTION\\rssh (SSH client) is a program for logging into a remote machine and for executing commands on a remote machine.  It is intended to replace rlogin and rsh, and provide secure encrypted communications between two untrusted hosts over an insecure network. X11 connections and arbitrary TCP ports can also be forwarded over the secure channel.\\r\\rssh connects and logs into the specified hostname (with optional user name).  The user must prove his/her identity to the remote machine using one of several methods depending on the protocol version used (see below).";
            this?.console?.setSystemAnswerMan?.(_loc4_);
         }
         else
         {
            this?.console?.setSystemAnswer?.("No manual entry for " + com?.args?.[0]);
            this?.console?.closeRow?.();
         }
      }
      else if(__eq(com?.name , "vi"))
      {
         if(__eq(com?.args?.[0] , "INFO"))
         {
            this?.console?.setSystemAnswer?.("This console was created by random()");
            this?.console?.closeRow?.();
         }
         else
         {
            this?.console?.setSystemAnswer?.("-bash: " + com?.name + ": command not found");
            this?.console?.closeRow?.();
         }
      }
      else if(__eq(com?.name , "exit"))
      {
         _loc3_ = "localhost";
         if(__eq(Console?.levelNowServer , "webserv"))
         {
            _loc3_ = "192.168.0.21";
            this?.console?.setSystemAnswer?.("logout\\rConnection to 192.168.0.21 closed.");
            this?.console?.changeServer?.("admin");
            this?.console?.closeRow?.();
         }
         else if(__eq(Console?.levelNowServer , "serv1"))
         {
            _loc3_ = "192.168.100.1";
            this?.console?.setSystemAnswer?.("logout\\rConnection to 192.168.100.1 closed.");
            this?.console?.changeServer?.("admin");
            this?.console?.closeRow?.();
         }
         else
         {
            this?.console?.setSystemAnswer?.("-bash: " + com?.name + ": command not found");
            this?.console?.closeRow?.();
         }
      }
      else if(__eq(com?.name , "apachectl") || __eq(com?.name , "ping") || __eq(com?.name , "ifconfig") || __eq(com?.name , "ls") || __eq(com?.name , "sudo") || __eq(com?.name , "su") || __eq(com?.name , "chmod") || __eq(com?.name , "grep") || __eq(com?.name , "ps") || __eq(com?.name , "route") || __eq(com?.name , "telnet") || __eq(com?.name , "ssh"))
      {
         if(!(gameDriver?.nowLevel < 1) && !(gameDriver?.nowLevel > 2))
         {
            _loc5_ = new levelCommands(this?.console,com);
         }
         else if(!(gameDriver?.nowLevel < 3) && !(gameDriver?.nowLevel > 4))
         {
            _loc5_ = new levelCommands2(this?.console,com);
         }
         else
         {
            _loc5_ = new levelCommands3(this?.console,com);
         }
      }
      else if(__eq(com?.name , ""))
      {
         this?.console?.closeRow?.();
      }
      else
      {
         this?.console?.setSystemAnswer?.("-bash: " + com?.name + ": command not found");
         this?.console?.closeRow?.();
      }
   }
}

class keybordProcessor
{







   static TYPE = "TYPE";
   static IDLE = "IDLE";
   static QUESTION = "QUESTION";
   static SU = "SU";
   static LOGIN = "LOGIN";
   static PASSWORD = "PASSWORD";
   static PRINTER = "PRINTER";
   static MAN = "MAN";
   constructor(cons)
   {
      (this ?? __sink).behavior = keybordProcessor?.TYPE;
      (this ?? __sink).answer = false;
      (this ?? __sink).console = cons;
      (this ?? __sink).nowCommand = 0;
      (this ?? __sink).commandList = new Array();
      (this ?? __sink).myListener = new Object();
      (this?.myListener ?? __sink).par = this;
      (this?.myListener ?? __sink).onKeyDown = function()
      {
         if(!__eq(_global?.consEnabled , false))
         {
            if(!__eq(this?.par?.behavior , keybordProcessor?.MAN))
            {
               if(__eq(Key?.getCode?.() , 13))
               {
                  if(__eq(this?.par?.behavior , keybordProcessor?.TYPE))
                  {
                     (this?.par ?? __sink).nowCommand = this?.par?.commandList?.length;
                     this?.par?.onEnterCommand?.();
                  }
                  else if(__eq(this?.par?.behavior , keybordProcessor?.QUESTION))
                  {
                     this?.par?.onEnterAnswer?.();
                  }
                  else if(__eq(this?.par?.behavior , keybordProcessor?.SU))
                  {
                     this?.par?.onEnterSu?.();
                  }
                  else if(__eq(this?.par?.behavior , keybordProcessor?.LOGIN))
                  {
                     this?.par?.onEnterLogin?.();
                  }
                  else if(__eq(this?.par?.behavior , keybordProcessor?.PASSWORD))
                  {
                     this?.par?.onEnterPassword?.();
                  }
                  else if(__eq(this?.par?.behavior , keybordProcessor?.PRINTER))
                  {
                     this?.par?.onEnterPrinter?.();
                  }
               }
               else if(__eq(Key?.getCode?.() , 46))
               {
                  if(__eq(this?.par?.behavior , keybordProcessor?.TYPE))
                  {
                     (this?.par ?? __sink).nowCommand = this?.par?.commandList?.length;
                     this?.par?.onEnterDelete?.();
                  }
                  else if(__eq(this?.par?.behavior , keybordProcessor?.QUESTION))
                  {
                     this?.par?.onEnterDeleteAnswer?.();
                  }
                  else if(__eq(this?.par?.behavior , keybordProcessor?.PRINTER))
                  {
                     this?.par?.onEnterDeleteAnswer?.();
                  }
               }
               else if(__eq(Key?.getCode?.() , 8))
               {
                  if(__eq(this?.par?.behavior , keybordProcessor?.TYPE))
                  {
                     (this?.par ?? __sink).nowCommand = this?.par?.commandList?.length;
                     this?.par?.onEnterBackspace?.();
                  }
                  else if(__eq(this?.par?.behavior , keybordProcessor?.QUESTION))
                  {
                     this?.par?.onEnterDeleteAnswer?.();
                  }
                  else if(__eq(this?.par?.behavior , keybordProcessor?.PRINTER))
                  {
                     this?.par?.onEnterDeleteAnswer?.();
                  }
               }
               else if(__eq(Key?.getCode?.() , 37))
               {
                  if(__eq(this?.par?.behavior , keybordProcessor?.TYPE))
                  {
                     (this?.par ?? __sink).nowCommand = this?.par?.commandList?.length;
                     this?.par?.onEnterLeft?.();
                  }
               }
               else if(__eq(Key?.getCode?.() , 39))
               {
                  if(__eq(this?.par?.behavior , keybordProcessor?.TYPE))
                  {
                     (this?.par ?? __sink).nowCommand = this?.par?.commandList?.length;
                     this?.par?.onEnterRight?.();
                  }
               }
               else if(__eq(Key?.getCode?.() , 38))
               {
                  if(__eq(this?.par?.behavior , keybordProcessor?.TYPE))
                  {
                     if(this?.par?.nowCommand > 0)
                     {
                        (this?.par ?? __sink).nowCommand--;
                     }
                     this?.par?.onEnterUp?.();
                  }
               }
               else if(__eq(Key?.getCode?.() , 40))
               {
                  if(__eq(this?.par?.behavior , keybordProcessor?.TYPE))
                  {
                     if(this?.par?.nowCommand < this?.par?.commandList?.length - 1)
                     {
                        (this?.par ?? __sink).nowCommand++;
                     }
                     this?.par?.onEnterDown?.();
                  }
               }
               else if(__eq(Key?.getCode?.() , 9))
               {
                  (this?.par ?? __sink).answer = false;
                  this?.par?.onEnterTab?.();
               }
               else if(!__eq(Key?.getCode?.() , 27))
               {
                  if(__eq(this?.par?.behavior , keybordProcessor?.TYPE))
                  {
                     (this?.par ?? __sink).nowCommand = this?.par?.commandList?.length;
                     if(!__eq(Key?.getAscii?.() , undefined) && !__eq(chr?.(Key?.getAscii?.()) , ""))
                     {
                        this?.par?.onEnterLetter?.(chr?.(Key?.getAscii?.()));
                     }
                  }
                  else if(__eq(this?.par?.behavior , keybordProcessor?.LOGIN))
                  {
                     if(!__eq(Key?.getAscii?.() , undefined) && !__eq(chr?.(Key?.getAscii?.()) , ""))
                     {
                        this?.par?.onEnterLoginLetter?.(chr?.(Key?.getAscii?.()));
                     }
                  }
                  else if(__eq(this?.par?.behavior , keybordProcessor?.QUESTION))
                  {
                     if(__eq(Key?.getCode?.() , 89))
                     {
                        (this?.par ?? __sink).answer = true;
                        this?.par?.onEnterYes?.();
                     }
                     if(__eq(Key?.getCode?.() , 78))
                     {
                        (this?.par ?? __sink).answer = false;
                        this?.par?.onEnterNo?.();
                     }
                  }
                  else if(__eq(this?.par?.behavior , keybordProcessor?.PRINTER))
                  {
                     if(__eq(Key?.getCode?.() , 83))
                     {
                        this?.par?.onEnterS?.();
                     }
                     else if(__eq(Key?.getCode?.() , 67))
                     {
                        this?.par?.onEnterC?.();
                     }
                     else if(__eq(Key?.getCode?.() , 81))
                     {
                        this?.par?.onEnterQ?.();
                     }
                  }
               }
            }
            else
            {
               this?.par?.onEnterMan?.();
            }
         }
      };
      Key?.addListener?.(this?.myListener);
   }
}

class Console
{

























   static level = 2;
   static level2Printer = "work";
   static levelNowServer = "admin";
   static level3_eth0 = false;
   static level3_eth1 = true;
   static level3_route = false;
   static level5_serv = false;
   constructor(movie)
   {
      (this ?? __sink).nowPath = "/home/admin/";
      (this ?? __sink)._bounds = new Object();
      (this?._bounds ?? __sink).width = 440;
      (this?._bounds ?? __sink).height = 270;
      (this ?? __sink).canva = movie;
      (this ?? __sink).startText = "admin@admin~ ";
      (this ?? __sink).commands = new ConsoleCommands();
      (this ?? __sink).keybord = new keybordProcessor();
      (this ?? __sink).processor = new commandProcessor(this);
      (this?.keybord ?? __sink).console = this;
      (this ?? __sink).tNorm = new TextFormat();
      (this ?? __sink).tSel = new TextFormat();
      (this?.tNorm ?? __sink).color = 16777215;
      (this?.tNorm ?? __sink).font = "Courier";
      (this?.tNorm ?? __sink).size = 11;
      (this?.tSel ?? __sink).color = 0;
      (this?.tSel ?? __sink).font = "Courier";
      (this?.tSel ?? __sink).size = 11;
      (this ?? __sink).nowSymbolIndex = 0;
      (this ?? __sink).baseX = 5;
      (this ?? __sink).baseY = 5;
      (this ?? __sink).nowX = this?.baseX;
      (this ?? __sink).nowY = this?.baseY;
      (this ?? __sink).letterArray = new Array();
      (this ?? __sink).msk = this?.canva?.createEmptyMovieClip?.("msk",this?.canva?.getNextHighestDepth?.());
      this?.msk?.beginFill?.(0);
      this?.msk?.moveTo?.(0,0);
      this?.msk?.lineTo?.(this?._bounds?.width,0);
      this?.msk?.lineTo?.(this?._bounds?.width,this?._bounds?.height);
      this?.msk?.lineTo?.(0,this?._bounds?.height);
      this?.msk?.lineTo?.(0,0);
      this?.msk?.endFill?.();
      this?.canva?.setMask?.(this?.msk);
      this?.canva?.createEmptyMovieClip?.("ground",this?.canva?.getNextHighestDepth?.());
      this?.canva?.ground?.beginFill?.(0);
      this?.canva?.ground?.moveTo?.(0,0);
      this?.canva?.ground?.lineTo?.(this?._bounds?.width,0);
      this?.canva?.ground?.lineTo?.(this?._bounds?.width,this?._bounds?.height);
      this?.canva?.ground?.lineTo?.(0,this?._bounds?.height);
      this?.canva?.ground?.lineTo?.(0,0);
      this?.canva?.ground?.endFill?.();
      (this ?? __sink).parent = this?.canva?.createEmptyMovieClip?.("parent",this?.canva?.getNextHighestDepth?.());
      (this ?? __sink).selection = this?.parent?.createEmptyMovieClip?.("sel",this?.parent?.getNextHighestDepth?.());
      this?.selection?.beginFill?.(43520);
      this?.selection?.moveTo?.(1,2);
      this?.selection?.lineTo?.(9,2);
      this?.selection?.lineTo?.(9,15);
      this?.selection?.lineTo?.(1,15);
      this?.selection?.lineTo?.(1,2);
      this?.selection?.endFill?.();
      var _loc2_ = this?.parent?.createTextField?.("lead",this?.parent?.getNextHighestDepth?.(),this?.nowX,this?.nowY,30,10);
      (_loc2_ ?? __sink).autoSize = true;
      _loc2_?.setNewTextFormat?.(this?.tNorm);
      (_loc2_ ?? __sink).text = this?.startText;
      (_loc2_ ?? __sink).selectable = false;
      (this ?? __sink).nowX += _loc2_?._width;
      (this ?? __sink).leadWidth = _loc2_?._width;
      (this?.selection ?? __sink)._x = this?.nowX;
      (this?.selection ?? __sink)._y = this?.nowY;
      this?.setKeyboardListener?.();
   }
   setBounds(wdt, hght)
   {
      (this ?? __sink)._bounds = new Object();
      (this?._bounds ?? __sink).width = wdt;
      (this?._bounds ?? __sink).height = hght;
   }
   removeNowLine()
   {
      var _loc2_ = 0;
      while(_loc2_ < this?.letterArray?.length)
      {
         this?.letterArray?.[_loc2_]?.removeTextField?.();
         _loc2_ = _loc2_ + 1;
      }
      (this ?? __sink).letterArray = new Array();
      (this ?? __sink).nowX = this?.baseX + this?.leadWidth;
      (this?.selection ?? __sink)._x = this?.nowX;
      (this ?? __sink).nowSymbolIndex = 0;
   }
   setSystemAnswer(str)
   {
      (this ?? __sink).nowY += 15;
      (this ?? __sink).nowX = this?.baseX;
      var _loc2_ = this?.parent?.createTextField?.("ans" + this?.parent?.getNextHighestDepth?.(),this?.parent?.getNextHighestDepth?.(),this?.nowX,this?.nowY,430,15);
      _loc2_?.setNewTextFormat?.(this?.tNorm);
      (_loc2_ ?? __sink).wordWrap = true;
      (_loc2_ ?? __sink).multiline = true;
      (_loc2_ ?? __sink).selectable = false;
      (_loc2_ ?? __sink).text = str;
      (_loc2_ ?? __sink).autoSize = true;
      (this ?? __sink).nowY = _loc2_?._y + _loc2_?._height - 15;
      if(this?.parent?._height > this?._bounds?.height - 5)
      {
         (this?.parent ?? __sink)._y = this?._bounds?.height - this?.parent?._height - 5;
      }
   }
   onMan()
   {
      (this?.parent ?? __sink)._y -= this?._bounds?.height;
      if(this?.parent?._y + this?.parent?._height < this?._bounds?.height - 5)
      {
         (this?.keybord ?? __sink).behavior = keybordProcessor?.TYPE;
         (this?.parent ?? __sink)._y = this?._bounds?.height - this?.parent?._height - 5;
         this?.closeRow?.();
      }
   }
   setSystemAnswerMan(str)
   {
      (this ?? __sink).nowY += 15;
      (this ?? __sink).nowX = this?.baseX;
      var _loc2_ = this?.parent?.createTextField?.("ans" + this?.parent?.getNextHighestDepth?.(),this?.parent?.getNextHighestDepth?.(),this?.nowX,this?.nowY,430,15);
      _loc2_?.setNewTextFormat?.(this?.tNorm);
      (_loc2_ ?? __sink).wordWrap = true;
      (_loc2_ ?? __sink).multiline = true;
      (_loc2_ ?? __sink).selectable = false;
      (_loc2_ ?? __sink).text = str;
      (_loc2_ ?? __sink).autoSize = true;
      (this ?? __sink).nowY = _loc2_?._y + _loc2_?._height - 15;
      (this?.parent ?? __sink)._y = - this?.parent?._height + _loc2_?._height - 5;
      (this?.keybord ?? __sink).behavior = keybordProcessor?.MAN;
      if(this?.parent?._y + this?.parent?._height < this?._bounds?.height - 5)
      {
         (this?.keybord ?? __sink).behavior = keybordProcessor?.TYPE;
         (this?.parent ?? __sink)._y = this?._bounds?.height - this?.parent?._height - 5;
         this?.closeRow?.();
      }
   }
   setSystemAnswerAnim(str)
   {
      (this ?? __sink).nowY += 15;
      (this ?? __sink).nowX = this?.baseX;
      var _loc2_ = this?.parent?.createTextField?.("ans" + this?.parent?.getNextHighestDepth?.(),this?.parent?.getNextHighestDepth?.(),this?.nowX,this?.nowY,10,15);
      _loc2_?.setNewTextFormat?.(this?.tNorm);
      (_loc2_ ?? __sink).multiline = true;
      (_loc2_ ?? __sink).selectable = false;
      (_loc2_ ?? __sink).text = str;
      (_loc2_ ?? __sink).autoSize = true;
      (this ?? __sink).nowX += _loc2_?._width;
      (this?.selection ?? __sink)._x = this?.nowX;
      (this?.selection ?? __sink)._y = this?.nowY;
      if(this?.parent?._height > this?._bounds?.height - 5)
      {
         (this?.parent ?? __sink)._y = this?._bounds?.height - this?.parent?._height - 5;
      }
   }
   setSystemSymbolAnim(str)
   {
      var _loc2_ = this?.parent?.createTextField?.("ans" + this?.parent?.getNextHighestDepth?.(),this?.parent?.getNextHighestDepth?.(),this?.nowX,this?.nowY,10,15);
      _loc2_?.setNewTextFormat?.(this?.tNorm);
      (_loc2_ ?? __sink).multiline = true;
      (_loc2_ ?? __sink).selectable = false;
      (_loc2_ ?? __sink).text = str;
      (_loc2_ ?? __sink).autoSize = true;
      (this ?? __sink).nowX = this?.nowX + _loc2_?._width - 4;
      (this?.selection ?? __sink)._x = this?.nowX;
      (this?.selection ?? __sink)._y = this?.nowY;
      if(this?.parent?._height > this?._bounds?.height - 5)
      {
         (this?.parent ?? __sink)._y = this?._bounds?.height - this?.parent?._height - 5;
      }
   }
   setNowLine(str)
   {
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < str?.length)
      {
         _loc2_ = this?.parent?.createTextField?.("l" + this?.parent?.getNextHighestDepth?.(),this?.parent?.getNextHighestDepth?.(),this?.nowX,this?.nowY,9,15);
         _loc2_?.setNewTextFormat?.(this?.tNorm);
         (_loc2_ ?? __sink).text = str?.charAt?.(_loc3_);
         (_loc2_ ?? __sink).selectable = false;
         (_loc2_ ?? __sink).autoSize = true;
         (this ?? __sink).nowX += _loc2_?._width - 4;
         this?.letterArray?.push?.(_loc2_);
         (this?.selection ?? __sink)._x = this?.nowX + 1;
         (this ?? __sink).nowSymbolIndex = this?.nowSymbolIndex + 1;
         _loc3_ = _loc3_ + 1;
      }
   }
   deleteSymbol(symbolIndex)
   {
      var _loc4_;
      var _loc5_;
      var _loc2_;
      if(this?.letterArray?.length > 0)
      {
         if(symbolIndex < this?.nowSymbolIndex)
         {
            if(!(symbolIndex < 0))
            {
               _loc4_ = this?.letterArray?.splice?.(symbolIndex,1);
               _loc5_ = _loc4_?.[0];
               _loc5_?.removeTextField?.();
               (this ?? __sink).nowSymbolIndex = this?.nowSymbolIndex - 1;
               (this ?? __sink).nowX = this?.baseX + this?.leadWidth;
               if(!__eq(this?.letterArray?.[0]?._y , undefined))
               {
                  (this ?? __sink).nowY = this?.letterArray?.[0]?._y;
               }
               _loc2_ = 0;
               while(_loc2_ < this?.letterArray?.length)
               {
                  (this?.letterArray?.[_loc2_] ?? __sink)._x = this?.nowX;
                  (this ?? __sink).nowX += this?.letterArray?.[_loc2_]?._width - 4;
                  if(this?.nowX > this?._bounds?.width - 9)
                  {
                     (this ?? __sink).nowY += 15;
                     (this ?? __sink).nowX = this?.baseX;
                  }
                  _loc2_ = _loc2_ + 1;
               }
               this?.letterArray?.[this?.nowSymbolIndex]?.setTextFormat?.(this?.tSel);
               if(!__eq(this?.letterArray?.[this?.nowSymbolIndex]?._x , undefined))
               {
                  (this?.selection ?? __sink)._x = this?.letterArray?.[this?.nowSymbolIndex]?._x + 1;
                  (this?.selection ?? __sink)._y = this?.letterArray?.[this?.nowSymbolIndex]?._y;
               }
               else
               {
                  (this?.selection ?? __sink)._x = this?.nowX;
                  (this?.selection ?? __sink)._y = this?.nowY;
               }
            }
         }
         else if(symbolIndex < this?.letterArray?.length)
         {
            _loc4_ = this?.letterArray?.splice?.(symbolIndex,1);
            _loc5_ = _loc4_?.[0];
            _loc5_?.removeTextField?.();
            (this ?? __sink).nowX = this?.baseX + this?.leadWidth;
            if(!__eq(this?.letterArray?.[0]?._y , undefined))
            {
               (this ?? __sink).nowY = this?.letterArray?.[0]?._y;
            }
            _loc2_ = 0;
            while(_loc2_ < this?.letterArray?.length)
            {
               (this?.letterArray?.[_loc2_] ?? __sink)._x = this?.nowX;
               (this?.letterArray?.[_loc2_] ?? __sink)._y = this?.nowY;
               (this ?? __sink).nowX += this?.letterArray?.[_loc2_]?._width - 4;
               if(this?.nowX > this?._bounds?.width - 9)
               {
                  (this ?? __sink).nowY += 15;
                  (this ?? __sink).nowX = this?.baseX;
               }
               _loc2_ = _loc2_ + 1;
            }
            this?.letterArray?.[this?.nowSymbolIndex]?.setTextFormat?.(this?.tSel);
         }
      }
   }
   changeServer(srv)
   {
      var _loc2_;
      if(__eq(srv , "serv1"))
      {
         (Console ?? __sink).levelNowServer = "serv1";
         (this ?? __sink).startText = "adm@serv1~ ";
         _loc2_ = this?.parent?.createTextField?.("lead",this?.parent?.getNextHighestDepth?.(),0,0,30,10);
         (_loc2_ ?? __sink).autoSize = true;
         (_loc2_ ?? __sink)._visible = false;
         _loc2_?.setNewTextFormat?.(this?.tNorm);
         (_loc2_ ?? __sink).text = this?.startText;
         (_loc2_ ?? __sink).selectable = false;
         (this ?? __sink).leadWidth = _loc2_?._width;
      }
      else if(__eq(srv , "admin"))
      {
         (Console ?? __sink).levelNowServer = "admin";
         (this ?? __sink).startText = "admin@admin~ ";
         _loc2_ = this?.parent?.createTextField?.("lead",this?.parent?.getNextHighestDepth?.(),0,0,30,10);
         (_loc2_ ?? __sink).autoSize = true;
         (_loc2_ ?? __sink)._visible = false;
         _loc2_?.setNewTextFormat?.(this?.tNorm);
         (_loc2_ ?? __sink).text = this?.startText;
         (_loc2_ ?? __sink).selectable = false;
         (this ?? __sink).leadWidth = _loc2_?._width;
      }
      else if(__eq(srv , "webserv"))
      {
         (Console ?? __sink).levelNowServer = "webserv";
         (this ?? __sink).startText = "admin@webserv~ ";
         _loc2_ = this?.parent?.createTextField?.("lead",this?.parent?.getNextHighestDepth?.(),0,0,30,10);
         (_loc2_ ?? __sink).autoSize = true;
         (_loc2_ ?? __sink)._visible = false;
         _loc2_?.setNewTextFormat?.(this?.tNorm);
         (_loc2_ ?? __sink).text = this?.startText;
         (_loc2_ ?? __sink).selectable = false;
         (this ?? __sink).leadWidth = _loc2_?._width;
      }
   }
   timeoutClose()
   {
      var _loc2_;
      if(!__eq(Console?.levelNowServer , "admin"))
      {
         _loc2_ = "localhost";
         if(__eq(Console?.levelNowServer , "webserv"))
         {
            _loc2_ = "192.168.0.21";
         }
         else if(__eq(Console?.levelNowServer , "serv1"))
         {
            _loc2_ = "192.168.100.1";
         }
         this?.setSystemAnswer?.("Session expired. Logging out...\\rConnection " + _loc2_ + " closed.");
         this?.changeServer?.("admin");
         this?.closeRow?.();
      }
   }
   getNowString()
   {
      var _loc3_ = "";
      var _loc2_ = 0;
      while(_loc2_ < this?.letterArray?.length)
      {
         _loc3_ += this?.letterArray?.[_loc2_]?.text;
         _loc2_ = _loc2_ + 1;
      }
      this?.letterArray?.[this?.nowSymbolIndex]?.setTextFormat?.(this?.tNorm);
      return _loc3_;
   }
   createRequest(req)
   {
      (this ?? __sink).nowY += 15;
      (this ?? __sink).nowX = this?.baseX;
      var _loc2_ = this?.parent?.createTextField?.("ans" + this?.parent?.getNextHighestDepth?.(),this?.parent?.getNextHighestDepth?.(),this?.nowX,this?.nowY,5,15);
      _loc2_?.setNewTextFormat?.(this?.tNorm);
      (_loc2_ ?? __sink).autoSize = true;
      (_loc2_ ?? __sink).text = req;
      (_loc2_ ?? __sink).selectable = false;
      (_loc2_ ?? __sink).autoSize = true;
      (this ?? __sink).nowX += _loc2_?._width;
      (this?.selection ?? __sink)._y = this?.nowY;
      (this?.selection ?? __sink)._x = this?.nowX;
      if(this?.parent?._height > this?._bounds?.height - 5)
      {
         (this?.parent ?? __sink)._y = this?._bounds?.height - this?.parent?._height - 5;
      }
   }
   closeRow()
   {
      (this?.keybord ?? __sink).behavior = keybordProcessor?.TYPE;
      (this ?? __sink).nowSymbolIndex = 0;
      (this ?? __sink).letterArray = new Array();
      (this ?? __sink).nowY += 15;
      (this ?? __sink).nowX = this?.baseX;
      var _loc2_ = this?.parent?.createTextField?.("lead",this?.parent?.getNextHighestDepth?.(),this?.nowX,this?.nowY,30,10);
      (_loc2_ ?? __sink).autoSize = true;
      _loc2_?.setNewTextFormat?.(this?.tNorm);
      (_loc2_ ?? __sink).text = this?.startText;
      (_loc2_ ?? __sink).selectable = false;
      (this ?? __sink).nowX += _loc2_?._width;
      (this?.selection ?? __sink)._x = this?.nowX;
      (this?.selection ?? __sink)._y = this?.nowY;
      if(this?.parent?._height > this?._bounds?.height - 5)
      {
         (this?.parent ?? __sink)._y = this?._bounds?.height - this?.parent?._height - 5;
      }
   }
   setSu(str, sut)
   {
      (this ?? __sink).nowY += 15;
      (this ?? __sink).nowX = this?.baseX;
      var _loc2_ = this?.parent?.createTextField?.("ans" + this?.parent?.getNextHighestDepth?.(),this?.parent?.getNextHighestDepth?.(),this?.nowX,this?.nowY,500,15);
      _loc2_?.setNewTextFormat?.(this?.tNorm);
      (_loc2_ ?? __sink).multiline = true;
      (_loc2_ ?? __sink).selectable = false;
      (_loc2_ ?? __sink).text = str;
      (_loc2_ ?? __sink).autoSize = true;
      (this ?? __sink).nowX = _loc2_?._width + _loc2_?._x;
      (this?.selection ?? __sink)._x = this?.nowX;
      (this?.selection ?? __sink)._y = this?.nowY;
      (this?.keybord ?? __sink).sutype = sut;
      (this?.keybord ?? __sink).behavior = keybordProcessor?.SU;
      if(this?.parent?._height > this?._bounds?.height - 5)
      {
         (this?.parent ?? __sink)._y = this?._bounds?.height - this?.parent?._height - 5;
      }
   }
   requestPassword()
   {
      (this ?? __sink).letterArray = new Array();
      (this ?? __sink).nowSymbolIndex = 0;
      (this ?? __sink).nowY += 15;
      (this ?? __sink).nowX = this?.baseX;
      var _loc2_ = this?.parent?.createTextField?.("ans" + this?.parent?.getNextHighestDepth?.(),this?.parent?.getNextHighestDepth?.(),this?.nowX,this?.nowY,500,15);
      _loc2_?.setNewTextFormat?.(this?.tNorm);
      (_loc2_ ?? __sink).multiline = true;
      (_loc2_ ?? __sink).selectable = false;
      (_loc2_ ?? __sink).text = "Password: ";
      (_loc2_ ?? __sink).autoSize = true;
      (this ?? __sink).nowX = _loc2_?._width + _loc2_?._x;
      (this?.selection ?? __sink)._x = this?.nowX;
      (this?.selection ?? __sink)._y = this?.nowY;
      (this?.keybord ?? __sink).behavior = keybordProcessor?.PASSWORD;
      if(this?.parent?._height > this?._bounds?.height - 5)
      {
         (this?.parent ?? __sink)._y = this?._bounds?.height - this?.parent?._height - 5;
      }
   }
   requestLogin()
   {
      (this ?? __sink).letterArray = new Array();
      (this ?? __sink).nowSymbolIndex = 0;
      (this ?? __sink).nowY += 15;
      (this ?? __sink).nowX = this?.baseX;
      var _loc2_ = this?.parent?.createTextField?.("ans" + this?.parent?.getNextHighestDepth?.(),this?.parent?.getNextHighestDepth?.(),this?.nowX,this?.nowY,500,15);
      _loc2_?.setNewTextFormat?.(this?.tNorm);
      (_loc2_ ?? __sink).multiline = true;
      (_loc2_ ?? __sink).selectable = false;
      (_loc2_ ?? __sink).text = "Login: ";
      (_loc2_ ?? __sink).autoSize = true;
      (this ?? __sink).nowX = _loc2_?._width + _loc2_?._x;
      (this?.selection ?? __sink)._x = this?.nowX;
      (this?.selection ?? __sink)._y = this?.nowY;
      (this?.keybord ?? __sink).behavior = keybordProcessor?.LOGIN;
      if(this?.parent?._height > this?._bounds?.height - 5)
      {
         (this?.parent ?? __sink)._y = this?._bounds?.height - this?.parent?._height - 5;
      }
   }
   setKeyboardListener()
   {
      (this?.keybord ?? __sink).onEnterMan = function()
      {
         this?.console?.onMan?.();
      };
      (this?.keybord ?? __sink).onEnterPrinter = function()
      {
         var _loc3_;
         if(__eq(this?.console?.nowAns?.text , "S"))
         {
            if(__eq(Console?.level2Printer , "work"))
            {
               _loc3_ = "Document\\t\\tStatus\\t\\tOwner\\t\\t\\tQuantity\\rnakladn~12.doc\\tActive\\t\\t192.168.100.72\\t3\\rnakladn~13.doc\\tWaiting\\t192.168.100.72\\t3\\rnakladn~14.doc\\tWaiting\\t192.168.100.72\\t3\\rnakladn~15.doc\\tWaiting\\t192.168.100.72\\t3\\rnakladn~16.doc\\tWaiting\\t192.168.100.74\\t3\\rnakladn~21.doc\\tWaiting\\t192.168.100.70\\t1\\rnakladn~23.doc\\tWaiting\\t192.168.100.70\\t1\\rnakladn~27.doc\\tWaiting\\t192.168.100.70\\t1\\rnakladn~8.doc\\tWaiting\\t192.168.100.70\\t1\\rnakladn~12.doc\\tWaiting\\t192.168.100.74\\t3\\rnakladn~18.doc\\tWaiting\\t192.168.100.74\\t3\\rnakladn~17.doc\\tWaiting\\t192.168.100.74\\t3\\rnakladn~45.doc\\tWaiting\\t192.168.100.74\\t3\\rnakladn~33.doc\\tWaiting\\t192.168.100.74\\t3\\rnakladn~46.doc\\tWaiting\\t192.168.100.74\\t3\\rch~40282.doc\\t\\tWaiting\\t192.168.100.75\\t10000\\rnakladn~12.doc\\tWaiting\\t192.168.100.72\\t3\\rnakladn~12.doc\\tWaiting\\t192.168.100.72\\t3\\r\\r* Type \\"S\\" to view print spooler\\r* Type \\"C\\" to clear print spooler\\r* Type \\"Q\\" to close connection";
            }
            else
            {
               _loc3_ = "Document\\t\\tStatus\\t\\tOwner\\t\\t\\tQuantity\\r\\r* Type \\"S\\" to view print spooler\\r* Type \\"C\\" to clear print spooler\\r* Type \\"Q\\" to close connection";
            }
            this?.console?.setSystemAnswer?.(_loc3_);
            this?.console?.closeRow?.();
            (this ?? __sink).behavior = keybordProcessor?.PRINTER;
         }
         else if(__eq(this?.console?.nowAns?.text , "C"))
         {
            (Console ?? __sink).level2Printer = "empty";
            this?.console?.setSystemAnswer?.("Done.\\r\\r* Type \\"S\\" to view print spooler\\r* Type \\"C\\" to clear print spooler\\r* Type \\"Q\\" to close connection");
            (_global ?? __sink).clear = true;
            gameDriver?.endOfLevel?.(2);
            this?.console?.closeRow?.();
            (this ?? __sink).behavior = keybordProcessor?.PRINTER;
         }
         else if(__eq(this?.console?.nowAns?.text , "Q"))
         {
            (this ?? __sink).behavior = keybordProcessor?.TYPE;
            this?.console?.setSystemAnswer?.("Bye.\\rConnection terminated.");
            this?.console?.closeRow?.();
            if(__eq(_global?.clear , true))
            {
            }
         }
         (this?.console ?? __sink).nowAns = undefined;
      };
      (this?.keybord ?? __sink).onEnterS = function()
      {
         if(__eq(this?.console?.nowAns , undefined))
         {
            (this?.console ?? __sink).nowAns = this?.console?.parent?.createTextField?.("l" + this?.console?.parent?.getNextHighestDepth?.(),this?.console?.parent?.getNextHighestDepth?.(),this?.console?.nowX,this?.console?.nowY,9,15);
            this?.console?.nowAns?.setNewTextFormat?.(this?.console?.tNorm);
            (this?.console?.nowAns ?? __sink).text = "S";
            (this?.console?.nowAns ?? __sink).selectable = false;
            (this?.console?.nowAns ?? __sink).autoSize = true;
            (this?.console?.selection ?? __sink)._x = this?.console?.nowX + 9;
         }
      };
      (this?.keybord ?? __sink).onEnterC = function()
      {
         if(__eq(this?.console?.nowAns , undefined))
         {
            (this?.console ?? __sink).nowAns = this?.console?.parent?.createTextField?.("l" + this?.console?.parent?.getNextHighestDepth?.(),this?.console?.parent?.getNextHighestDepth?.(),this?.console?.nowX,this?.console?.nowY,9,15);
            this?.console?.nowAns?.setNewTextFormat?.(this?.console?.tNorm);
            (this?.console?.nowAns ?? __sink).text = "C";
            (this?.console?.nowAns ?? __sink).selectable = false;
            (this?.console?.nowAns ?? __sink).autoSize = true;
            (this?.console?.selection ?? __sink)._x = this?.console?.nowX + 9;
         }
      };
      (this?.keybord ?? __sink).onEnterQ = function()
      {
         if(__eq(this?.console?.nowAns , undefined))
         {
            (this?.console ?? __sink).nowAns = this?.console?.parent?.createTextField?.("l" + this?.console?.parent?.getNextHighestDepth?.(),this?.console?.parent?.getNextHighestDepth?.(),this?.console?.nowX,this?.console?.nowY,9,15);
            this?.console?.nowAns?.setNewTextFormat?.(this?.console?.tNorm);
            (this?.console?.nowAns ?? __sink).text = "Q";
            (this?.console?.nowAns ?? __sink).selectable = false;
            (this?.console?.nowAns ?? __sink).autoSize = true;
            (this?.console?.selection ?? __sink)._x = this?.console?.nowX + 9;
         }
      };
      (this?.keybord ?? __sink).onEnterLogin = function()
      {
         this?.console?.requestPassword?.();
      };
      (this?.keybord ?? __sink).onEnterPassword = function()
      {
         (this ?? __sink).behavior = keybordProcessor?.TYPE;
         if(__eq(this?.sutype , "telnet"))
         {
            this?.console?.setSystemAnswer?.("Authentication failure\\rtelnet: Connection refused");
            this?.console?.closeRow?.();
         }
         else if(__eq(this?.sutype , "ssh"))
         {
            this?.console?.setSystemAnswer?.("Authentication failure\\rSorry.");
            this?.console?.closeRow?.();
         }
         else
         {
            this?.console?.closeRow?.();
         }
      };
      (this?.keybord ?? __sink).onEnterLoginLetter = function(_let)
      {
         this?.console?.letterArray?.[this?.console?.nowSymbolIndex]?.setTextFormat?.(this?.console?.tNorm);
         var _loc2_ = this?.console?.parent?.createTextField?.("l" + this?.console?.parent?.getNextHighestDepth?.(),this?.console?.parent?.getNextHighestDepth?.(),this?.console?.nowX,this?.console?.nowY,9,15);
         _loc2_?.setNewTextFormat?.(this?.console?.tNorm);
         (_loc2_ ?? __sink).text = _let;
         (_loc2_ ?? __sink).selectable = false;
         (_loc2_ ?? __sink).autoSize = true;
         (this?.console ?? __sink).nowX += _loc2_?._width - 4;
         if(this?.console?.nowX > this?.console?._bounds?.width - 9)
         {
            (this?.console ?? __sink).nowY += 15;
            (this?.console ?? __sink).nowX = this?.console?.baseX;
            (this?.console?.selection ?? __sink)._y = this?.console?.nowY;
         }
         this?.console?.letterArray?.push?.(_loc2_);
         (this?.console?.selection ?? __sink)._x = this?.console?.nowX + 1;
         (this?.console ?? __sink).nowSymbolIndex++;
      };
      (this?.keybord ?? __sink).onEnterSu = function()
      {
         if(__eq(this?.sutype , "sudo"))
         {
            this?.console?.setSystemAnswer?.("Sorry, try again.");
            this?.console?.closeRow?.();
         }
         else if(__eq(this?.sutype , "su"))
         {
            this?.console?.setSystemAnswer?.("su: Authentication failure\\rSorry.");
            this?.console?.closeRow?.();
         }
      };
      (this?.keybord ?? __sink).onEnterDeleteAnswer = function()
      {
         (this?.console?.selection ?? __sink)._x = this?.console?.nowX;
         this?.console?.nowAns?.removeTextField?.();
         (this?.console ?? __sink).nowAns = undefined;
      };
      (this?.keybord ?? __sink).onEnterTab = function()
      {
         (this ?? __sink).behavior = keybordProcessor?.QUESTION;
         if(__eq(Console?.levelNowServer , "admin"))
         {
            this?.console?.createRequest?.("Display all 11 possibilities? (y or n)");
         }
         else if(__eq(Console?.levelNowServer , "serv1"))
         {
            this?.console?.createRequest?.("Display all 12 possibilities? (y or n)");
         }
         else
         {
            this?.console?.createRequest?.("Display all 13 possibilities? (y or n)");
         }
      };
      (this?.keybord ?? __sink).onEnterAnswer = function()
      {
         (this ?? __sink).behavior = keybordProcessor?.TYPE;
         (this?.console ?? __sink).nowAns = undefined;
         var _loc2_;
         var _loc4_;
         var _loc3_;
         if(__eq(this?.answer , true))
         {
            _loc2_ = "ssh            man            ls\\rchmod          ping           sudo\\rifconfig       ps             telnet\\rgrep           route\\t     \\t\\t";
            _loc4_ = "ssh            man            ls\\rchmod          ping           sudo\\rifconfig       ps             telnet\\rgrep           route          apachectl\\rexit\\t\\t\\t";
            _loc3_ = "ssh            man            ls\\rchmod          ping           sudo\\rifconfig       ps             telnet\\rgrep           route          exit";
            if(__eq(Console?.levelNowServer , "admin"))
            {
               this?.console?.setSystemAnswer?.(_loc2_);
            }
            else if(__eq(Console?.levelNowServer , "serv1"))
            {
               this?.console?.setSystemAnswer?.(_loc3_);
            }
            else
            {
               this?.console?.setSystemAnswer?.(_loc4_);
            }
         }
         this?.console?.closeRow?.();
      };
      (this?.keybord ?? __sink).onEnterYes = function()
      {
         if(__eq(this?.console?.nowAns , undefined))
         {
            (this?.console ?? __sink).nowAns = this?.console?.parent?.createTextField?.("l" + this?.console?.parent?.getNextHighestDepth?.(),this?.console?.parent?.getNextHighestDepth?.(),this?.console?.nowX,this?.console?.nowY,9,15);
            this?.console?.nowAns?.setNewTextFormat?.(this?.console?.tNorm);
            (this?.console?.nowAns ?? __sink).text = "Y";
            (this?.console?.nowAns ?? __sink).selectable = false;
            (this?.console?.nowAns ?? __sink).autoSize = true;
            (this?.console?.selection ?? __sink)._x = this?.console?.nowX + 9;
         }
      };
      (this?.keybord ?? __sink).onEnterNo = function()
      {
         if(__eq(this?.console?.nowAns , undefined))
         {
            (this?.console ?? __sink).nowAns = this?.console?.parent?.createTextField?.("l" + this?.console?.parent?.getNextHighestDepth?.(),this?.console?.parent?.getNextHighestDepth?.(),this?.console?.nowX,this?.console?.nowY,9,15);
            this?.console?.nowAns?.setNewTextFormat?.(this?.console?.tNorm);
            (this?.console?.nowAns ?? __sink).text = "N";
            (this?.console?.nowAns ?? __sink).selectable = false;
            (this?.console?.nowAns ?? __sink).autoSize = true;
            (this?.console?.selection ?? __sink)._x = this?.console?.nowX + 9;
         }
      };
      (this?.keybord ?? __sink).onEnterUp = function()
      {
         if(this?.commandList?.length > 0)
         {
            this?.console?.removeNowLine?.();
            this?.console?.setNowLine?.(this?.commandList?.[this?.nowCommand]);
         }
      };
      (this?.keybord ?? __sink).onEnterDown = function()
      {
         if(this?.commandList?.length > 0 && !__eq(this?.commandList?.[this?.nowCommand] , undefined))
         {
            this?.console?.removeNowLine?.();
            this?.console?.setNowLine?.(this?.commandList?.[this?.nowCommand]);
         }
      };
      (this?.keybord ?? __sink).onEnterLetter = function(_let)
      {
         var _loc4_;
         var _loc3_;
         var _loc2_;
         if(__eq(this?.console?.nowSymbolIndex , this?.console?.letterArray?.length) || __eq(this?.console?.letterArray?.length , undefined) || __eq(this?.console?.letterArray?.length , 0))
         {
            this?.console?.letterArray?.[this?.console?.nowSymbolIndex]?.setTextFormat?.(this?.console?.tNorm);
            _loc4_ = this?.console?.parent?.createTextField?.("l" + this?.console?.parent?.getNextHighestDepth?.(),this?.console?.parent?.getNextHighestDepth?.(),this?.console?.nowX,this?.console?.nowY,9,15);
            _loc4_?.setNewTextFormat?.(this?.console?.tNorm);
            (_loc4_ ?? __sink).text = _let;
            (_loc4_ ?? __sink).selectable = false;
            (_loc4_ ?? __sink).autoSize = true;
            (this?.console ?? __sink).nowX += _loc4_?._width - 4;
            if(this?.console?.nowX > this?.console?._bounds?.width - 9)
            {
               (this?.console ?? __sink).nowY += 15;
               (this?.console ?? __sink).nowX = this?.console?.baseX;
               (this?.console?.selection ?? __sink)._y = this?.console?.nowY;
            }
            this?.console?.letterArray?.push?.(_loc4_);
            (this?.console?.selection ?? __sink)._x = this?.console?.nowX + 1;
            (this?.console ?? __sink).nowSymbolIndex++;
            if(this?.console?.parent?._height > this?.console?._bounds?.height - 5)
            {
               (this?.console?.parent ?? __sink)._y = this?.console?._bounds?.height - this?.console?.parent?._height - 5;
            }
         }
         else
         {
            _loc3_ = new Array();
            this?.console?.letterArray?.[this?.console?.nowSymbolIndex]?.setTextFormat?.(this?.console?.tNorm);
            _loc4_ = this?.console?.parent?.createTextField?.("l" + this?.console?.parent?.getNextHighestDepth?.(),this?.console?.parent?.getNextHighestDepth?.(),this?.console?.nowX,this?.console?.nowY,9,15);
            _loc4_?.setNewTextFormat?.(this?.console?.tNorm);
            (_loc4_ ?? __sink).text = _let;
            (_loc4_ ?? __sink).selectable = false;
            (_loc4_ ?? __sink).autoSize = true;
            (this?.console ?? __sink).nowX += _loc4_?._width - 4;
            if(!(this?.console?.nowSymbolIndex > 0))
            {
               _loc3_?.push?.(_loc4_);
               _loc2_ = 0;
               while(_loc2_ < this?.console?.letterArray?.length)
               {
                  _loc3_?.push?.(this?.console?.letterArray?.[_loc2_]);
                  _loc2_ = _loc2_ + 1;
               }
            }
            else
            {
               _loc2_ = 0;
               while(_loc2_ < this?.console?.letterArray?.length)
               {
                  if(__eq(_loc2_ , this?.console?.nowSymbolIndex))
                  {
                     _loc3_?.push?.(_loc4_);
                  }
                  _loc3_?.push?.(this?.console?.letterArray?.[_loc2_]);
                  _loc2_ = _loc2_ + 1;
               }
            }
            (this?.console ?? __sink).letterArray = _loc3_;
            (this?.console ?? __sink).nowX = this?.console?.baseX + this?.console?.leadWidth;
            if(!__eq(this?.console?.letterArray?.[0]?._y , undefined))
            {
               (this?.console ?? __sink).nowY = this?.console?.letterArray?.[0]?._y;
            }
            _loc2_ = 0;
            while(_loc2_ < this?.console?.letterArray?.length)
            {
               (this?.console?.letterArray?.[_loc2_] ?? __sink)._x = this?.console?.nowX;
               (this?.console?.letterArray?.[_loc2_] ?? __sink)._y = this?.console?.nowY;
               (this?.console ?? __sink).nowX += this?.console?.letterArray?.[_loc2_]?._width - 4;
               trace?.(this?.console?.nowX);
               if(this?.console?.nowX > this?.console?._bounds?.width - 9)
               {
                  (this?.console ?? __sink).nowY += 15;
                  (this?.console ?? __sink).nowX = this?.console?.baseX;
               }
               _loc2_ = _loc2_ + 1;
            }
            this?.console?.letterArray?.[this?.console?.nowSymbolIndex]?.setTextFormat?.(this?.console?.tNorm);
            (this?.console ?? __sink).nowSymbolIndex++;
            this?.console?.letterArray?.[this?.console?.nowSymbolIndex]?.setTextFormat?.(this?.console?.tSel);
            if(!__eq(this?.console?.letterArray?.[this?.console?.nowSymbolIndex]?._x , undefined))
            {
               (this?.console?.selection ?? __sink)._x = this?.console?.letterArray?.[this?.console?.nowSymbolIndex]?._x + 1;
               (this?.console?.selection ?? __sink)._y = this?.console?.letterArray?.[this?.console?.nowSymbolIndex]?._y;
            }
            else
            {
               (this?.console?.selection ?? __sink)._x = this?.console?.nowX;
               (this?.console?.selection ?? __sink)._y = this?.console?.nowY;
            }
            if(this?.console?.parent?._height > this?.console?._bounds?.height - 5)
            {
               (this?.console?.parent ?? __sink)._y = this?.console?._bounds?.height - this?.console?.parent?._height - 5;
            }
         }
      };
      (this?.keybord ?? __sink).onEnterLeft = function()
      {
         if(this?.console?.nowSymbolIndex > 0)
         {
            this?.console?.letterArray?.[this?.console?.nowSymbolIndex]?.setTextFormat?.(this?.console?.tNorm);
            (this?.console ?? __sink).nowSymbolIndex--;
            this?.console?.letterArray?.[this?.console?.nowSymbolIndex]?.setTextFormat?.(this?.console?.tSel);
            (this?.console?.selection ?? __sink)._x = this?.console?.letterArray?.[this?.console?.nowSymbolIndex]?._x + 1;
            (this?.console?.selection ?? __sink)._y = this?.console?.letterArray?.[this?.console?.nowSymbolIndex]?._y;
         }
      };
      (this?.keybord ?? __sink).onEnterRight = function()
      {
         if(this?.console?.nowSymbolIndex < this?.console?.letterArray?.length - 1)
         {
            this?.console?.letterArray?.[this?.console?.nowSymbolIndex]?.setTextFormat?.(this?.console?.tNorm);
            (this?.console ?? __sink).nowSymbolIndex++;
            this?.console?.letterArray?.[this?.console?.nowSymbolIndex]?.setTextFormat?.(this?.console?.tSel);
            (this?.console?.selection ?? __sink)._x = this?.console?.letterArray?.[this?.console?.nowSymbolIndex]?._x + 1;
            (this?.console?.selection ?? __sink)._y = this?.console?.letterArray?.[this?.console?.nowSymbolIndex]?._y;
         }
         else
         {
            (this?.console ?? __sink).nowSymbolIndex = this?.console?.letterArray?.length;
            this?.console?.letterArray?.[this?.console?.letterArray?.length - 1]?.setTextFormat?.(this?.console?.tNorm);
            (this?.console?.selection ?? __sink)._x = this?.console?.nowX + 1;
            (this?.console?.selection ?? __sink)._y = this?.console?.nowY;
         }
      };
      (this?.keybord ?? __sink).onEnterDelete = function()
      {
         if(this?.console?.letterArray?.length > 0)
         {
            this?.console?.deleteSymbol?.(this?.console?.nowSymbolIndex);
         }
      };
      (this?.keybord ?? __sink).onEnterBackspace = function()
      {
         if(this?.console?.letterArray?.length > 0)
         {
            this?.console?.deleteSymbol?.(this?.console?.nowSymbolIndex - 1);
         }
      };
      (this?.keybord ?? __sink).onEnterCommand = function()
      {
         (this ?? __sink).behavior = keybordProcessor?.IDLE;
         this?.commandList?.push?.(this?.console?.getNowString?.());
         this?.console?.processor?.doStringCommand?.(this?.commandList?.[this?.commandList?.length - 1]);
         (this ?? __sink).nowCommand = this?.commandList?.length;
      };
   }
}

class levelCommands
{









   constructor(cons, com)
   {
      (this ?? __sink).console = cons;
      (this ?? __sink).command = com;
      (this ?? __sink).int = _root?.createEmptyMovieClip?.("int",9045);
      var _loc5_;
      var _loc4_;
      if(__eq(gameDriver?.nowLevel , 1))
      {
         if(__eq(com?.name , "ping"))
         {
            if(__eq(com?.args , undefined) || !(com?.args?.length > 0))
            {
               this?.console?.setSystemAnswer?.("Usage: ping destination");
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.args?.[0] , "192.168.100.5") || __eq(com?.args?.[0] , "192.168.100.1") || __eq(com?.args?.[0] , "192.168.100.10") || __eq(com?.args?.[0] , "192.168.100.11"))
            {
               this?.console?.setSystemAnswer?.("PING " + this?.command?.args?.[0] + " (" + this?.command?.args?.[0] + ") 56(84) bytes of data.");
               (this?.int ?? __sink).step = 0;
               (this?.int ?? __sink).counter = 0;
               (this?.int ?? __sink).ip = com?.args?.[0];
               (this?.int ?? __sink).console = this?.console;
               (this?.int ?? __sink).onEnterFrame = function()
               {
                  (this ?? __sink).counter++;
                  var _loc2_;
                  if(!(this?.counter < 15))
                  {
                     (this ?? __sink).counter = 0;
                     (this ?? __sink).step++;
                     if(__eq(this?.step , 1))
                     {
                        this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=1 ttl=64 time=1.66 ms");
                     }
                     else if(__eq(this?.step , 2))
                     {
                        this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=2 ttl=64 time=1.00 ms");
                     }
                     else if(__eq(this?.step , 3))
                     {
                        this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=3 ttl=64 time=1.00 ms");
                     }
                     else if(__eq(this?.step , 4))
                     {
                        (this ?? __sink).step = 0;
                        _loc2_ = "\\r--- 192.168.100.5 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                        this?.console?.setSystemAnswer?.(_loc2_);
                        this?.console?.closeRow?.();
                        delete this?.onEnterFrame;
                        this?.removeMovieClip?.();
                     }
                  }
               };
            }
            else if(__eq(com?.args?.[0] , "192.168.100.0") || __eq(com?.args?.[0] , "192.168.100.255") || __eq(com?.args?.[0] , "255.255.255.255"))
            {
               this?.console?.setSystemAnswer?.("Do you want to ping broadcast?");
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.args?.[0] , "0.0.0.0"))
            {
               this?.console?.setSystemAnswer?.("PING 0.0.0.0 (127.0.0.1) 56(84) bytes of data.");
               (this?.int ?? __sink).step = 0;
               (this?.int ?? __sink).counter = 0;
               (this?.int ?? __sink).ip = com?.args?.[0];
               (this?.int ?? __sink).console = this?.console;
               (this?.int ?? __sink).onEnterFrame = function()
               {
                  (this ?? __sink).counter++;
                  var _loc2_;
                  if(!(this?.counter < 15))
                  {
                     (this ?? __sink).counter = 0;
                     (this ?? __sink).step++;
                     if(__eq(this?.step , 1))
                     {
                        this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=1 ttl=64 time=0.049 ms");
                     }
                     else if(__eq(this?.step , 2))
                     {
                        this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=2 ttl=64 time=0.028 ms");
                     }
                     else if(__eq(this?.step , 3))
                     {
                        this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=3 ttl=64 time=0.030 ms");
                     }
                     else if(__eq(this?.step , 4))
                     {
                        (this ?? __sink).step = 0;
                        _loc2_ = "\\r--- 0.0.0.0 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                        this?.console?.setSystemAnswer?.(_loc2_);
                        this?.console?.closeRow?.();
                        delete this?.onEnterFrame;
                        this?.removeMovieClip?.();
                     }
                  }
               };
            }
            else if(__eq(com?.args?.[0] , "localhost"))
            {
               this?.console?.setSystemAnswer?.("PING localhost (127.0.0.1) 56(84) bytes of data.");
               (this?.int ?? __sink).step = 0;
               (this?.int ?? __sink).counter = 0;
               (this?.int ?? __sink).ip = com?.args?.[0];
               (this?.int ?? __sink).console = this?.console;
               (this?.int ?? __sink).onEnterFrame = function()
               {
                  (this ?? __sink).counter++;
                  var _loc2_;
                  if(!(this?.counter < 15))
                  {
                     (this ?? __sink).counter = 0;
                     (this ?? __sink).step++;
                     if(__eq(this?.step , 1))
                     {
                        this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=1 ttl=64 time=0.049 ms");
                     }
                     else if(__eq(this?.step , 2))
                     {
                        this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=2 ttl=64 time=0.028 ms");
                     }
                     else if(__eq(this?.step , 3))
                     {
                        this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=3 ttl=64 time=0.030 ms");
                     }
                     else if(__eq(this?.step , 4))
                     {
                        (this ?? __sink).step = 0;
                        _loc2_ = "\\r--- localhost ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                        this?.console?.setSystemAnswer?.(_loc2_);
                        this?.console?.closeRow?.();
                        delete this?.onEnterFrame;
                        this?.removeMovieClip?.();
                     }
                  }
               };
            }
            else if(__eq(com?.args?.[0] , "192.168.100.50"))
            {
               this?.console?.setSystemAnswer?.("PING 192.168.100.50 (192.168.100.50) 56(84) bytes of data.");
               (this?.int ?? __sink).step = 0;
               (this?.int ?? __sink).counter = 0;
               (this?.int ?? __sink).ip = com?.args?.[0];
               (this?.int ?? __sink).console = this?.console;
               (this?.int ?? __sink).onEnterFrame = function()
               {
                  (this ?? __sink).counter++;
                  var _loc2_;
                  if(!(this?.counter < 15))
                  {
                     (this ?? __sink).counter = 0;
                     (this ?? __sink).step++;
                     if(__eq(this?.step , 1))
                     {
                        this?.console?.setSystemAnswer?.("From 192.168.100.5 icmp_seq=1 Destination Host Unreachable");
                     }
                     else if(__eq(this?.step , 2))
                     {
                        this?.console?.setSystemAnswer?.("From 192.168.100.5 icmp_seq=2 Destination Host Unreachable");
                     }
                     else if(__eq(this?.step , 3))
                     {
                        this?.console?.setSystemAnswer?.("From 192.168.100.5 icmp_seq=3 Destination Host Unreachable");
                     }
                     else if(__eq(this?.step , 4))
                     {
                        (this ?? __sink).step = 0;
                        _loc2_ = "\\r--- 192.168.0.6 ping statistics ---\\r3 packets transmitted, 0 received, +3 errors, 100% packet loss, time 2999ms\\r, pipe 3";
                        this?.console?.setSystemAnswer?.(_loc2_);
                        this?.console?.closeRow?.();
                        if(__eq(gameDriver?.etap , "one1"))
                        {
                           gameDriver?.endOfLevel?.(1);
                        }
                        delete this?.onEnterFrame;
                        this?.removeMovieClip?.();
                     }
                  }
               };
            }
            else
            {
               _loc5_ = com?.args?.[0]?.split?.(".");
               if(_loc5_?.length < 4)
               {
                  this?.console?.setSystemAnswer?.("ping: unknown host " + com?.args?.[0]);
                  this?.console?.closeRow?.();
               }
               else if(__eq(_loc5_?.[0] , "192") && __eq(_loc5_?.[1] , "168") && __eq(_loc5_?.[2] , "100"))
               {
                  this?.console?.setSystemAnswer?.("PING 192.168.100." + _loc5_?.[3] + " (192.168.100." + _loc5_?.[3] + ") 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("From 192.168.100.5 icmp_seq=1 Destination Host Unreachable");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("From 192.168.100.5 icmp_seq=2 Destination Host Unreachable");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("From 192.168.100.5 icmp_seq=3 Destination Host Unreachable");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- 192.168.0.6 ping statistics ---\\r3 packets transmitted, 0 received, +3 errors, 100% packet loss, time 2999ms\\r, pipe 3";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else
               {
                  _loc4_ = "PING " + com?.args?.[0] + " (" + com?.args?.[0] + ") 56(84) bytes of data." + "\\n" + "--- {" + com?.args?.[0] + "} ping statistics ---" + "\\n" + "3 packets transmitted, 0 received, 100% packet loss, time " + Math?.round?.(Math?.random?.() * 50 + 1975) + "ms";
                  this?.console?.setSystemAnswer?.(_loc4_);
                  this?.console?.closeRow?.();
               }
            }
         }
         else if(__eq(com?.name , "ifconfig"))
         {
            if(!(com?.args?.length > 0) || __eq(com?.args , undefined) || __eq(com?.args?.[0] , "eth0") && __eq(com?.args , 1))
            {
               _loc4_ = "eth0   Link encap:Ethernet  HWaddr 00:04:ED:57:B1:0B\\r       inet addr:192.168.100.5  Bcast:192.168.100.255  Mask:255.255.255.0\\r       UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1\\r       RX packets:2289172 errors:3 dropped:16 overruns:3 frame:0\\r       TX packets:1400364 errors:0 dropped:0 overruns:0 carrier:0\\r       collisions:0 txqueuelen:1000 \\r       RX bytes:3241591663 (3.0 GB)  TX bytes:114218439 (108.9 MB)\\r       Interrupt:19 Base address:0x2c00";
               this?.console?.setSystemAnswer?.(_loc4_);
               this?.console?.closeRow?.();
            }
            else if(!__eq(com?.args?.[0] , "eth0"))
            {
               this?.console?.setSystemAnswer?.(com?.args?.[0] + ": error fetching interface information: Device not found");
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.args?.[0] , "eth0") && (__eq(com?.args?.[1] , "down") || __eq(com?.args?.[1] , "up")))
            {
               this?.console?.setSystemAnswer?.("SIOCSIFFLAGS: Permission denied");
               this?.console?.closeRow?.();
            }
            else
            {
               _loc5_ = com?.args?.[1]?.split?.(".");
               if(_loc5_?.length < 4 && !__eq(com?.args?.[1] , "localhost"))
               {
                  this?.console?.setSystemAnswer?.("Try \`man ifconfig\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("SIOCSIFFLAGS: Permission denied");
                  this?.console?.closeRow?.();
               }
            }
         }
         else if(__eq(com?.name , "ls"))
         {
            if(!(com?.args?.lenght > 0))
            {
               _loc4_ = "pass.txt";
               this?.console?.setSystemAnswer?.(_loc4_);
               this?.console?.closeRow?.();
            }
            else
            {
               _loc4_ = "bash: ls: " + com?.args?.[0] + ": No such file or directory.";
               this?.console?.setSystemAnswer?.(_loc4_);
               this?.console?.closeRow?.();
            }
         }
         else if(__eq(com?.name , "ps"))
         {
            _loc4_ = "PID   TTY     TIME     CMD\\r3444  pts/1   00:00:00 bash\\r3501  pts/1   00:00:00 ps";
            this?.console?.setSystemAnswer?.(_loc4_);
            this?.console?.closeRow?.();
         }
         else if(__eq(com?.name , "sudo"))
         {
            if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
            {
               this?.console?.setSystemAnswer?.("usage: sudo <command>");
               this?.console?.closeRow?.();
            }
            else
            {
               this?.console?.setSu?.("[sudo] password for root:","sudo");
            }
         }
         else if(__eq(com?.name , "su"))
         {
            if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
            {
               this?.console?.setSu?.("Password:","su");
            }
            else
            {
               this?.console?.setSystemAnswer?.("Unknown id: " + com?.args?.[0]);
               this?.console?.closeRow?.();
            }
         }
         else if(__eq(com?.name , "chmod"))
         {
            if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
            {
               this?.console?.setSystemAnswer?.("Try \`man chmod\\' for more information.");
               this?.console?.closeRow?.();
            }
            else
            {
               this?.console?.setSystemAnswer?.("chmod: Permission denied");
               this?.console?.closeRow?.();
            }
         }
         else if(__eq(com?.name , "grep"))
         {
            if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
            {
               this?.console?.setSystemAnswer?.("Try \`man grep\\' for more information.");
               this?.console?.closeRow?.();
            }
            else
            {
               this?.console?.closeRow?.();
            }
         }
         else if(__eq(com?.name , "route"))
         {
            if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
            {
               _loc4_ = "Kernel IP routing table\\rDestination   Gateway       Genmask       Fl Metric R U Iface\\r192.168.100.0 *             255.255.255.0 U  0      0 0 eth0\\rdefault       192.168.100.1 0.0.0.0       UG 100    0 0 eth0";
               this?.console?.setSystemAnswer?.(_loc4_);
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.args?.[0] , "add"))
            {
               this?.console?.setSystemAnswer?.("SIOCADDRT: Operation not permitted");
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.args?.[0] , "del"))
            {
               this?.console?.setSystemAnswer?.("SIOCADDRT: Operation not permitted");
               this?.console?.closeRow?.();
            }
            else
            {
               this?.console?.setSystemAnswer?.("Try \`man route\\' for more information.");
               this?.console?.closeRow?.();
            }
         }
         else if(__eq(com?.name , "telnet"))
         {
            if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
            {
               this?.console?.setSystemAnswer?.("usage: telnet <host>");
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.args?.[0] , "192.168.100.10"))
            {
               this?.console?.setSystemAnswer?.("Trying 192.168.100.10...\\rConnected.");
               (this?.console?.keybord ?? __sink).sutype = "telnet";
               this?.console?.requestLogin?.();
            }
            else
            {
               _loc5_ = com?.args?.[1]?.split?.(".");
               if(_loc5_?.length < 4 && !__eq(com?.args?.[1] , "localhost"))
               {
                  this?.console?.setSystemAnswer?.("telnet: could not resolve " + com?.args?.[1] + ": Name or service not known");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("Trying " + com?.args?.[1] + "..." + "\\n" + "telnet: Unable to connect to remote host: Connection refused");
                  this?.console?.closeRow?.();
               }
            }
         }
         else if(__eq(com?.name , "ssh"))
         {
            if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
            {
               this?.console?.setSystemAnswer?.("Try \`man ssh\\' for more information.");
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.args?.length , 1))
            {
               if(__eq(com?.args?.[0] , "192.168.100.1"))
               {
                  (this?.console?.keybord ?? __sink).sutype = "ssh";
                  this?.console?.requestLogin?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.args?.length , 3) && __eq(com?.args?.[0] , "-l") && __eq(com?.args?.[2] , "192.168.100.1"))
            {
               (this?.console?.keybord ?? __sink).sutype = "ssh";
               this?.console?.requestPassword?.();
            }
            else
            {
               this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
               this?.console?.closeRow?.();
            }
         }
         else if(__eq(com?.name , "cd"))
         {
            if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
            {
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.args?.[0] , "..") || __eq(com?.args?.[0] , "/home/sysadmin/") || __eq(com?.args?.[0] , "/home/sysadmin"))
            {
               this?.console?.closeRow?.();
            }
            else
            {
               this?.console?.setSystemAnswer?.("-bash: cd: " + com?.args?.[0] + ": No such file or directory");
               this?.console?.closeRow?.();
            }
         }
         else if(__eq(com?.name , "apachectl"))
         {
            this?.console?.setSystemAnswer?.("-bash: apachectl: command not found");
            this?.console?.closeRow?.();
         }
      }
      else if(__eq(gameDriver?.nowLevel , 2))
      {
         if(__eq(com?.name , "ping"))
         {
            if(__eq(com?.args , undefined) || !(com?.args?.length > 0))
            {
               this?.console?.setSystemAnswer?.("Usage: ping destination");
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.args?.[0] , "192.168.100.5") || __eq(com?.args?.[0] , "192.168.100.1") || __eq(com?.args?.[0] , "192.168.100.10") || __eq(com?.args?.[0] , "192.168.100.11"))
            {
               this?.console?.setSystemAnswer?.("PING " + this?.command?.args?.[0] + " (" + this?.command?.args?.[0] + ") 56(84) bytes of data.");
               (this?.int ?? __sink).step = 0;
               (this?.int ?? __sink).counter = 0;
               (this?.int ?? __sink).ip = com?.args?.[0];
               (this?.int ?? __sink).console = this?.console;
               (this?.int ?? __sink).onEnterFrame = function()
               {
                  (this ?? __sink).counter++;
                  var _loc2_;
                  if(!(this?.counter < 15))
                  {
                     (this ?? __sink).counter = 0;
                     (this ?? __sink).step++;
                     if(__eq(this?.step , 1))
                     {
                        this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=1 ttl=64 time=1.66 ms");
                     }
                     else if(__eq(this?.step , 2))
                     {
                        this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=2 ttl=64 time=1.00 ms");
                     }
                     else if(__eq(this?.step , 3))
                     {
                        this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=3 ttl=64 time=1.00 ms");
                     }
                     else if(__eq(this?.step , 4))
                     {
                        (this ?? __sink).step = 0;
                        _loc2_ = "\\r--- 192.168.100.5 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                        this?.console?.setSystemAnswer?.(_loc2_);
                        this?.console?.closeRow?.();
                        delete this?.onEnterFrame;
                        this?.removeMovieClip?.();
                     }
                  }
               };
            }
            else if(__eq(com?.args?.[0] , "192.168.100.0") || __eq(com?.args?.[0] , "192.168.100.255") || __eq(com?.args?.[0] , "255.255.255.255"))
            {
               this?.console?.setSystemAnswer?.("Do you want to ping broadcast?");
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.args?.[0] , "0.0.0.0"))
            {
               this?.console?.setSystemAnswer?.("PING 0.0.0.0 (127.0.0.1) 56(84) bytes of data.");
               (this?.int ?? __sink).step = 0;
               (this?.int ?? __sink).counter = 0;
               (this?.int ?? __sink).ip = com?.args?.[0];
               (this?.int ?? __sink).console = this?.console;
               (this?.int ?? __sink).onEnterFrame = function()
               {
                  (this ?? __sink).counter++;
                  var _loc2_;
                  if(!(this?.counter < 15))
                  {
                     (this ?? __sink).counter = 0;
                     (this ?? __sink).step++;
                     if(__eq(this?.step , 1))
                     {
                        this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=1 ttl=64 time=0.049 ms");
                     }
                     else if(__eq(this?.step , 2))
                     {
                        this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=2 ttl=64 time=0.028 ms");
                     }
                     else if(__eq(this?.step , 3))
                     {
                        this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=3 ttl=64 time=0.030 ms");
                     }
                     else if(__eq(this?.step , 4))
                     {
                        (this ?? __sink).step = 0;
                        _loc2_ = "\\r--- 0.0.0.0 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                        this?.console?.setSystemAnswer?.(_loc2_);
                        this?.console?.closeRow?.();
                        delete this?.onEnterFrame;
                        this?.removeMovieClip?.();
                     }
                  }
               };
            }
            else if(__eq(com?.args?.[0] , "localhost"))
            {
               this?.console?.setSystemAnswer?.("PING localhost (127.0.0.1) 56(84) bytes of data.");
               (this?.int ?? __sink).step = 0;
               (this?.int ?? __sink).counter = 0;
               (this?.int ?? __sink).ip = com?.args?.[0];
               (this?.int ?? __sink).console = this?.console;
               (this?.int ?? __sink).onEnterFrame = function()
               {
                  (this ?? __sink).counter++;
                  var _loc2_;
                  if(!(this?.counter < 15))
                  {
                     (this ?? __sink).counter = 0;
                     (this ?? __sink).step++;
                     if(__eq(this?.step , 1))
                     {
                        this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=1 ttl=64 time=0.049 ms");
                     }
                     else if(__eq(this?.step , 2))
                     {
                        this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=2 ttl=64 time=0.028 ms");
                     }
                     else if(__eq(this?.step , 3))
                     {
                        this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=3 ttl=64 time=0.030 ms");
                     }
                     else if(__eq(this?.step , 4))
                     {
                        (this ?? __sink).step = 0;
                        _loc2_ = "\\r--- localhost ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                        this?.console?.setSystemAnswer?.(_loc2_);
                        this?.console?.closeRow?.();
                        delete this?.onEnterFrame;
                        this?.removeMovieClip?.();
                     }
                  }
               };
            }
            else if(__eq(com?.args?.[0] , "192.168.100.50") || __eq(com?.args?.[0] , "192.168.100.70") || __eq(com?.args?.[0] , "192.168.100.71") || __eq(com?.args?.[0] , "192.168.100.72") || __eq(com?.args?.[0] , "192.168.100.73") || __eq(com?.args?.[0] , "192.168.100.74") || __eq(com?.args?.[0] , "192.168.100.75"))
            {
               this?.console?.setSystemAnswer?.("PING " + com?.args?.[0] + " (" + com?.args?.[0] + ") 56(84) bytes of data.");
               (this?.int ?? __sink).step = 0;
               (this?.int ?? __sink).counter = 0;
               (this?.int ?? __sink).ip = com?.args?.[0];
               (this?.int ?? __sink).console = this?.console;
               (this?.int ?? __sink).onEnterFrame = function()
               {
                  (this ?? __sink).counter++;
                  var _loc2_;
                  if(!(this?.counter < 15))
                  {
                     (this ?? __sink).counter = 0;
                     (this ?? __sink).step++;
                     if(__eq(this?.step , 1))
                     {
                        this?.console?.setSystemAnswer?.("64 bytes from 192.168.100.5: icmp_seq=1 ttl=64 time=1.66 ms");
                     }
                     else if(__eq(this?.step , 2))
                     {
                        this?.console?.setSystemAnswer?.("64 bytes from 192.168.100.5: icmp_seq=2 ttl=64 time=1.00 ms");
                     }
                     else if(__eq(this?.step , 3))
                     {
                        this?.console?.setSystemAnswer?.("64 bytes from 192.168.100.5: icmp_seq=3 ttl=64 time=1.00 ms");
                     }
                     else if(__eq(this?.step , 4))
                     {
                        (this ?? __sink).step = 0;
                        _loc2_ = "\\r--- 192.168.100.5 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                        this?.console?.setSystemAnswer?.(_loc2_);
                        this?.console?.closeRow?.();
                        delete this?.onEnterFrame;
                        this?.removeMovieClip?.();
                     }
                  }
               };
            }
            else
            {
               _loc5_ = com?.args?.[0]?.split?.(".");
               if(_loc5_?.length < 4)
               {
                  this?.console?.setSystemAnswer?.("ping: unknown host " + com?.args?.[0]);
                  this?.console?.closeRow?.();
               }
               else if(__eq(_loc5_?.[0] , "192") && __eq(_loc5_?.[1] , "168") && __eq(_loc5_?.[2] , "100"))
               {
                  this?.console?.setSystemAnswer?.("PING 192.168.100." + _loc5_?.[3] + " (192.168.100." + _loc5_?.[3] + ") 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("From 192.168.100.5 icmp_seq=1 Destination Host Unreachable");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("From 192.168.100.5 icmp_seq=2 Destination Host Unreachable");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("From 192.168.100.5 icmp_seq=3 Destination Host Unreachable");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- 192.168.0.6 ping statistics ---\\r3 packets transmitted, 0 received, +3 errors, 100% packet loss, time 2999ms\\r, pipe 3";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else
               {
                  _loc4_ = "PING " + com?.args?.[0] + " (" + com?.args?.[0] + ") 56(84) bytes of data." + "\\n" + "--- {" + com?.args?.[0] + "} ping statistics ---" + "\\n" + "3 packets transmitted, 0 received, 100% packet loss, time " + Math?.round?.(Math?.random?.() * 50 + 1975) + "ms";
                  this?.console?.setSystemAnswer?.(_loc4_);
                  this?.console?.closeRow?.();
               }
            }
         }
         else if(__eq(com?.name , "ifconfig"))
         {
            if(!(com?.args?.length > 0) || __eq(com?.args , undefined) || __eq(com?.args?.[0] , "eth0") && __eq(com?.args , 1))
            {
               _loc4_ = "eth0   Link encap:Ethernet  HWaddr 00:04:ED:57:B1:0B\\r       inet addr:192.168.100.5  Bcast:192.168.100.255  Mask:255.255.255.0\\r       UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1\\r       RX packets:2289172 errors:3 dropped:16 overruns:3 frame:0\\r       TX packets:1400364 errors:0 dropped:0 overruns:0 carrier:0\\r       collisions:0 txqueuelen:1000 \\r       RX bytes:3241591663 (3.0 GB)  TX bytes:114218439 (108.9 MB)\\r       Interrupt:19 Base address:0x2c00";
               this?.console?.setSystemAnswer?.(_loc4_);
               this?.console?.closeRow?.();
            }
            else if(!__eq(com?.args?.[0] , "eth0"))
            {
               this?.console?.setSystemAnswer?.(com?.args?.[0] + ": error fetching interface information: Device not found");
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.args?.[0] , "eth0") && (__eq(com?.args?.[1] , "down") || __eq(com?.args?.[1] , "up")))
            {
               this?.console?.setSystemAnswer?.("SIOCSIFFLAGS: Permission denied");
               this?.console?.closeRow?.();
            }
            else
            {
               _loc5_ = com?.args?.[1]?.split?.(".");
               if(_loc5_?.length < 4 && !__eq(com?.args?.[1] , "localhost"))
               {
                  this?.console?.setSystemAnswer?.("Try \`man ifconfig\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("SIOCSIFFLAGS: Permission denied");
                  this?.console?.closeRow?.();
               }
            }
         }
         else if(__eq(com?.name , "ls"))
         {
            if(!(com?.args?.lenght > 0))
            {
               _loc4_ = "pass.txt";
               this?.console?.setSystemAnswer?.(_loc4_);
               this?.console?.closeRow?.();
            }
            else
            {
               _loc4_ = "bash: ls: " + com?.args?.[0] + ": No such file or directory.";
               this?.console?.setSystemAnswer?.(_loc4_);
               this?.console?.closeRow?.();
            }
         }
         else if(__eq(com?.name , "ps"))
         {
            _loc4_ = "PID   TTY     TIME     CMD\\r3444  pts/1   00:00:00 bash\\r3501  pts/1   00:00:00 ps";
            this?.console?.setSystemAnswer?.(_loc4_);
            this?.console?.closeRow?.();
         }
         else if(__eq(com?.name , "sudo"))
         {
            if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
            {
               this?.console?.setSystemAnswer?.("usage: sudo <command>");
               this?.console?.closeRow?.();
            }
            else
            {
               this?.console?.setSu?.("[sudo] password for root:","sudo");
            }
         }
         else if(__eq(com?.name , "su"))
         {
            if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
            {
               this?.console?.setSu?.("Password:","su");
            }
            else
            {
               this?.console?.setSystemAnswer?.("Unknown id: " + com?.args?.[0]);
               this?.console?.closeRow?.();
            }
         }
         else if(__eq(com?.name , "chmod"))
         {
            if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
            {
               this?.console?.setSystemAnswer?.("Try \`man chmod\\' for more information.");
               this?.console?.closeRow?.();
            }
            else
            {
               this?.console?.setSystemAnswer?.("chmod: Permission denied");
               this?.console?.closeRow?.();
            }
         }
         else if(__eq(com?.name , "grep"))
         {
            if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
            {
               this?.console?.setSystemAnswer?.("Try \`man grep\\' for more information.");
               this?.console?.closeRow?.();
            }
            else
            {
               this?.console?.closeRow?.();
            }
         }
         else if(__eq(com?.name , "route"))
         {
            if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
            {
               _loc4_ = "Kernel IP routing table\\rDestination   Gateway       Genmask       Fl Metric R U Iface\\r192.168.100.0 *             255.255.255.0 U  0      0 0 eth0\\rdefault       192.168.100.1 0.0.0.0       UG 100    0 0 eth0";
               this?.console?.setSystemAnswer?.(_loc4_);
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.args?.[0] , "add"))
            {
               this?.console?.setSystemAnswer?.("SIOCADDRT: Operation not permitted");
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.args?.[0] , "del"))
            {
               this?.console?.setSystemAnswer?.("SIOCADDRT: Operation not permitted");
               this?.console?.closeRow?.();
            }
            else
            {
               this?.console?.setSystemAnswer?.("Try \`man route\\' for more information.");
               this?.console?.closeRow?.();
            }
         }
         else if(__eq(com?.name , "telnet"))
         {
            if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
            {
               this?.console?.setSystemAnswer?.("usage: telnet <host>");
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.args?.[0] , "192.168.100.10") && !__eq(gameDriver?.etap , "two1"))
            {
               this?.console?.setSystemAnswer?.("Trying 192.168.100.10...\\rConnected.");
               (this?.console?.keybord ?? __sink).sutype = "telnet";
               this?.console?.requestLogin?.();
            }
            else if(__eq(com?.args?.[0] , "192.168.100.10"))
            {
               (this?.console?.keybord ?? __sink).behavior = keybordProcessor?.IDLE;
               this?.console?.setSystemAnswer?.("Trying 192.168.100.10...\\rConnected.");
               this?.console?.setSystemAnswerAnim?.("Login:");
               (this?.console?.keybord ?? __sink).sutype = "telnet";
               (this?.int ?? __sink).counter = 0;
               (this?.int ?? __sink).ip = com?.args?.[0];
               (this?.int ?? __sink).console = this?.console;
               (this?.int ?? __sink).step = "login";
               (this?.int ?? __sink).symb = 0;
               (this?.int ?? __sink).onEnterFrame = function()
               {
                  (this ?? __sink).counter++;
                  if(__eq(this?.step , "login"))
                  {
                     if(!(this?.counter < 2))
                     {
                        (this ?? __sink).counter = 0;
                        if(__eq(this?.symb , 0))
                        {
                           this?.console?.setSystemSymbolAnim?.("s");
                           (this ?? __sink).symb++;
                        }
                        else if(__eq(this?.symb , 1))
                        {
                           this?.console?.setSystemSymbolAnim?.("u");
                           (this ?? __sink).symb++;
                        }
                        else if(__eq(this?.symb , 2))
                        {
                           this?.console?.setSystemSymbolAnim?.("p");
                           (this ?? __sink).symb++;
                        }
                        else if(__eq(this?.symb , 3))
                        {
                           this?.console?.setSystemSymbolAnim?.("p");
                           (this ?? __sink).symb++;
                        }
                        else if(__eq(this?.symb , 4))
                        {
                           this?.console?.setSystemSymbolAnim?.("o");
                           (this ?? __sink).symb++;
                        }
                        else if(__eq(this?.symb , 5))
                        {
                           this?.console?.setSystemSymbolAnim?.("r");
                           (this ?? __sink).symb++;
                        }
                        else if(__eq(this?.symb , 6))
                        {
                           this?.console?.setSystemSymbolAnim?.("t");
                           this?.console?.setSystemAnswerAnim?.("Password:");
                           (this ?? __sink).symb = 0;
                           (this ?? __sink).step = "password";
                        }
                     }
                  }
                  else if(__eq(this?.step , "password"))
                  {
                     if(__eq(this?.counter , 20))
                     {
                        this?.console?.setSystemAnswer?.("Welcome to print management.\\r* Type \\"S\\" to view print spooler\\r* Type \\"C\\" to clear print spooler\\r* Type \\"Q\\" to close connection");
                        this?.console?.closeRow?.();
                        (this?.console?.keybord ?? __sink).behavior = keybordProcessor?.PRINTER;
                        delete this?.onEnterFrame?.();
                        this?.removeMovieClip?.();
                     }
                  }
               };
            }
            else
            {
               _loc5_ = com?.args?.[0]?.split?.(".");
               if(_loc5_?.length < 4 && !__eq(com?.args?.[0] , "localhost"))
               {
                  this?.console?.setSystemAnswer?.("telnet: could not resolve " + com?.args?.[0] + ": Name or service not known");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("Trying " + com?.args?.[0] + "..." + "\\n" + "telnet: Unable to connect to remote host: Connection refused");
                  this?.console?.closeRow?.();
               }
            }
         }
         else if(__eq(com?.name , "ssh"))
         {
            if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
            {
               this?.console?.setSystemAnswer?.("Try \`man ssh\\' for more information.");
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.args?.length , 1))
            {
               if(__eq(com?.args?.[0] , "192.168.100.1"))
               {
                  (this?.console?.keybord ?? __sink).sutype = "ssh";
                  this?.console?.requestLogin?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.args?.length , 3) && __eq(com?.args?.[0] , "-l") && __eq(com?.args?.[2] , "192.168.100.1"))
            {
               (this?.console?.keybord ?? __sink).sutype = "ssh";
               this?.console?.requestPassword?.();
            }
            else
            {
               this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
               this?.console?.closeRow?.();
            }
         }
         else if(__eq(com?.name , "cd"))
         {
            if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
            {
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.args?.[0] , "..") || __eq(com?.args?.[0] , "/home/sysadmin/") || __eq(com?.args?.[0] , "/home/sysadmin"))
            {
               this?.console?.closeRow?.();
            }
            else
            {
               this?.console?.setSystemAnswer?.("-bash: cd: " + com?.args?.[0] + ": No such file or directory");
               this?.console?.closeRow?.();
            }
         }
         else if(__eq(com?.name , "apachectl"))
         {
            this?.console?.setSystemAnswer?.("-bash: apachectl: command not found");
            this?.console?.closeRow?.();
         }
      }
   }
}

class levelCommands2
{









   constructor(cons, com)
   {
      (this ?? __sink).console = cons;
      (this ?? __sink).command = com;
      (this ?? __sink).int = _root?.createEmptyMovieClip?.("int",9045);
      var _loc5_;
      var _loc4_;
      if(__eq(gameDriver?.nowLevel , 3))
      {
         if(__eq(Console?.levelNowServer , "admin"))
         {
            if(__eq(com?.name , "ping"))
            {
               if(__eq(com?.args , undefined) || !(com?.args?.length > 0))
               {
                  this?.console?.setSystemAnswer?.("Usage: ping destination");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "192.168.100.5") || __eq(com?.args?.[0] , "192.168.100.1") || __eq(com?.args?.[0] , "192.168.100.10") || __eq(com?.args?.[0] , "192.168.100.11"))
               {
                  this?.console?.setSystemAnswer?.("PING " + this?.command?.args?.[0] + " (" + this?.command?.args?.[0] + ") 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=1 ttl=64 time=1.66 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=2 ttl=64 time=1.00 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=3 ttl=64 time=1.00 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- 192.168.100.5 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else if(__eq(com?.args?.[0] , "192.168.100.0") || __eq(com?.args?.[0] , "192.168.100.255") || __eq(com?.args?.[0] , "255.255.255.255"))
               {
                  this?.console?.setSystemAnswer?.("Do you want to ping broadcast?");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "0.0.0.0"))
               {
                  this?.console?.setSystemAnswer?.("PING 0.0.0.0 (127.0.0.1) 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=1 ttl=64 time=0.049 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=2 ttl=64 time=0.028 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=3 ttl=64 time=0.030 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- 0.0.0.0 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else if(__eq(com?.args?.[0] , "localhost"))
               {
                  this?.console?.setSystemAnswer?.("PING localhost (127.0.0.1) 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=1 ttl=64 time=0.049 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=2 ttl=64 time=0.028 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=3 ttl=64 time=0.030 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- localhost ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else if(__eq(com?.args?.[0] , "192.168.100.50") || __eq(com?.args?.[0] , "192.168.100.70") || __eq(com?.args?.[0] , "192.168.100.71") || __eq(com?.args?.[0] , "192.168.100.72") || __eq(com?.args?.[0] , "192.168.100.73") || __eq(com?.args?.[0] , "192.168.100.74") || __eq(com?.args?.[0] , "192.168.100.75"))
               {
                  this?.console?.setSystemAnswer?.("PING " + com?.args?.[0] + " (" + com?.args?.[0] + ") 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 192.168.100.5: icmp_seq=1 ttl=64 time=1.66 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 192.168.100.5: icmp_seq=2 ttl=64 time=1.00 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 192.168.100.5: icmp_seq=3 ttl=64 time=1.00 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- 192.168.100.5 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else
               {
                  _loc5_ = com?.args?.[0]?.split?.(".");
                  if(_loc5_?.length < 4)
                  {
                     this?.console?.setSystemAnswer?.("ping: unknown host " + com?.args?.[0]);
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(_loc5_?.[0] , "192") && __eq(_loc5_?.[1] , "168") && __eq(_loc5_?.[2] , "100"))
                  {
                     this?.console?.setSystemAnswer?.("PING 192.168.100." + _loc5_?.[3] + " (192.168.100." + _loc5_?.[3] + ") 56(84) bytes of data.");
                     (this?.int ?? __sink).step = 0;
                     (this?.int ?? __sink).counter = 0;
                     (this?.int ?? __sink).ip = com?.args?.[0];
                     (this?.int ?? __sink).console = this?.console;
                     (this?.int ?? __sink).onEnterFrame = function()
                     {
                        (this ?? __sink).counter++;
                        var _loc2_;
                        if(!(this?.counter < 15))
                        {
                           (this ?? __sink).counter = 0;
                           (this ?? __sink).step++;
                           if(__eq(this?.step , 1))
                           {
                              this?.console?.setSystemAnswer?.("From 192.168.100.5 icmp_seq=1 Destination Host Unreachable");
                           }
                           else if(__eq(this?.step , 2))
                           {
                              this?.console?.setSystemAnswer?.("From 192.168.100.5 icmp_seq=2 Destination Host Unreachable");
                           }
                           else if(__eq(this?.step , 3))
                           {
                              this?.console?.setSystemAnswer?.("From 192.168.100.5 icmp_seq=3 Destination Host Unreachable");
                           }
                           else if(__eq(this?.step , 4))
                           {
                              (this ?? __sink).step = 0;
                              _loc2_ = "\\r--- 192.168.0.6 ping statistics ---\\r3 packets transmitted, 0 received, +3 errors, 100% packet loss, time 2999ms\\r, pipe 3";
                              this?.console?.setSystemAnswer?.(_loc2_);
                              this?.console?.closeRow?.();
                              delete this?.onEnterFrame;
                              this?.removeMovieClip?.();
                           }
                        }
                     };
                  }
                  else
                  {
                     _loc4_ = "PING " + com?.args?.[0] + " (" + com?.args?.[0] + ") 56(84) bytes of data." + "\\n" + "--- {" + com?.args?.[0] + "} ping statistics ---" + "\\n" + "3 packets transmitted, 0 received, 100% packet loss, time " + Math?.round?.(Math?.random?.() * 50 + 1975) + "ms";
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ifconfig"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined) || __eq(com?.args?.[0] , "eth0") && __eq(com?.args , 1))
               {
                  _loc4_ = "eth0   Link encap:Ethernet  HWaddr 00:04:ED:57:B1:0B\\r       inet addr:192.168.100.5  Bcast:192.168.100.255  Mask:255.255.255.0\\r       UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1\\r       RX packets:2289172 errors:3 dropped:16 overruns:3 frame:0\\r       TX packets:1400364 errors:0 dropped:0 overruns:0 carrier:0\\r       collisions:0 txqueuelen:1000 \\r       RX bytes:3241591663 (3.0 GB)  TX bytes:114218439 (108.9 MB)\\r       Interrupt:19 Base address:0x2c00";
                  this?.console?.setSystemAnswer?.(_loc4_);
                  this?.console?.closeRow?.();
               }
               else if(!__eq(com?.args?.[0] , "eth0"))
               {
                  this?.console?.setSystemAnswer?.(com?.args?.[0] + ": error fetching interface information: Device not found");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "eth0") && (__eq(com?.args?.[1] , "down") || __eq(com?.args?.[1] , "up")))
               {
                  this?.console?.setSystemAnswer?.("SIOCSIFFLAGS: Permission denied");
                  this?.console?.closeRow?.();
               }
               else
               {
                  _loc5_ = com?.args?.[1]?.split?.(".");
                  if(_loc5_?.length < 4 && !__eq(com?.args?.[1] , "localhost"))
                  {
                     this?.console?.setSystemAnswer?.("Try \`man ifconfig\\' for more information.");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("SIOCSIFFLAGS: Permission denied");
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ls"))
            {
               if(!(com?.args?.lenght > 0))
               {
                  _loc4_ = "pass.txt";
                  this?.console?.setSystemAnswer?.(_loc4_);
                  this?.console?.closeRow?.();
               }
               else
               {
                  _loc4_ = "bash: ls: " + com?.args?.[0] + ": No such file or directory.";
                  this?.console?.setSystemAnswer?.(_loc4_);
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "ps"))
            {
               _loc4_ = "PID   TTY     TIME     CMD\\r3444  pts/1   00:00:00 bash\\r3501  pts/1   00:00:00 ps";
               this?.console?.setSystemAnswer?.(_loc4_);
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.name , "sudo"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("usage: sudo <command>");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSu?.("[sudo] password for root:","sudo");
               }
            }
            else if(__eq(com?.name , "su"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSu?.("Password:","su");
               }
               else
               {
                  this?.console?.setSystemAnswer?.("Unknown id: " + com?.args?.[0]);
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "chmod"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man chmod\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("chmod: Permission denied");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "grep"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man grep\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "route"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  _loc4_ = "Kernel IP routing table\\rDestination   Gateway       Genmask       Fl Metric R U Iface\\r192.168.100.0 *             255.255.255.0 U  0      0 0 eth0\\rdefault       192.168.100.1 0.0.0.0       UG 100    0 0 eth0";
                  this?.console?.setSystemAnswer?.(_loc4_);
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "add"))
               {
                  this?.console?.setSystemAnswer?.("SIOCADDRT: Operation not permitted");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "del"))
               {
                  this?.console?.setSystemAnswer?.("SIOCADDRT: Operation not permitted");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("Try \`man route\\' for more information.");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "telnet"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("usage: telnet <host>");
                  this?.console?.closeRow?.();
               }
               else
               {
                  _loc5_ = com?.args?.[0]?.split?.(".");
                  if(_loc5_?.length < 4 && !__eq(com?.args?.[0] , "localhost"))
                  {
                     this?.console?.setSystemAnswer?.("telnet: could not resolve " + com?.args?.[0] + ": Name or service not known");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("Trying " + com?.args?.[0] + "..." + "\\n" + "telnet: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ssh"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man ssh\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.length , 1))
               {
                  if(__eq(com?.args?.[0] , "192.168.100.1"))
                  {
                     (this?.console?.keybord ?? __sink).behavior = keybordProcessor?.IDLE;
                     this?.console?.setSystemAnswerAnim?.("Login:");
                     (this?.console?.keybord ?? __sink).sutype = "telnet";
                     (this?.int ?? __sink).counter = 0;
                     (this?.int ?? __sink).ip = com?.args?.[0];
                     (this?.int ?? __sink).console = this?.console;
                     (this?.int ?? __sink).step = "login";
                     (this?.int ?? __sink).symb = 0;
                     (this?.int ?? __sink).onEnterFrame = function()
                     {
                        (this ?? __sink).counter++;
                        if(__eq(this?.step , "login"))
                        {
                           if(!(this?.counter < 2))
                           {
                              (this ?? __sink).counter = 0;
                              if(__eq(this?.symb , 0))
                              {
                                 this?.console?.setSystemSymbolAnim?.("a");
                                 (this ?? __sink).symb++;
                              }
                              else if(__eq(this?.symb , 1))
                              {
                                 this?.console?.setSystemSymbolAnim?.("d");
                                 (this ?? __sink).symb++;
                              }
                              else if(__eq(this?.symb , 2))
                              {
                                 this?.console?.setSystemSymbolAnim?.("m");
                                 this?.console?.setSystemAnswerAnim?.("Password:");
                                 (this ?? __sink).symb = 0;
                                 (this ?? __sink).step = "password";
                              }
                           }
                        }
                        else if(__eq(this?.step , "password"))
                        {
                           if(__eq(this?.counter , 20))
                           {
                              this?.console?.changeServer?.("serv1");
                              this?.console?.closeRow?.();
                              delete this?.onEnterFrame?.();
                              this?.removeMovieClip?.();
                           }
                        }
                     };
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
               else if(__eq(com?.args?.length , 2))
               {
                  if(__eq(com?.args?.[0] , "-l"))
                  {
                     if(__eq(com?.args?.[1] , "192.168.100.1"))
                     {
                        (this?.console?.keybord ?? __sink).sutype = "ssh";
                        this?.console?.requestPassword?.();
                     }
                     else
                     {
                        this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                        this?.console?.closeRow?.();
                     }
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
               else if(__eq(com?.args?.length , 3))
               {
                  if(__eq(com?.args?.[0] , "-l") && __eq(com?.args?.[1] , "adm") && __eq(com?.args?.[2] , "192.168.100.1"))
                  {
                     (this?.console?.keybord ?? __sink).behavior = keybordProcessor?.IDLE;
                     this?.console?.setSystemAnswerAnim?.("Password:");
                     (this?.console?.keybord ?? __sink).sutype = "telnet";
                     (this?.int ?? __sink).counter = 0;
                     (this?.int ?? __sink).ip = com?.args?.[0];
                     (this?.int ?? __sink).console = this?.console;
                     (this?.int ?? __sink).step = "password";
                     (this?.int ?? __sink).symb = 0;
                     (this?.int ?? __sink).onEnterFrame = function()
                     {
                        (this ?? __sink).counter++;
                        if(__eq(this?.step , "password"))
                        {
                           if(__eq(this?.counter , 20))
                           {
                              this?.console?.changeServer?.("serv1");
                              this?.console?.closeRow?.();
                              delete this?.onEnterFrame?.();
                              this?.removeMovieClip?.();
                           }
                        }
                     };
                  }
                  else if(__eq(com?.args?.[0] , "-l") && !__eq(com?.args?.[1] , "adm") && __eq(com?.args?.[2] , "192.168.100.1"))
                  {
                     (this?.console?.keybord ?? __sink).sutype = "ssh";
                     this?.console?.requestPassword?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
               else
               {
                  this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "cd"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "..") || __eq(com?.args?.[0] , "/home/sysadmin/") || __eq(com?.args?.[0] , "/home/sysadmin"))
               {
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("-bash: cd: " + com?.args?.[0] + ": No such file or directory");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "apachectl"))
            {
               this?.console?.setSystemAnswer?.("-bash: apachectl: command not found");
               this?.console?.closeRow?.();
            }
         }
         else if(__eq(Console?.levelNowServer , "serv1"))
         {
            if(__eq(com?.name , "ping"))
            {
               if(__eq(com?.args , undefined) || !(com?.args?.length > 0))
               {
                  this?.console?.setSystemAnswer?.("Usage: ping destination");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "192.168.100.5") || __eq(com?.args?.[0] , "192.168.100.1") || __eq(com?.args?.[0] , "192.168.100.10") || __eq(com?.args?.[0] , "192.168.100.11"))
               {
                  if(__eq(Console?.level3_eth1 , true))
                  {
                     this?.console?.setSystemAnswer?.("PING " + this?.command?.args?.[0] + " (" + this?.command?.args?.[0] + ") 56(84) bytes of data.");
                     (this?.int ?? __sink).step = 0;
                     (this?.int ?? __sink).counter = 0;
                     (this?.int ?? __sink).ip = com?.args?.[0];
                     (this?.int ?? __sink).console = this?.console;
                     (this?.int ?? __sink).onEnterFrame = function()
                     {
                        (this ?? __sink).counter++;
                        var _loc2_;
                        if(!(this?.counter < 15))
                        {
                           (this ?? __sink).counter = 0;
                           (this ?? __sink).step++;
                           if(__eq(this?.step , 1))
                           {
                              this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=1 ttl=64 time=1.66 ms");
                           }
                           else if(__eq(this?.step , 2))
                           {
                              this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=2 ttl=64 time=1.00 ms");
                           }
                           else if(__eq(this?.step , 3))
                           {
                              this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=3 ttl=64 time=1.00 ms");
                           }
                           else if(__eq(this?.step , 4))
                           {
                              (this ?? __sink).step = 0;
                              _loc2_ = "\\r--- 192.168.100.5 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                              this?.console?.setSystemAnswer?.(_loc2_);
                              this?.console?.closeRow?.();
                              delete this?.onEnterFrame;
                              this?.removeMovieClip?.();
                           }
                        }
                     };
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("connect: Network is unreachable");
                     this?.console?.closeRow?.();
                  }
               }
               else if(__eq(com?.args?.[0] , "192.168.100.0") || __eq(com?.args?.[0] , "192.168.100.255") || __eq(com?.args?.[0] , "255.255.255.255"))
               {
                  if(__eq(Console?.level3_eth1 , true))
                  {
                     this?.console?.setSystemAnswer?.("Do you want to ping broadcast?");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("connect: Network is unreachable");
                     this?.console?.closeRow?.();
                  }
               }
               if(__eq(com?.args , undefined) || !(com?.args?.length > 0))
               {
                  this?.console?.setSystemAnswer?.("Usage: ping destination");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "255.255.255.255"))
               {
                  this?.console?.setSystemAnswer?.("Do you want to ping broadcast?");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "0.0.0.0"))
               {
                  this?.console?.setSystemAnswer?.("PING 0.0.0.0 (127.0.0.1) 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=1 ttl=64 time=0.049 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=2 ttl=64 time=0.028 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=3 ttl=64 time=0.030 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- 0.0.0.0 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else if(__eq(com?.args?.[0] , "localhost"))
               {
                  this?.console?.setSystemAnswer?.("PING localhost (127.0.0.1) 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=1 ttl=64 time=0.049 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=2 ttl=64 time=0.028 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=3 ttl=64 time=0.030 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- localhost ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else
               {
                  _loc5_ = com?.args?.[0]?.split?.(".");
                  if(_loc5_?.length < 4)
                  {
                     this?.console?.setSystemAnswer?.("ping: unknown host " + com?.args?.[0]);
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(_loc5_?.[0] , "192") && __eq(_loc5_?.[1] , "168"))
                  {
                     this?.console?.setSystemAnswer?.("Network is unreachable");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     _loc4_ = "PING " + com?.args?.[0] + " (" + com?.args?.[0] + ") 56(84) bytes of data." + "\\n" + "--- {" + com?.args?.[0] + "} ping statistics ---" + "\\n" + "3 packets transmitted, 0 received, 100% packet loss, time " + Math?.round?.(Math?.random?.() * 50 + 1975) + "ms";
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ifconfig"))
            {
               if(__eq(com?.args?.[0] , "eth1") && __eq(com?.args , 1))
               {
                  if(__eq(Console?.level3_eth0 , true))
                  {
                     _loc4_ = "eth1   Link encap:Ethernet  HWaddr 00:1D:60:57:61:2С  \\r  inet addr:192.168.100.1  Bcast:192.168.100.255  Mask:255.255.255.0\\r  UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1\\r  RX packets:40779 errors:0 dropped:0 overruns:0 frame:0\\r  TX packets:26642 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:36111153 (34.4 MB)  TX bytes:2450486 (2.3 MB)\\r  Interrupt:19 Base address:0x4c00";
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(Console?.level3_eth0 , false))
                  {
                     _loc4_ = "eth1   Link encap:Ethernet  HWaddr 00:1D:60:57:61:2С  \\r  inet addr:192.168.100.1  Bcast:192.168.100.255  Mask:255.255.255.0\\r  BROADCAST MULTICAST  MTU:1500  Metric:1\\r  RX packets:40779 errors:0 dropped:0 overruns:0 frame:0\\r  TX packets:26642 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:36111153 (34.4 MB)  TX bytes:2450486 (2.3 MB)\\r  Interrupt:19 Base address:0x4c00";
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
               }
               else if(__eq(com?.args?.[0] , "eth0") && __eq(com?.args , 1))
               {
                  if(__eq(Console?.level3_eth1 , false))
                  {
                     _loc4_ = "eth0   Link encap:Ethernet  HWaddr 00:1D:60:30:21:A2  \\r  inet addr:192.168.0.17  Bcast:192.168.0.255  Mask:255.255.255.0\\r  BROADCAST MULTICAST  MTU:1500  Metric:1\\r  RX packets:877 errors:0 dropped:0 overruns:0 frame:0\\r  TX packets:350 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:334151 (3.5 MB)  TX bytes:24504 (1.1 MB)\\r  Interrupt:19 Base address:0x4c00";
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(Console?.level3_eth1 , true))
                  {
                     _loc4_ = "eth0   Link encap:Ethernet  HWaddr 00:1D:60:30:21:A2  \\r  inet addr:192.168.0.17  Bcast:192.168.0.255  Mask:255.255.255.0\\r  UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1\\r  RX packets:877 errors:0 dropped:0 overruns:0 frame:0\\r  TX packets:350 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:334151 (3.5 MB)  TX bytes:24504 (1.1 MB)\\r  Interrupt:19 Base address:0x4c00";
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
               }
               else if(!(com?.args?.length > 0) || __eq(com?.args , undefined) || __eq(com?.args?.[0] , "-a"))
               {
                  if(__eq(Console?.level3_eth0 , false) && __eq(Console?.level3_eth1 , true))
                  {
                     _loc4_ = "eth1   Link encap:Ethernet  HWaddr 00:1D:60:57:61:2С  \\r  inet addr:192.168.100.1  Bcast:192.168.100.255  Mask:255.255.255.0\\r  UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1\\r  RX packets:40779 errors:0 dropped:0 overruns:0 frame:0\\r  TX packets:26642 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:36111153 (34.4 MB)  TX bytes:2450486 (2.3 MB)\\r  Interrupt:19 Base address:0x4c00";
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(Console?.level3_eth0 , false) && __eq(Console?.level3_eth1 , false))
                  {
                     _loc4_ = "eth1   Link encap:Ethernet  HWaddr 00:1D:60:57:61:2С  \\r  inet addr:192.168.100.1  Bcast:192.168.100.255  Mask:255.255.255.0\\r  BROADCAST MULTICAST  MTU:1500  Metric:1\\r  RX packets:40779 errors:0 dropped:0 overruns:0 frame:0\\r  TX packets:26642 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:36111153 (34.4 MB)  TX bytes:2450486 (2.3 MB)\\r  Interrupt:19 Base address:0x4c00";
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(Console?.level3_eth0 , true) && __eq(Console?.level3_eth1 , false))
                  {
                     _loc4_ = "eth1   Link encap:Ethernet  HWaddr 00:1D:60:57:61:2С  \\r  inet addr:192.168.100.1  Bcast:192.168.100.255  Mask:255.255.255.0\\r  BROADCAST MULTICAST  MTU:1500  Metric:1\\r  RX packets:40779 errors:0 dropped:0 overruns:0 frame:0\\r  TX packets:26642 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:36111153 (34.4 MB)  TX bytes:2450486 (2.3 MB)\\r  Interrupt:19 Base address:0x4c00";
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(Console?.level3_eth0 , true) && __eq(Console?.level3_eth1 , true))
                  {
                     _loc4_ = "eth1   Link encap:Ethernet  HWaddr 00:1D:60:57:61:2С  \\r  inet addr:192.168.100.1  Bcast:192.168.100.255  Mask:255.255.255.0\\r  UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1\\r  RX packets:40779 errors:0 dropped:0 overruns:0 frame:0\\r  TX packets:26642 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:36111153 (34.4 MB)  TX bytes:2450486 (2.3 MB)\\r  Interrupt:19 Base address:0x4c00";
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
               }
               else if(!__eq(com?.args?.[0] , "eth0") && !__eq(com?.args?.[0] , "eth1"))
               {
                  this?.console?.setSystemAnswer?.(com?.args?.[0] + ": error fetching interface information: Device not found");
                  this?.console?.closeRow?.();
               }
               else if((__eq(com?.args?.[0] , "eth0") || __eq(com?.args?.[0] , "eth1")) && (__eq(com?.args?.[1] , "down") || __eq(com?.args?.[1] , "up")))
               {
                  this?.console?.setSystemAnswer?.("SIOCSIFFLAGS: Permission denied");
                  this?.console?.closeRow?.();
               }
               else
               {
                  _loc5_ = com?.args?.[1]?.split?.(".");
                  if(_loc5_?.length < 4 && !__eq(com?.args?.[1] , "localhost"))
                  {
                     this?.console?.setSystemAnswer?.("Try \`man ifconfig\\' for more information.");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("SIOCSIFFLAGS: Permission denied");
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ls"))
            {
               _loc4_ = "pidgin-guifications_2.14-3_i386.deb\\r??????? - black.mp3\\r??????? - black normal.mp3 \\r??????? - cemetary.mp3 \\r??????? - ? ?????? ? ????.mp3 \\r????????? - ? ????????? ??? ??????.mp3 \\r??????? - ?? ????.mp3 \\r??????? - ???? ? ???????.mp3 \\r??????? - ????? ? ????????????.mp3 \\r??????? - ????? ?????.mp3 \\r??????? - ????? ????.mp3 \\r??????? - ????? ????.mp3 \\r??????? - ?????????.mp3 \\r??????? - ????????????.mp3 \\r??????? - ??????????.mp3 \\r??????? - ??????????? ????.mp3 \\r??????? - ????????? ??.mp3 \\r??????? - ????????? ??? ??????.mp3 \\r??????? - ?????????????.mp3 \\r??????? - ???????????????3.mp3 \\r??????? - ????????? zsc.mp3 \\r??????? - ?????.mp3 \\r??????? - ?????.mp3 \\r??????? - redivider.mp3 \\r??????? - Waiting for tomorrow.mp3 \\r??? ?????? - SHAKE.mp3 \\r??????? - ??? ???? ? ???????.mp3 \\r??????? - ????? ???.mp3 \\r??????? - ??????.mp3 \\r??????? - ?????.mp3 \\r??????? - ?????.mp3";
               this?.console?.setSystemAnswer?.(_loc4_);
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.name , "ps"))
            {
               _loc4_ = "PID   TTY     TIME     CMD\\r3444  pts/1   00:00:00 bash\\r3501  pts/1   00:00:00 ps";
               this?.console?.setSystemAnswer?.(_loc4_);
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.name , "sudo"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("usage: sudo <command>");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "ifconfig"))
               {
                  if(__eq(com?.args?.[1] , "eth1") && __eq(com?.args?.length , 2))
                  {
                     if(__eq(Console?.level3_eth1 , true))
                     {
                        _loc4_ = "eth1   Link encap:Ethernet  HWaddr 00:1D:60:57:61:2С  \\r  inet addr:192.168.100.1  Bcast:192.168.100.255  Mask:255.255.255.0\\r  UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1\\r  RX packets:40779 errors:0 dropped:0 overruns:0 frame:0\\r  TX packets:26642 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:36111153 (34.4 MB)  TX bytes:2450486 (2.3 MB)\\r  Interrupt:19 Base address:0x4c00";
                        this?.console?.setSystemAnswer?.(_loc4_);
                        this?.console?.closeRow?.();
                     }
                     else if(__eq(Console?.level3_eth1 , false))
                     {
                        _loc4_ = "eth1   Link encap:Ethernet  HWaddr 00:1D:60:57:61:2С  \\r  inet addr:192.168.100.1  Bcast:192.168.100.255  Mask:255.255.255.0\\r  BROADCAST MULTICAST  MTU:1500  Metric:1\\r  RX packets:40779 errors:0 dropped:0 overruns:0 frame:0\\r  TX packets:26642 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:36111153 (34.4 MB)  TX bytes:2450486 (2.3 MB)\\r  Interrupt:19 Base address:0x4c00";
                        this?.console?.setSystemAnswer?.(_loc4_);
                        this?.console?.closeRow?.();
                     }
                     else
                     {
                        this?.console?.closeRow?.();
                     }
                  }
                  else if(__eq(com?.args?.[1] , "eth0") && __eq(com?.args?.length , 2))
                  {
                     if(__eq(Console?.level3_eth0 , false))
                     {
                        _loc4_ = "eth0   Link encap:Ethernet  HWaddr 00:1D:60:30:21:A2  \\r  inet addr:192.168.0.17  Bcast:192.168.0.255  Mask:255.255.255.0\\r  BROADCAST MULTICAST  MTU:1500  Metric:1\\r  RX packets:877 errors:0 dropped:0 overruns:0 frame:0\\r  TX packets:350 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:334151 (3.5 MB)  TX bytes:24504 (1.1 MB)\\r  Interrupt:19 Base address:0x4c00";
                        this?.console?.setSystemAnswer?.(_loc4_);
                        this?.console?.closeRow?.();
                     }
                     else if(__eq(Console?.level3_eth0 , true))
                     {
                        _loc4_ = "eth0   Link encap:Ethernet  HWaddr 00:1D:60:30:21:A2  \\r  inet addr:192.168.0.17  Bcast:192.168.0.255  Mask:255.255.255.0\\r  UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1\\r  RX packets:877 errors:0 dropped:0 overruns:0 frame:0\\r  TX packets:350 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:334151 (3.5 MB)  TX bytes:24504 (1.1 MB)\\r  Interrupt:19 Base address:0x4c00";
                        this?.console?.setSystemAnswer?.(_loc4_);
                        this?.console?.closeRow?.();
                     }
                     else
                     {
                        this?.console?.closeRow?.();
                     }
                  }
                  else if(__eq(com?.args?.[1] , "-a"))
                  {
                     if(__eq(Console?.level3_eth0 , false) && __eq(Console?.level3_eth1 , true))
                     {
                        _loc4_ = "eth0   Link encap:Ethernet  HWaddr 00:1D:60:30:21:A2  \\r  inet addr:192.168.0.17  Bcast:192.168.0.255  Mask:255.255.255.0\\r  BROADCAST MULTICAST  MTU:1500  Metric:1\\r  RX packets:877 errors:0 dropped:0 overruns:0 frame:0\\r  TX packets:350 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:334151 (3.5 MB)  TX bytes:24504 (1.1 MB)\\r  Interrupt:19 Base address:0x4c00\\reth1   Link encap:Ethernet  HWaddr 00:1D:60:57:61:2С  \\r  inet addr:192.168.100.1  Bcast:192.168.100.255  Mask:255.255.255.0\\r  UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1\\r  RX packets:40779 errors:0 dropped:0 overruns:0 frame:0\\r  TX packets:26642 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:36111153 (34.4 MB)  TX bytes:2450486 (2.3 MB)\\r  Interrupt:19 Base address:0x4c00";
                        this?.console?.setSystemAnswer?.(_loc4_);
                        this?.console?.closeRow?.();
                     }
                     else if(__eq(Console?.level3_eth0 , false) && __eq(Console?.level3_eth1 , false))
                     {
                        _loc4_ = "eth0   Link encap:Ethernet  HWaddr 00:1D:60:30:21:A2  \\r  inet addr:192.168.0.17  Bcast:192.168.0.255  Mask:255.255.255.0\\r  BROADCAST MULTICAST  MTU:1500  Metric:1\\r  RX packets:877 errors:0 dropped:0 overruns:0 frame:0\\r  TX packets:350 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:334151 (3.5 MB)  TX bytes:24504 (1.1 MB)\\r  Interrupt:19 Base address:0x4c00\\reth1   Link encap:Ethernet  HWaddr 00:1D:60:57:61:2С  \\r  inet addr:192.168.100.1  Bcast:192.168.100.255  Mask:255.255.255.0\\r  BROADCAST MULTICAST  MTU:1500  Metric:1\\r  RX packets:40779 errors:0 dropped:0 overruns:0 frame:0\\r  TX packets:26642 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:36111153 (34.4 MB)  TX bytes:2450486 (2.3 MB)\\r  Interrupt:19 Base address:0x4c00";
                        this?.console?.setSystemAnswer?.(_loc4_);
                        this?.console?.closeRow?.();
                     }
                     else if(__eq(Console?.level3_eth0 , true) && __eq(Console?.level3_eth1 , false))
                     {
                        _loc4_ = "eth0   Link encap:Ethernet  HWaddr 00:1D:60:30:21:A2  \\r  inet addr:192.168.0.17  Bcast:192.168.0.255  Mask:255.255.255.0\\r  UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1\\r  RX packets:877 errors:0 dropped:0 overruns:0 frame:0\\r  TX packets:350 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:334151 (3.5 MB)  TX bytes:24504 (1.1 MB)\\r  Interrupt:19 Base address:0x4c00\\reth1   Link encap:Ethernet  HWaddr 00:1D:60:57:61:2С  \\r  inet addr:192.168.100.1  Bcast:192.168.100.255  Mask:255.255.255.0\\r  BROADCAST MULTICAST  MTU:1500  Metric:1\\r  RX packets:40779 errors:0 dropped:0 overruns:0 frame:0\\r  TX packets:26642 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:36111153 (34.4 MB)  TX bytes:2450486 (2.3 MB)\\r  Interrupt:19 Base address:0x4c00";
                        this?.console?.setSystemAnswer?.(_loc4_);
                        this?.console?.closeRow?.();
                     }
                     else if(__eq(Console?.level3_eth0 , true) && __eq(Console?.level3_eth1 , true))
                     {
                        _loc4_ = "eth0   Link encap:Ethernet  HWaddr 00:1D:60:30:21:A2  \\r  inet addr:192.168.0.17  Bcast:192.168.0.255  Mask:255.255.255.0\\r  UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1\\r  RX packets:877 errors:0 dropped:0 overruns:0 frame:0\\r  TX packets:350 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:334151 (3.5 MB)  TX bytes:24504 (1.1 MB)\\r  Interrupt:19 Base address:0x4c00\\reth1   Link encap:Ethernet  HWaddr 00:1D:60:57:61:2С  \\r  inet addr:192.168.100.1  Bcast:192.168.100.255  Mask:255.255.255.0\\r  UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1\\r  RX packets:40779 errors:0 dropped:0 overruns:0 frame:0\\r  TX packets:26642 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:36111153 (34.4 MB)  TX bytes:2450486 (2.3 MB)\\r  Interrupt:19 Base address:0x4c00";
                        this?.console?.setSystemAnswer?.(_loc4_);
                        this?.console?.closeRow?.();
                     }
                     else
                     {
                        this?.console?.closeRow?.();
                     }
                  }
                  else if(!__eq(com?.args?.[1] , "eth0") && !__eq(com?.args?.[1] , "eth1"))
                  {
                     this?.console?.setSystemAnswer?.(com?.args?.[0] + ": error fetching interface information: Device not found");
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(com?.args?.[1] , "eth0") && __eq(com?.args?.[2] , "up"))
                  {
                     (Console ?? __sink).level3_eth0 = true;
                     (Console ?? __sink).level3_route = true;
                     if(__eq(gameDriver?.etap , "three1"))
                     {
                        gameDriver?.endOfLevel?.(3);
                     }
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(com?.args?.[1] , "eth0") && __eq(com?.args?.[2] , "down"))
                  {
                     (Console ?? __sink).level3_eth0 = false;
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(com?.args?.[1] , "eth1") && __eq(com?.args?.[2] , "up"))
                  {
                     (Console ?? __sink).level3_eth1 = true;
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(com?.args?.[1] , "eth1") && __eq(com?.args?.[2] , "down"))
                  {
                     (Console ?? __sink).level3_eth1 = false;
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(com?.args?.[1] , "eth0") && __eq(com?.args?.[2] , "192.168.0.17") && __eq(com?.args?.[3] , "netmask") && __eq(com?.args?.[4] , "255.255.255.240") && __eq(com?.args?.[5] , "gw") && __eq(com?.args?.[6] , "192.168 0.26") && __eq(com?.args?.[7] , "up"))
                  {
                     if(__eq(gameDriver?.etap , "three1"))
                     {
                        gameDriver?.endOfLevel?.(3);
                     }
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(com?.args?.[1] , "eth0") && __eq(com?.args?.[2] , "192.168.0.17") && __eq(com?.args?.[3] , "netmask") && __eq(com?.args?.[4] , "255.255.255.240") && __eq(com?.args?.[5] , "up"))
                  {
                     if(__eq(gameDriver?.etap , "three1"))
                     {
                        gameDriver?.endOfLevel?.(3);
                     }
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(com?.args?.[1] , "eth0") && __eq(com?.args?.[2] , "192.168.0.17") && __eq(com?.args?.[3] , "netmask") && __eq(com?.args?.[4] , "255.255.255.240"))
                  {
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(com?.args?.[1] , "eth0") && __eq(com?.args?.[2] , "192.168.0.17"))
                  {
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     _loc5_ = com?.args?.[1]?.split?.(".");
                     if(_loc5_?.length < 4 && !__eq(com?.args?.[1] , "localhost"))
                     {
                        this?.console?.setSystemAnswer?.("Try \`man ifconfig\\' for more information.");
                        this?.console?.closeRow?.();
                     }
                     else
                     {
                        this?.console?.setSystemAnswer?.("SIOCSIFFLAGS: Permission denied");
                        this?.console?.closeRow?.();
                     }
                  }
               }
               else if(__eq(com?.args?.[0] , "route"))
               {
                  if(__eq(com?.args?.length , 1))
                  {
                     if(__eq(Console?.level3_eth0 , true) && __eq(Console?.level3_eth1 , true))
                     {
                        _loc4_ = "Kernel IP routing table\\rDestination   Gateway      Genmask       Fl Metric R U Iface\\r192.168.0.0   *            255.255.255.0 U  0      0 0 eth0\\r192.168.100.0 *            255.255.0.0   U  1000   0 0 eth1";
                        if(Console?.level3_route)
                        {
                           _loc4_ += "default       192.168.0.26 0.0.0.0       UG 0      0 0 eth0";
                        }
                        this?.console?.setSystemAnswer?.(_loc4_);
                        this?.console?.closeRow?.();
                     }
                     else if(__eq(Console?.level3_eth0 , false) && __eq(Console?.level3_eth1 , true))
                     {
                        _loc4_ = "Kernel IP routing table\\rDestination   Gateway      Genmask     Fl Metric R U Iface\\r192.168.100.0 *            255.255.0.0 U  1000   0 0 eth1";
                        if(Console?.level3_route)
                        {
                           _loc4_ += "default       192.168.0.26 0.0.0.0     UG 0      0 0 eth0";
                        }
                        this?.console?.setSystemAnswer?.(_loc4_);
                        this?.console?.closeRow?.();
                     }
                     else if(__eq(Console?.level3_eth0 , true) && __eq(Console?.level3_eth1 , false))
                     {
                        _loc4_ = "Kernel IP routing table\\rDestination  Gateway      Genmask       Fl Metric R U Iface\\r192.168.0.0  *            255.255.255.0 U  0\\t   0 0 eth0";
                        if(Console?.level3_route)
                        {
                           _loc4_ += "default      192.168.0.26 0.0.0.0       UG 0      0 0 eth0";
                        }
                        this?.console?.setSystemAnswer?.(_loc4_);
                        this?.console?.closeRow?.();
                     }
                     else
                     {
                        _loc4_ = "Kernel IP routing table\\rDestination  Gateway       Genmask Fl Metric R U Iface";
                        if(Console?.level3_route)
                        {
                           _loc4_ += "default      192.168.0.26  0.0.0.0 UG 0      0 0 eth0";
                        }
                        this?.console?.setSystemAnswer?.(_loc4_);
                        this?.console?.closeRow?.();
                     }
                  }
                  else if(__eq(com?.args?.[1] , "add"))
                  {
                     this?.console?.setSystemAnswer?.("SIOCADDRT: Operation not permitted");
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(com?.args?.[1] , "del"))
                  {
                     this?.console?.setSystemAnswer?.("SIOCADDRT: Operation not permitted");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("Try \`man route\\' for more information.");
                     this?.console?.closeRow?.();
                  }
               }
               else
               {
                  this?.console?.setSystemAnswer?.("usage: sudo <command>");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "su"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSu?.("Password:","su");
               }
               else if(__eq(com?.args?.[0] , "ifconfig"))
               {
                  if(__eq(com?.args?.[1] , "eth0"))
                  {
                     if(__eq(com?.args?.[2] , "up"))
                     {
                        (Console ?? __sink).level3_eth0 = true;
                        this?.console?.closeRow?.();
                     }
                     else if(__eq(com?.args?.[2] , "down"))
                     {
                        (Console ?? __sink).level3_eth0 = false;
                        this?.console?.closeRow?.();
                     }
                     else
                     {
                        this?.console?.closeRow?.();
                     }
                  }
                  else if(__eq(com?.args?.[1] , "eth1"))
                  {
                     if(__eq(com?.args?.[2] , "up"))
                     {
                        (Console ?? __sink).level3_eth1 = true;
                        this?.console?.closeRow?.();
                     }
                     else if(__eq(com?.args?.[2] , "down"))
                     {
                        (Console ?? __sink).level3_eth1 = false;
                        this?.console?.closeRow?.();
                     }
                     else
                     {
                        this?.console?.closeRow?.();
                     }
                  }
                  else
                  {
                     this?.console?.closeRow?.();
                  }
               }
               else
               {
                  this?.console?.setSystemAnswer?.("Unknown id: " + com?.args?.[0]);
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "chmod"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man chmod\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("chmod: Permission denied");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "grep"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man grep\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "route"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  if(__eq(Console?.level3_eth0 , true) && __eq(Console?.level3_eth1 , true))
                  {
                     _loc4_ = "Kernel IP routing table\\rDestination   Gateway      Genmask       Fl Metric R U Iface\\r192.168.0.0   *            255.255.255.0 U  0      0 0 eth0\\r192.168.100.0 *            255.255.0.0   U  1000   0 0 eth1";
                     if(Console?.level3_route)
                     {
                        _loc4_ += "default       192.168.0.26 0.0.0.0       UG 0      0 0 eth0";
                     }
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(Console?.level3_eth0 , false) && __eq(Console?.level3_eth1 , true))
                  {
                     _loc4_ = "Kernel IP routing table\\rDestination   Gateway      Genmask     Fl Metric R U Iface\\r192.168.100.0 *            255.255.0.0 U  1000   0 0 eth1";
                     if(Console?.level3_route)
                     {
                        _loc4_ += "default       192.168.0.26 0.0.0.0     UG 0      0 0 eth0";
                     }
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(Console?.level3_eth0 , true) && __eq(Console?.level3_eth1 , false))
                  {
                     _loc4_ = "Kernel IP routing table\\rDestination  Gateway      Genmask       Fl Metric R U Iface\\r192.168.0.0  *            255.255.255.0 U  0\\t   0 0 eth0";
                     if(Console?.level3_route)
                     {
                        _loc4_ += "default      192.168.0.26 0.0.0.0       UG 0      0 0 eth0";
                     }
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     _loc4_ = "Kernel IP routing table\\rDestination  Gateway       Genmask Fl Metric R U Iface";
                     if(Console?.level3_route)
                     {
                        _loc4_ += "default      192.168.0.26  0.0.0.0 UG 0      0 0 eth0";
                     }
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
               }
               else if(__eq(com?.args?.[0] , "add") && __eq(com?.args?.[1] , "default") && __eq(com?.args?.[2] , "gw") && __eq(com?.args?.[3] , "192.168.0.26"))
               {
                  this?.console?.setSystemAnswer?.("SIOCADDRT: Operation not permitted");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "add"))
               {
                  this?.console?.setSystemAnswer?.("SIOCADDRT: Operation not permitted");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "del"))
               {
                  this?.console?.setSystemAnswer?.("SIOCADDRT: Operation not permitted");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("Try \`man route\\' for more information.");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "telnet"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("usage: telnet <host>");
                  this?.console?.closeRow?.();
               }
               else
               {
                  _loc5_ = com?.args?.[0]?.split?.(".");
                  if(_loc5_?.length < 4 && !__eq(com?.args?.[0] , "localhost"))
                  {
                     this?.console?.setSystemAnswer?.("telnet: could not resolve " + com?.args?.[0] + ": Name or service not known");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("Trying " + com?.args?.[0] + "..." + "\\n" + "telnet: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ssh"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man ssh\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.length , 1))
               {
                  if(__eq(com?.args?.[0] , "192.168.100.1"))
                  {
                     (this?.console?.keybord ?? __sink).sutype = "ssh";
                     this?.console?.requestLogin?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
               else if(__eq(com?.args?.length , 3) && __eq(com?.args?.[0] , "-l") && __eq(com?.args?.[2] , "192.168.100.1"))
               {
                  (this?.console?.keybord ?? __sink).sutype = "ssh";
                  this?.console?.requestPassword?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "cd"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "..") || __eq(com?.args?.[0] , "/home/sysadmin/") || __eq(com?.args?.[0] , "/home/sysadmin"))
               {
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("-bash: cd: " + com?.args?.[0] + ": No such file or directory");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "apachectl"))
            {
               this?.console?.setSystemAnswer?.("-bash: apachectl: command not found");
               this?.console?.closeRow?.();
            }
         }
         else
         {
            this?.console?.timeoutClose?.();
         }
      }
      else if(__eq(gameDriver?.nowLevel , 4))
      {
         if(__eq(Console?.levelNowServer , "admin"))
         {
            if(__eq(com?.name , "ping"))
            {
               if(__eq(com?.args , undefined) || !(com?.args?.length > 0))
               {
                  this?.console?.setSystemAnswer?.("Usage: ping destination");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "192.168.0.20"))
               {
                  this?.console?.setSystemAnswer?.("PING " + this?.command?.args?.[0] + " (" + this?.command?.args?.[0] + ") 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 192.168.0.20: icmp_seq=1 ttl=64 time=1.66 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 192.168.0.20: icmp_seq=2 ttl=64 time=1.00 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 192.168.0.20: icmp_seq=3 ttl=64 time=1.00 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- 192.168.0.20 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else if(__eq(com?.args?.[0] , "192.168.0.21") || __eq(com?.args?.[0] , "192.168.0.28") || __eq(com?.args?.[0] , "192.168.0.21"))
               {
                  this?.console?.setSystemAnswer?.("PING " + this?.command?.args?.[0] + " (" + this?.command?.args?.[0] + ") 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=1 ttl=64 time=1.66 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=2 ttl=64 time=1.00 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=3 ttl=64 time=1.00 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- 192.168.100.5 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else if(__eq(com?.args?.[0] , "192.168.100.5") || __eq(com?.args?.[0] , "192.168.100.1") || __eq(com?.args?.[0] , "192.168.100.10") || __eq(com?.args?.[0] , "192.168.100.11"))
               {
                  this?.console?.setSystemAnswer?.("PING " + this?.command?.args?.[0] + " (" + this?.command?.args?.[0] + ") 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=1 ttl=64 time=1.66 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=2 ttl=64 time=1.00 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=3 ttl=64 time=1.00 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- 192.168.100.5 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else if(__eq(com?.args?.[0] , "192.168.100.0") || __eq(com?.args?.[0] , "192.168.100.255") || __eq(com?.args?.[0] , "255.255.255.255"))
               {
                  this?.console?.setSystemAnswer?.("Do you want to ping broadcast?");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "0.0.0.0"))
               {
                  this?.console?.setSystemAnswer?.("PING 0.0.0.0 (127.0.0.1) 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=1 ttl=64 time=0.049 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=2 ttl=64 time=0.028 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=3 ttl=64 time=0.030 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- 0.0.0.0 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else if(__eq(com?.args?.[0] , "localhost"))
               {
                  this?.console?.setSystemAnswer?.("PING localhost (127.0.0.1) 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=1 ttl=64 time=0.049 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=2 ttl=64 time=0.028 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=3 ttl=64 time=0.030 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- localhost ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else if(__eq(com?.args?.[0] , "192.168.100.50") || __eq(com?.args?.[0] , "192.168.100.70") || __eq(com?.args?.[0] , "192.168.100.71") || __eq(com?.args?.[0] , "192.168.100.72") || __eq(com?.args?.[0] , "192.168.100.73") || __eq(com?.args?.[0] , "192.168.100.74") || __eq(com?.args?.[0] , "192.168.100.75"))
               {
                  this?.console?.setSystemAnswer?.("PING " + com?.args?.[0] + " (" + com?.args?.[0] + ") 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 192.168.100.5: icmp_seq=1 ttl=64 time=1.66 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 192.168.100.5: icmp_seq=2 ttl=64 time=1.00 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 192.168.100.5: icmp_seq=3 ttl=64 time=1.00 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- 192.168.100.5 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else
               {
                  _loc5_ = com?.args?.[0]?.split?.(".");
                  if(_loc5_?.length < 4)
                  {
                     this?.console?.setSystemAnswer?.("ping: unknown host " + com?.args?.[0]);
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(_loc5_?.[0] , "192") && __eq(_loc5_?.[1] , "168") && __eq(_loc5_?.[2] , "100"))
                  {
                     this?.console?.setSystemAnswer?.("PING 192.168.100." + _loc5_?.[3] + " (192.168.100." + _loc5_?.[3] + ") 56(84) bytes of data.");
                     (this?.int ?? __sink).step = 0;
                     (this?.int ?? __sink).counter = 0;
                     (this?.int ?? __sink).ip = com?.args?.[0];
                     (this?.int ?? __sink).console = this?.console;
                     (this?.int ?? __sink).onEnterFrame = function()
                     {
                        (this ?? __sink).counter++;
                        var _loc2_;
                        if(!(this?.counter < 15))
                        {
                           (this ?? __sink).counter = 0;
                           (this ?? __sink).step++;
                           if(__eq(this?.step , 1))
                           {
                              this?.console?.setSystemAnswer?.("From 192.168.100.5 icmp_seq=1 Destination Host Unreachable");
                           }
                           else if(__eq(this?.step , 2))
                           {
                              this?.console?.setSystemAnswer?.("From 192.168.100.5 icmp_seq=2 Destination Host Unreachable");
                           }
                           else if(__eq(this?.step , 3))
                           {
                              this?.console?.setSystemAnswer?.("From 192.168.100.5 icmp_seq=3 Destination Host Unreachable");
                           }
                           else if(__eq(this?.step , 4))
                           {
                              (this ?? __sink).step = 0;
                              _loc2_ = "\\r--- 192.168.0.6 ping statistics ---\\r3 packets transmitted, 0 received, +3 errors, 100% packet loss, time 2999ms\\r, pipe 3";
                              this?.console?.setSystemAnswer?.(_loc2_);
                              this?.console?.closeRow?.();
                              delete this?.onEnterFrame;
                              this?.removeMovieClip?.();
                           }
                        }
                     };
                  }
                  else
                  {
                     _loc4_ = "PING " + com?.args?.[0] + " (" + com?.args?.[0] + ") 56(84) bytes of data." + "\\n" + "--- {" + com?.args?.[0] + "} ping statistics ---" + "\\n" + "3 packets transmitted, 0 received, 100% packet loss, time " + Math?.round?.(Math?.random?.() * 50 + 1975) + "ms";
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ifconfig"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined) || __eq(com?.args?.[0] , "eth0") && __eq(com?.args , 1))
               {
                  _loc4_ = "eth0   Link encap:Ethernet  HWaddr 00:04:ED:57:B1:0B\\r       inet addr:192.168.100.5  Bcast:192.168.100.255  Mask:255.255.255.0\\r       UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1\\r       RX packets:2289172 errors:3 dropped:16 overruns:3 frame:0\\r       TX packets:1400364 errors:0 dropped:0 overruns:0 carrier:0\\r       collisions:0 txqueuelen:1000 \\r       RX bytes:3241591663 (3.0 GB)  TX bytes:114218439 (108.9 MB)\\r       Interrupt:19 Base address:0x2c00";
                  this?.console?.setSystemAnswer?.(_loc4_);
                  this?.console?.closeRow?.();
               }
               else if(!__eq(com?.args?.[0] , "eth0"))
               {
                  this?.console?.setSystemAnswer?.(com?.args?.[0] + ": error fetching interface information: Device not found");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "eth0") && (__eq(com?.args?.[1] , "down") || __eq(com?.args?.[1] , "up")))
               {
                  this?.console?.setSystemAnswer?.("SIOCSIFFLAGS: Permission denied");
                  this?.console?.closeRow?.();
               }
               else
               {
                  _loc5_ = com?.args?.[1]?.split?.(".");
                  if(_loc5_?.length < 4 && !__eq(com?.args?.[1] , "localhost"))
                  {
                     this?.console?.setSystemAnswer?.("Try \`man ifconfig\\' for more information.");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("SIOCSIFFLAGS: Permission denied");
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ls"))
            {
               if(!(com?.args?.length > 0))
               {
                  _loc4_ = "pass.txt";
                  this?.console?.setSystemAnswer?.(_loc4_);
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("bash: ls: " + com?.args?.[0] + ": No such file or directory");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "ps"))
            {
               _loc4_ = "PID   TTY     TIME     CMD\\r3444  pts/1   00:00:00 bash\\r3501  pts/1   00:00:00 ps";
               this?.console?.setSystemAnswer?.(_loc4_);
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.name , "sudo"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("usage: sudo <command>");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSu?.("[sudo] password for root:","sudo");
               }
            }
            else if(__eq(com?.name , "su"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSu?.("Password:","su");
               }
               else
               {
                  this?.console?.setSystemAnswer?.("Unknown id: " + com?.args?.[0]);
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "chmod"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man chmod\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("chmod: Permission denied");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "grep"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man grep\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "kotenok_mur") && (__eq(com?.args?.[1] , "pass.txt") || __eq(com?.args?.[1] , "/home/admin/pass.txt")))
               {
                  this?.console?.setSystemAnswer?.("login: kotenok_mur pass: kotenok_mur");
                  this?.console?.closeRow?.();
                  if(__eq(gameDriver?.etap , "four1"))
                  {
                     gameDriver?.endOfLevel?.(4);
                  }
               }
               else
               {
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "route"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  _loc4_ = "Kernel IP routing table\\rDestination   Gateway       Genmask       Fl Metric R U Iface\\r192.168.100.0 *             255.255.255.0 U  0      0 0 eth0\\rdefault       192.168.100.1 0.0.0.0       UG 100    0 0 eth0";
                  this?.console?.setSystemAnswer?.(_loc4_);
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "add"))
               {
                  this?.console?.setSystemAnswer?.("SIOCADDRT: Operation not permitted");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "del"))
               {
                  this?.console?.setSystemAnswer?.("SIOCADDRT: Operation not permitted");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("Try \`man route\\' for more information.");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "telnet"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("usage: telnet <host>");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "192.168.100.10"))
               {
                  (this?.console?.keybord ?? __sink).behavior = keybordProcessor?.IDLE;
                  this?.console?.setSystemAnswer?.("Trying 192.168.100.10...\\rConnected.");
                  this?.console?.setSystemAnswerAnim?.("Login:");
                  (this?.console?.keybord ?? __sink).sutype = "telnet";
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).step = "login";
                  (this?.int ?? __sink).symb = 0;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     if(__eq(this?.step , "login"))
                     {
                        if(!(this?.counter < 2))
                        {
                           (this ?? __sink).counter = 0;
                           if(__eq(this?.symb , 0))
                           {
                              this?.console?.setSystemSymbolAnim?.("s");
                              (this ?? __sink).symb++;
                           }
                           else if(__eq(this?.symb , 1))
                           {
                              this?.console?.setSystemSymbolAnim?.("u");
                              (this ?? __sink).symb++;
                           }
                           else if(__eq(this?.symb , 2))
                           {
                              this?.console?.setSystemSymbolAnim?.("p");
                              (this ?? __sink).symb++;
                           }
                           else if(__eq(this?.symb , 3))
                           {
                              this?.console?.setSystemSymbolAnim?.("p");
                              (this ?? __sink).symb++;
                           }
                           else if(__eq(this?.symb , 4))
                           {
                              this?.console?.setSystemSymbolAnim?.("o");
                              (this ?? __sink).symb++;
                           }
                           else if(__eq(this?.symb , 5))
                           {
                              this?.console?.setSystemSymbolAnim?.("r");
                              (this ?? __sink).symb++;
                           }
                           else if(__eq(this?.symb , 6))
                           {
                              this?.console?.setSystemSymbolAnim?.("t");
                              this?.console?.setSystemAnswerAnim?.("Password:");
                              (this ?? __sink).symb = 0;
                              (this ?? __sink).step = "password";
                           }
                        }
                     }
                     else if(__eq(this?.step , "password"))
                     {
                        if(__eq(this?.counter , 20))
                        {
                           this?.console?.setSystemAnswer?.("Welcome to print management.\\r* Type \\"S\\" to view print spooler\\r* Type \\"C\\" to clear print spooler\\r* Type \\"Q\\" to close connection");
                           this?.console?.closeRow?.();
                           (this?.console?.keybord ?? __sink).behavior = keybordProcessor?.PRINTER;
                           delete this?.onEnterFrame?.();
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else
               {
                  _loc5_ = com?.args?.[0]?.split?.(".");
                  if(_loc5_?.length < 4 && !__eq(com?.args?.[0] , "localhost"))
                  {
                     this?.console?.setSystemAnswer?.("telnet: could not resolve " + com?.args?.[0] + ": Name or service not known");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("Trying " + com?.args?.[0] + "..." + "\\n" + "telnet: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ssh"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man ssh\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.length , 1))
               {
                  if(__eq(com?.args?.[0] , "192.168.100.1") || __eq(com?.args?.[0] , "192.168.0.21") || __eq(com?.args?.[0] , "192.168.0.26"))
                  {
                     (this?.console?.keybord ?? __sink).sutype = "ssh";
                     this?.console?.requestLogin?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
               else if(__eq(com?.args?.length , 3) && __eq(com?.args?.[0] , "-l") && __eq(com?.args?.[2] , "192.168.100.1"))
               {
                  (this?.console?.keybord ?? __sink).sutype = "ssh";
                  this?.console?.requestPassword?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "cd"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "..") || __eq(com?.args?.[0] , "/home/sysadmin/") || __eq(com?.args?.[0] , "/home/sysadmin"))
               {
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("-bash: cd: " + com?.args?.[0] + ": No such file or directory");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "apachectl"))
            {
               this?.console?.setSystemAnswer?.("-bash: apachectl: command not found");
               this?.console?.closeRow?.();
            }
         }
         else if(__eq(Console?.levelNowServer , "serv1"))
         {
            if(__eq(com?.name , "ping"))
            {
               if(__eq(com?.args , undefined) || !(com?.args?.length > 0))
               {
                  this?.console?.setSystemAnswer?.("Usage: ping destination");
                  this?.console?.closeRow?.();
               }
               else
               {
                  _loc5_ = com?.args?.[0]?.split?.(".");
                  if(_loc5_?.length < 4)
                  {
                     this?.console?.setSystemAnswer?.("ping: unknown host " + com?.args?.[0]);
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(_loc5_?.[0] , "192") && __eq(_loc5_?.[1] , "168"))
                  {
                     this?.console?.setSystemAnswer?.("Network is unreachable");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     _loc4_ = "PING " + com?.args?.[0] + " (" + com?.args?.[0] + ") 56(84) bytes of data." + "\\n" + "--- {" + com?.args?.[0] + "} ping statistics ---" + "\\n" + "3 packets transmitted, 0 received, 100% packet loss, time 2010ms";
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ifconfig"))
            {
               this?.console?.setSystemAnswer?.("SIOCSIFFLAGS: Permission denied");
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.name , "ls"))
            {
               _loc4_ = "pidgin-guifications_2.14-3_i386.deb\\r??????? - black.mp3\\r??????? - black normal.mp3 \\r??????? - cemetary.mp3 \\r??????? - ? ?????? ? ????.mp3 \\r????????? - ? ????????? ??? ??????.mp3 \\r??????? - ?? ????.mp3 \\r??????? - ???? ? ???????.mp3 \\r??????? - ????? ? ????????????.mp3 \\r??????? - ????? ?????.mp3 \\r??????? - ????? ????.mp3 \\r??????? - ????? ????.mp3 \\r??????? - ?????????.mp3 \\r??????? - ????????????.mp3 \\r??????? - ??????????.mp3 \\r??????? - ??????????? ????.mp3 \\r??????? - ????????? ??.mp3 \\r??????? - ????????? ??? ??????.mp3 \\r??????? - ?????????????.mp3 \\r??????? - ???????????????3.mp3 \\r??????? - ????????? zsc.mp3 \\r??????? - ?????.mp3 \\r??????? - ?????.mp3 \\r??????? - redivider.mp3 \\r??????? - Waiting for tomorrow.mp3 \\r??? ?????? - SHAKE.mp3 \\r??????? - ??? ???? ? ???????.mp3 \\r??????? - ????? ???.mp3 \\r??????? - ??????.mp3 \\r??????? - ?????.mp3 \\r??????? - ?????.mp3";
               this?.console?.setSystemAnswer?.(_loc4_);
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.name , "ps"))
            {
               _loc4_ = "PID   TTY     TIME     CMD\\r3444  pts/1   00:00:00 bash\\r3501  pts/1   00:00:00 ps";
               this?.console?.setSystemAnswer?.(_loc4_);
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.name , "sudo"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("usage: sudo <command>");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "ifconfig"))
               {
                  _loc5_ = com?.args?.[1]?.split?.(".");
                  if(_loc5_?.length < 4 && !__eq(com?.args?.[1] , "localhost"))
                  {
                     this?.console?.setSystemAnswer?.("Try \`man ifconfig\\' for more information.");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("SIOCSIFFLAGS: Permission denied");
                     this?.console?.closeRow?.();
                  }
               }
               else if(__eq(com?.args?.[0] , "route"))
               {
                  this?.console?.setSystemAnswer?.("SIOCADDRT: Operation not permitted");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("usage: sudo <command>");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "su"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSu?.("Password:","su");
               }
               else if(__eq(com?.args?.[0] , "ifconfig"))
               {
                  if(__eq(com?.args?.[1] , "eth0"))
                  {
                     if(__eq(com?.args?.[2] , "up"))
                     {
                        (Console ?? __sink).level3_eth0 = true;
                        this?.console?.closeRow?.();
                     }
                     else if(__eq(com?.args?.[2] , "down"))
                     {
                        (Console ?? __sink).level3_eth0 = false;
                        this?.console?.closeRow?.();
                     }
                  }
                  else if(__eq(com?.args?.[1] , "eth1"))
                  {
                     if(__eq(com?.args?.[2] , "up"))
                     {
                        (Console ?? __sink).level3_eth1 = true;
                        this?.console?.closeRow?.();
                     }
                     else if(__eq(com?.args?.[2] , "down"))
                     {
                        (Console ?? __sink).level3_eth1 = false;
                        this?.console?.closeRow?.();
                     }
                  }
                  else
                  {
                     this?.console?.closeRow?.();
                  }
               }
               else
               {
                  this?.console?.setSystemAnswer?.("Unknown id: " + com?.args?.[0]);
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "chmod"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man chmod\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("chmod: Permission denied");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "grep"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man grep\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "route"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  if(__eq(Console?.level3_eth0 , true) && __eq(Console?.level3_eth1 , true))
                  {
                     _loc4_ = "Kernel IP routing table\\rDestination    Gateway\\t       Genmask        Flags Metric Ref\\tUse\\tIface\\r192.168.0.0  *              255.255.255.0  U     0\\t   0\\t0\\teth0\\r192.168.100.0     *              255.255.0.0    U     1000   0\\t0\\teth1";
                     if(Console?.level3_route)
                     {
                        _loc4_ += "default        192.168.0.26     0.0.0.0         UG    0      0        0 eth0";
                     }
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(Console?.level3_eth0 , false) && __eq(Console?.level3_eth1 , true))
                  {
                     _loc4_ = "Kernel IP routing table\\rDestination    Gateway\\t       Genmask        Flags Metric Ref\\tUse\\tIface\\r192.168.100.0\\t     *              255.255.0.0    U     1000   0\\t0\\teth1";
                     if(Console?.level3_route)
                     {
                        _loc4_ += "default        192.168.0.26     0.0.0.0         UG    0      0        0 eth0";
                     }
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(Console?.level3_eth0 , true) && __eq(Console?.level3_eth1 , false))
                  {
                     _loc4_ = "Kernel IP routing table\\rDestination    Gateway\\t       Genmask        Flags Metric Ref\\tUse\\tIface\\r192.168.0.0  *              255.255.255.0  U     0\\t   0\\t0\\teth0";
                     if(Console?.level3_route)
                     {
                        _loc4_ += "default        192.168.0.26     0.0.0.0         UG    0      0        0 eth0";
                     }
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     _loc4_ = "Kernel IP routing table\\rDestination    Gateway\\t       Genmask        Flags Metric Ref\\tUse\\tIface";
                     if(Console?.level3_route)
                     {
                        _loc4_ += "default        192.168.0.26     0.0.0.0         UG    0      0        0 eth0";
                     }
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
               }
               else if(__eq(com?.args?.[0] , "add") && __eq(com?.args?.[1] , "default") && __eq(com?.args?.[2] , "gw") && __eq(com?.args?.[3] , "192.168.0.26"))
               {
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "add"))
               {
                  this?.console?.setSystemAnswer?.("SIOCADDRT: Operation not permitted");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "del"))
               {
                  this?.console?.setSystemAnswer?.("SIOCADDRT: Operation not permitted");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("Try \`man route\\' for more information.");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "telnet"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("usage: telnet <host>");
                  this?.console?.closeRow?.();
               }
               else
               {
                  _loc5_ = com?.args?.[0]?.split?.(".");
                  if(_loc5_?.length < 4 && !__eq(com?.args?.[0] , "localhost"))
                  {
                     this?.console?.setSystemAnswer?.("telnet: could not resolve " + com?.args?.[0] + ": Name or service not known");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("Trying " + com?.args?.[0] + "..." + "\\n" + "telnet: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ssh"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man ssh\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.length , 1))
               {
                  if(__eq(com?.args?.[0] , "192.168.100.1"))
                  {
                     (this?.console?.keybord ?? __sink).sutype = "ssh";
                     this?.console?.requestLogin?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
               else if(__eq(com?.args?.length , 3) && __eq(com?.args?.[0] , "-l") && __eq(com?.args?.[2] , "192.168.100.1"))
               {
                  (this?.console?.keybord ?? __sink).sutype = "ssh";
                  this?.console?.requestPassword?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "cd"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "..") || __eq(com?.args?.[0] , "/home/sysadmin/") || __eq(com?.args?.[0] , "/home/sysadmin"))
               {
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("-bash: cd: " + com?.args?.[0] + ": No such file or directory");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "apachectl"))
            {
               this?.console?.setSystemAnswer?.("-bash: apachectl: command not found");
               this?.console?.closeRow?.();
            }
         }
         else
         {
            this?.console?.timeoutClose?.();
         }
      }
   }
}

class levelCommands3
{









   constructor(cons, com)
   {
      (this ?? __sink).console = cons;
      (this ?? __sink).command = com;
      (this ?? __sink).int = _root?.createEmptyMovieClip?.("int",9045);
      var _loc6_;
      var _loc5_;
      var _loc4_;
      if(__eq(gameDriver?.nowLevel , 5))
      {
         if(__eq(Console?.levelNowServer , "admin"))
         {
            if(__eq(com?.name , "ping"))
            {
               if(__eq(com?.args , undefined) || !(com?.args?.length > 0))
               {
                  this?.console?.setSystemAnswer?.("Usage: ping destination");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "192.168.100.5") || __eq(com?.args?.[0] , "192.168.100.1") || __eq(com?.args?.[0] , "192.168.100.10") || __eq(com?.args?.[0] , "192.168.100.11") || __eq(com?.args?.[0] , "192.168.0.21"))
               {
                  this?.console?.setSystemAnswer?.("PING " + this?.command?.args?.[0] + " (" + this?.command?.args?.[0] + ") 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=1 ttl=64 time=1.66 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=2 ttl=64 time=1.00 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=3 ttl=64 time=1.00 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- 192.168.100.5 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else if(__eq(com?.args?.[0] , "192.168.100.0") || __eq(com?.args?.[0] , "192.168.100.255") || __eq(com?.args?.[0] , "255.255.255.255"))
               {
                  this?.console?.setSystemAnswer?.("Do you want to ping broadcast?");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "0.0.0.0"))
               {
                  this?.console?.setSystemAnswer?.("PING 0.0.0.0 (127.0.0.1) 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=1 ttl=64 time=0.049 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=2 ttl=64 time=0.028 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=3 ttl=64 time=0.030 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- 0.0.0.0 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else if(__eq(com?.args?.[0] , "localhost"))
               {
                  this?.console?.setSystemAnswer?.("PING localhost (127.0.0.1) 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=1 ttl=64 time=0.049 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=2 ttl=64 time=0.028 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=3 ttl=64 time=0.030 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- localhost ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else if(__eq(com?.args?.[0] , "192.168.100.50") || __eq(com?.args?.[0] , "192.168.100.70") || __eq(com?.args?.[0] , "192.168.100.71") || __eq(com?.args?.[0] , "192.168.100.72") || __eq(com?.args?.[0] , "192.168.100.73") || __eq(com?.args?.[0] , "192.168.100.74") || __eq(com?.args?.[0] , "192.168.100.75"))
               {
                  this?.console?.setSystemAnswer?.("PING " + com?.args?.[0] + " (" + com?.args?.[0] + ") 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 192.168.100.5: icmp_seq=1 ttl=64 time=1.66 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 192.168.100.5: icmp_seq=2 ttl=64 time=1.00 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 192.168.100.5: icmp_seq=3 ttl=64 time=1.00 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- 192.168.100.5 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else
               {
                  _loc6_ = com?.args?.[0]?.split?.(".");
                  if(_loc6_?.length < 4)
                  {
                     this?.console?.setSystemAnswer?.("ping: unknown host " + com?.args?.[0]);
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(_loc6_?.[0] , "192") && __eq(_loc6_?.[1] , "168") && __eq(_loc6_?.[2] , "100"))
                  {
                     this?.console?.setSystemAnswer?.("PING 192.168.100." + _loc6_?.[3] + " (192.168.100." + _loc6_?.[3] + ") 56(84) bytes of data.");
                     (this?.int ?? __sink).step = 0;
                     (this?.int ?? __sink).counter = 0;
                     (this?.int ?? __sink).ip = com?.args?.[0];
                     (this?.int ?? __sink).console = this?.console;
                     (this?.int ?? __sink).onEnterFrame = function()
                     {
                        (this ?? __sink).counter++;
                        var _loc2_;
                        if(!(this?.counter < 15))
                        {
                           (this ?? __sink).counter = 0;
                           (this ?? __sink).step++;
                           if(__eq(this?.step , 1))
                           {
                              this?.console?.setSystemAnswer?.("From 192.168.100.5 icmp_seq=1 Destination Host Unreachable");
                           }
                           else if(__eq(this?.step , 2))
                           {
                              this?.console?.setSystemAnswer?.("From 192.168.100.5 icmp_seq=2 Destination Host Unreachable");
                           }
                           else if(__eq(this?.step , 3))
                           {
                              this?.console?.setSystemAnswer?.("From 192.168.100.5 icmp_seq=3 Destination Host Unreachable");
                           }
                           else if(__eq(this?.step , 4))
                           {
                              (this ?? __sink).step = 0;
                              _loc2_ = "\\r--- 192.168.0.6 ping statistics ---\\r3 packets transmitted, 0 received, +3 errors, 100% packet loss, time 2999ms\\r, pipe 3";
                              this?.console?.setSystemAnswer?.(_loc2_);
                              this?.console?.closeRow?.();
                              delete this?.onEnterFrame;
                              this?.removeMovieClip?.();
                           }
                        }
                     };
                  }
                  else
                  {
                     _loc5_ = "PING " + com?.args?.[0] + " (" + com?.args?.[0] + ") 56(84) bytes of data." + "\\n" + "--- {" + com?.args?.[0] + "} ping statistics ---" + "\\n" + "3 packets transmitted, 0 received, 100% packet loss, time " + Math?.round?.(Math?.random?.() * 50 + 1975) + "ms";
                     this?.console?.setSystemAnswer?.(_loc5_);
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ifconfig"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined) || __eq(com?.args?.[0] , "eth0") && __eq(com?.args , 1))
               {
                  _loc5_ = "eth0   Link encap:Ethernet  HWaddr 00:04:ED:57:B1:0B\\r       inet addr:192.168.100.5  Bcast:192.168.100.255  Mask:255.255.255.0\\r       UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1\\r       RX packets:2289172 errors:3 dropped:16 overruns:3 frame:0\\r       TX packets:1400364 errors:0 dropped:0 overruns:0 carrier:0\\r       collisions:0 txqueuelen:1000 \\r       RX bytes:3241591663 (3.0 GB)  TX bytes:114218439 (108.9 MB)\\r       Interrupt:19 Base address:0x2c00";
                  this?.console?.setSystemAnswer?.(_loc5_);
                  this?.console?.closeRow?.();
               }
               else if(!__eq(com?.args?.[0] , "eth0"))
               {
                  this?.console?.setSystemAnswer?.(com?.args?.[0] + ": error fetching interface information: Device not found");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "eth0") && (__eq(com?.args?.[1] , "down") || __eq(com?.args?.[1] , "up")))
               {
                  this?.console?.setSystemAnswer?.("SIOCSIFFLAGS: Permission denied");
                  this?.console?.closeRow?.();
               }
               else
               {
                  _loc6_ = com?.args?.[1]?.split?.(".");
                  if(_loc6_?.length < 4 && !__eq(com?.args?.[1] , "localhost"))
                  {
                     this?.console?.setSystemAnswer?.("Try \`man ifconfig\\' for more information.");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("SIOCSIFFLAGS: Permission denied");
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ls"))
            {
               if(!(com?.args?.lenght > 0))
               {
                  _loc5_ = "pass.txt";
                  this?.console?.setSystemAnswer?.(_loc5_);
                  this?.console?.closeRow?.();
               }
               else
               {
                  _loc5_ = "bash: ls: " + com?.args?.[0] + ": No such file or directory.";
                  this?.console?.setSystemAnswer?.(_loc5_);
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "ps"))
            {
               _loc5_ = "PID   TTY     TIME     CMD\\r3444  pts/1   00:00:00 bash\\r3501  pts/1   00:00:00 ps";
               this?.console?.setSystemAnswer?.(_loc5_);
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.name , "sudo"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("usage: sudo <command>");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSu?.("[sudo] password for root:","sudo");
               }
            }
            else if(__eq(com?.name , "su"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSu?.("Password:","su");
               }
               else
               {
                  this?.console?.setSystemAnswer?.("Unknown id: " + com?.args?.[0]);
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "chmod"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man chmod\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("chmod: Permission denied");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "grep"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man grep\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "route"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  _loc5_ = "Kernel IP routing table\\rDestination   Gateway       Genmask       Fl Metric R U Iface\\r192.168.100.0 *             255.255.255.0 U  0      0 0 eth0\\rdefault       192.168.100.1 0.0.0.0       UG 100    0 0 eth0";
                  this?.console?.setSystemAnswer?.(_loc5_);
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "add"))
               {
                  this?.console?.setSystemAnswer?.("SIOCADDRT: Operation not permitted");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "del"))
               {
                  this?.console?.setSystemAnswer?.("SIOCADDRT: Operation not permitted");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("Try \`man route\\' for more information.");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "telnet"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("usage: telnet <host>");
                  this?.console?.closeRow?.();
               }
               else
               {
                  _loc6_ = com?.args?.[0]?.split?.(".");
                  if(_loc6_?.length < 4 && !__eq(com?.args?.[0] , "localhost"))
                  {
                     this?.console?.setSystemAnswer?.("telnet: could not resolve " + com?.args?.[0] + ": Name or service not known");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("Trying " + com?.args?.[0] + "..." + "\\n" + "telnet: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ssh"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man ssh\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.length , 1))
               {
                  if(__eq(com?.args?.[0] , "192.168.0.21"))
                  {
                     (this?.console?.keybord ?? __sink).behavior = keybordProcessor?.IDLE;
                     this?.console?.setSystemAnswerAnim?.("Login:");
                     (this?.console?.keybord ?? __sink).sutype = "telnet";
                     (this?.int ?? __sink).counter = 0;
                     (this?.int ?? __sink).ip = com?.args?.[0];
                     (this?.int ?? __sink).console = this?.console;
                     (this?.int ?? __sink).step = "login";
                     (this?.int ?? __sink).symb = 0;
                     (this?.int ?? __sink).onEnterFrame = function()
                     {
                        (this ?? __sink).counter++;
                        if(__eq(this?.step , "login"))
                        {
                           if(!(this?.counter < 2))
                           {
                              (this ?? __sink).counter = 0;
                              if(__eq(this?.symb , 0))
                              {
                                 this?.console?.setSystemSymbolAnim?.("a");
                                 (this ?? __sink).symb++;
                              }
                              else if(__eq(this?.symb , 1))
                              {
                                 this?.console?.setSystemSymbolAnim?.("d");
                                 (this ?? __sink).symb++;
                              }
                              else if(__eq(this?.symb , 2))
                              {
                                 this?.console?.setSystemSymbolAnim?.("m");
                                 this?.console?.setSystemAnswerAnim?.("Password:");
                                 (this ?? __sink).symb = 0;
                                 (this ?? __sink).step = "password";
                              }
                           }
                        }
                        else if(__eq(this?.step , "password"))
                        {
                           if(__eq(this?.counter , 20))
                           {
                              this?.console?.changeServer?.("webserv");
                              this?.console?.closeRow?.();
                              delete this?.onEnterFrame?.();
                              this?.removeMovieClip?.();
                           }
                        }
                     };
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
               else if(__eq(com?.args?.length , 2))
               {
                  if(__eq(com?.args?.[0] , "-l"))
                  {
                     if(__eq(com?.args?.[1] , "192.168.0.21"))
                     {
                        (this?.console?.keybord ?? __sink).sutype = "ssh";
                        this?.console?.requestPassword?.();
                     }
                     else
                     {
                        this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                        this?.console?.closeRow?.();
                     }
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
               else if(__eq(com?.args?.length , 3))
               {
                  if(__eq(com?.args?.[0] , "-l") && __eq(com?.args?.[1] , "adm") && __eq(com?.args?.[2] , "192.168.0.21"))
                  {
                     (this?.console?.keybord ?? __sink).behavior = keybordProcessor?.IDLE;
                     this?.console?.setSystemAnswerAnim?.("Password:");
                     (this?.console?.keybord ?? __sink).sutype = "telnet";
                     (this?.int ?? __sink).counter = 0;
                     (this?.int ?? __sink).ip = com?.args?.[0];
                     (this?.int ?? __sink).console = this?.console;
                     (this?.int ?? __sink).step = "password";
                     (this?.int ?? __sink).symb = 0;
                     (this?.int ?? __sink).onEnterFrame = function()
                     {
                        (this ?? __sink).counter++;
                        if(__eq(this?.step , "password"))
                        {
                           if(__eq(this?.counter , 20))
                           {
                              this?.console?.changeServer?.("webserv");
                              this?.console?.closeRow?.();
                              delete this?.onEnterFrame?.();
                              this?.removeMovieClip?.();
                           }
                        }
                     };
                  }
                  else if(__eq(com?.args?.[0] , "-l") && !__eq(com?.args?.[1] , "adm") && __eq(com?.args?.[2] , "192.168.0.21"))
                  {
                     (this?.console?.keybord ?? __sink).sutype = "ssh";
                     this?.console?.requestPassword?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
               else
               {
                  this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "cd"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "..") || __eq(com?.args?.[0] , "/home/sysadmin/") || __eq(com?.args?.[0] , "/home/sysadmin"))
               {
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("-bash: cd: " + com?.args?.[0] + ": No such file or directory");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "apachectl"))
            {
               this?.console?.setSystemAnswer?.("-bash: apachectl: command not found");
               this?.console?.closeRow?.();
            }
         }
         else if(__eq(Console?.levelNowServer , "webserv"))
         {
            if(__eq(com?.name , "ping"))
            {
               if(__eq(com?.args , undefined) || !(com?.args?.length > 0))
               {
                  this?.console?.setSystemAnswer?.("Usage: ping destination");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "192.168.100.5") || __eq(com?.args?.[0] , "192.168.100.1") || __eq(com?.args?.[0] , "192.168.100.10") || __eq(com?.args?.[0] , "192.168.100.11"))
               {
                  if(__eq(Console?.level3_eth1 , true))
                  {
                     this?.console?.setSystemAnswer?.("PING " + this?.command?.args?.[0] + " (" + this?.command?.args?.[0] + ") 56(84) bytes of data.");
                     (this?.int ?? __sink).step = 0;
                     (this?.int ?? __sink).counter = 0;
                     (this?.int ?? __sink).ip = com?.args?.[0];
                     (this?.int ?? __sink).console = this?.console;
                     (this?.int ?? __sink).onEnterFrame = function()
                     {
                        (this ?? __sink).counter++;
                        var _loc2_;
                        if(!(this?.counter < 15))
                        {
                           (this ?? __sink).counter = 0;
                           (this ?? __sink).step++;
                           if(__eq(this?.step , 1))
                           {
                              this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=1 ttl=64 time=1.66 ms");
                           }
                           else if(__eq(this?.step , 2))
                           {
                              this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=2 ttl=64 time=1.00 ms");
                           }
                           else if(__eq(this?.step , 3))
                           {
                              this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=3 ttl=64 time=1.00 ms");
                           }
                           else if(__eq(this?.step , 4))
                           {
                              (this ?? __sink).step = 0;
                              _loc2_ = "\\r--- 192.168.100.5 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                              this?.console?.setSystemAnswer?.(_loc2_);
                              this?.console?.closeRow?.();
                              delete this?.onEnterFrame;
                              this?.removeMovieClip?.();
                           }
                        }
                     };
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("connect: Network is unreachable");
                     this?.console?.closeRow?.();
                  }
               }
               else if(__eq(com?.args?.[0] , "192.168.100.0") || __eq(com?.args?.[0] , "192.168.100.255") || __eq(com?.args?.[0] , "255.255.255.255"))
               {
                  if(__eq(Console?.level3_eth1 , true))
                  {
                     this?.console?.setSystemAnswer?.("Do you want to ping broadcast?");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("connect: Network is unreachable");
                     this?.console?.closeRow?.();
                  }
               }
               if(__eq(com?.args , undefined) || !(com?.args?.length > 0))
               {
                  this?.console?.setSystemAnswer?.("Usage: ping destination");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "255.255.255.255"))
               {
                  this?.console?.setSystemAnswer?.("Do you want to ping broadcast?");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "0.0.0.0"))
               {
                  this?.console?.setSystemAnswer?.("PING 0.0.0.0 (127.0.0.1) 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=1 ttl=64 time=0.049 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=2 ttl=64 time=0.028 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=3 ttl=64 time=0.030 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- 0.0.0.0 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else if(__eq(com?.args?.[0] , "localhost"))
               {
                  this?.console?.setSystemAnswer?.("PING localhost (127.0.0.1) 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=1 ttl=64 time=0.049 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=2 ttl=64 time=0.028 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=3 ttl=64 time=0.030 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- localhost ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else
               {
                  _loc6_ = com?.args?.[0]?.split?.(".");
                  if(_loc6_?.length < 4)
                  {
                     this?.console?.setSystemAnswer?.("ping: unknown host " + com?.args?.[0]);
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(_loc6_?.[0] , "192") && __eq(_loc6_?.[1] , "168"))
                  {
                     this?.console?.setSystemAnswer?.("Network is unreachable");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     _loc5_ = "PING " + com?.args?.[0] + " (" + com?.args?.[0] + ") 56(84) bytes of data." + "\\n" + "--- {" + com?.args?.[0] + "} ping statistics ---" + "\\n" + "3 packets transmitted, 0 received, 100% packet loss, time " + Math?.round?.(Math?.random?.() * 50 + 1975) + "ms";
                     this?.console?.setSystemAnswer?.(_loc5_);
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ifconfig"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined) || __eq(com?.args?.[0] , "eth0") && __eq(com?.args , 1))
               {
                  _loc5_ = "eth0   Link encap:Ethernet  HWaddr 00:11:D2:57:B1:0C  \\r  inet addr:192.168.0.21  Bcast:192.168.0.255  Mask:255.255.255.0\\r  UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1\\r  RX packets:2289172 errors:3 dropped:16 overruns:3 frame:0\\r  TX packets:1400364 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:3241591663 (3.0 GB)  TX bytes:114218439 (108.9 MB)\\r  Interrupt:19 Base address:0x2c00";
                  this?.console?.setSystemAnswer?.(_loc5_);
                  this?.console?.closeRow?.();
               }
               else
               {
                  _loc6_ = com?.args?.[1]?.split?.(".");
                  if(_loc6_?.length < 4 && !__eq(com?.args?.[1] , "localhost"))
                  {
                     this?.console?.setSystemAnswer?.("Try \`man ifconfig\\' for more information.");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("SIOCSIFFLAGS: Permission denied");
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ls"))
            {
               _loc5_ = "pidgin-guifications_2.14-3_i386.deb\\r??????? - black.mp3\\r??????? - black normal.mp3 \\r??????? - cemetary.mp3 \\r??????? - ? ?????? ? ????.mp3 \\r????????? - ? ????????? ??? ??????.mp3 \\r??????? - ?? ????.mp3 \\r??????? - ???? ? ???????.mp3 \\r??????? - ????? ? ????????????.mp3 \\r??????? - ????? ?????.mp3 \\r??????? - ????? ????.mp3 \\r??????? - ????? ????.mp3 \\r??????? - ?????????.mp3 \\r??????? - ????????????.mp3 \\r??????? - ??????????.mp3 \\r??????? - ??????????? ????.mp3 \\r??????? - ????????? ??.mp3 \\r??????? - ????????? ??? ??????.mp3 \\r??????? - ?????????????.mp3 \\r??????? - ???????????????3.mp3 \\r??????? - ????????? zsc.mp3 \\r??????? - ?????.mp3 \\r??????? - ?????.mp3 \\r??????? - redivider.mp3 \\r??????? - Waiting for tomorrow.mp3 \\r??? ?????? - SHAKE.mp3 \\r??????? - ??? ???? ? ???????.mp3 \\r??????? - ????? ???.mp3 \\r??????? - ??????.mp3 \\r??????? - ?????.mp3 \\r??????? - ?????.mp3";
               this?.console?.setSystemAnswer?.(_loc5_);
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.name , "ps"))
            {
               if(__eq(com?.args?.[0] , "-uac") && __eq(com?.args?.[1] , "|") && __eq(com?.args?.[2] , "grep") && __eq(com?.args?.[3] , "httpd"))
               {
                  if(__eq(Console?.level5_serv , false))
                  {
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     _loc4_ = "www-data  5562  0.0  0.4  29076  4152 ? S 08:42  0:00 httpd\\rwww-data  5563  0.0  0.4  29076  4152 ? S 08:42  0:00 httpd\\rwww-data  5564  0.0  0.4  29076  4152 ? S 08:42  0:00 httpd\\rwww-data  5565  0.0  0.4  29076  4152 ? S 08:42  0:00 httpd\\rwww-data  5566  0.0  0.4  29076  4152 ? S 08:42  0:00 httpd";
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
               }
               else
               {
                  _loc5_ = "PID   TTY     TIME     CMD\\r3444  pts/1   00:00:00 bash\\r3501  pts/1   00:00:00 ps";
                  this?.console?.setSystemAnswer?.(_loc5_);
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "sudo"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("usage: sudo <command>");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "apachectl"))
               {
                  if(__eq(com?.args?.[1] , "start"))
                  {
                     this?.console?.closeRow?.();
                     (Console ?? __sink).level5_serv = true;
                     gameDriver?.endOfLevel?.(5);
                  }
                  else if(__eq(com?.args?.[1] , "stop"))
                  {
                     this?.console?.closeRow?.();
                     (Console ?? __sink).level5_serv = false;
                  }
                  else if(__eq(com?.args?.[1] , "restart"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(5);
                     (Console ?? __sink).level5_serv = true;
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("usage: apachectl <start | restart | stop>");
                     this?.console?.closeRow?.();
                  }
               }
               else
               {
                  this?.console?.setSu?.("[sudo] password for root:","sudo");
               }
            }
            else if(__eq(com?.name , "su"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSu?.("Password:","su");
               }
               else
               {
                  this?.console?.setSystemAnswer?.("Unknown id: " + com?.args?.[0]);
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "chmod"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man chmod\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("chmod: Permission denied");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "grep"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man grep\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "route"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  _loc5_ = "Kernel IP routing table\\rDestination   Gateway\\t     Genmask       Fl Metric R U Iface\\r192.168.100.0 *             255.255.255.0 U  0      0 0 eth0\\rdefault       192.168.100.1 0.0.0.0       UG 100    0 0 eth0";
                  this?.console?.setSystemAnswer?.(_loc5_);
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("Try \`man route\\' for more information.");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "telnet"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("usage: telnet <host>");
                  this?.console?.closeRow?.();
               }
               else
               {
                  _loc6_ = com?.args?.[0]?.split?.(".");
                  if(_loc6_?.length < 4 && !__eq(com?.args?.[0] , "localhost"))
                  {
                     this?.console?.setSystemAnswer?.("telnet: could not resolve " + com?.args?.[0] + ": Name or service not known");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("Trying " + com?.args?.[0] + "..." + "\\n" + "telnet: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ssh"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man ssh\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.length , 1))
               {
                  if(__eq(com?.args?.[0] , "192.168.100.1"))
                  {
                     (this?.console?.keybord ?? __sink).sutype = "ssh";
                     this?.console?.requestLogin?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
               else if(__eq(com?.args?.length , 3) && __eq(com?.args?.[0] , "-l") && __eq(com?.args?.[2] , "192.168.100.1"))
               {
                  (this?.console?.keybord ?? __sink).sutype = "ssh";
                  this?.console?.requestPassword?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "cd"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "..") || __eq(com?.args?.[0] , "/home/sysadmin/") || __eq(com?.args?.[0] , "/home/sysadmin"))
               {
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("-bash: cd: " + com?.args?.[0] + ": No such file or directory");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "apachectl"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("usage: apachectl <start | restart | stop>");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "start"))
               {
                  this?.console?.closeRow?.();
                  (Console ?? __sink).level5_serv = true;
                  gameDriver?.endOfLevel?.(5);
               }
               else if(__eq(com?.args?.[0] , "stop"))
               {
                  this?.console?.closeRow?.();
                  (Console ?? __sink).level5_serv = false;
               }
               else if(__eq(com?.args?.[0] , "restart"))
               {
                  this?.console?.closeRow?.();
                  gameDriver?.endOfLevel?.(5);
                  (Console ?? __sink).level5_serv = true;
               }
               else
               {
                  this?.console?.setSystemAnswer?.("usage: apachectl <start | restart | stop>");
                  this?.console?.closeRow?.();
               }
            }
         }
         else
         {
            this?.console?.timeoutClose?.();
         }
      }
      else if(__eq(gameDriver?.nowLevel , 6))
      {
         if(__eq(Console?.levelNowServer , "admin"))
         {
            if(__eq(com?.name , "ping"))
            {
               if(__eq(com?.args , undefined) || !(com?.args?.length > 0))
               {
                  this?.console?.setSystemAnswer?.("Usage: ping destination");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "192.168.100.5") || __eq(com?.args?.[0] , "192.168.100.1") || __eq(com?.args?.[0] , "192.168.100.10") || __eq(com?.args?.[0] , "192.168.100.11"))
               {
                  this?.console?.setSystemAnswer?.("PING " + this?.command?.args?.[0] + " (" + this?.command?.args?.[0] + ") 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=1 ttl=64 time=1.66 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=2 ttl=64 time=1.00 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=3 ttl=64 time=1.00 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- 192.168.100.5 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else if(__eq(com?.args?.[0] , "192.168.100.0") || __eq(com?.args?.[0] , "192.168.100.255") || __eq(com?.args?.[0] , "255.255.255.255"))
               {
                  this?.console?.setSystemAnswer?.("Do you want to ping broadcast?");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "0.0.0.0"))
               {
                  this?.console?.setSystemAnswer?.("PING 0.0.0.0 (127.0.0.1) 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=1 ttl=64 time=0.049 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=2 ttl=64 time=0.028 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=3 ttl=64 time=0.030 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- 0.0.0.0 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else if(__eq(com?.args?.[0] , "localhost"))
               {
                  this?.console?.setSystemAnswer?.("PING localhost (127.0.0.1) 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=1 ttl=64 time=0.049 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=2 ttl=64 time=0.028 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=3 ttl=64 time=0.030 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- localhost ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else if(__eq(com?.args?.[0] , "192.168.100.50") || __eq(com?.args?.[0] , "192.168.100.70") || __eq(com?.args?.[0] , "192.168.100.71") || __eq(com?.args?.[0] , "192.168.100.72") || __eq(com?.args?.[0] , "192.168.100.73") || __eq(com?.args?.[0] , "192.168.100.74") || __eq(com?.args?.[0] , "192.168.100.75"))
               {
                  this?.console?.setSystemAnswer?.("PING " + com?.args?.[0] + " (" + com?.args?.[0] + ") 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 192.168.100.5: icmp_seq=1 ttl=64 time=1.66 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 192.168.100.5: icmp_seq=2 ttl=64 time=1.00 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 192.168.100.5: icmp_seq=3 ttl=64 time=1.00 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- 192.168.100.5 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else
               {
                  _loc6_ = com?.args?.[0]?.split?.(".");
                  if(_loc6_?.length < 4)
                  {
                     this?.console?.setSystemAnswer?.("ping: unknown host " + com?.args?.[0]);
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(_loc6_?.[0] , "192") && __eq(_loc6_?.[1] , "168") && __eq(_loc6_?.[2] , "100"))
                  {
                     this?.console?.setSystemAnswer?.("PING 192.168.100." + _loc6_?.[3] + " (192.168.100." + _loc6_?.[3] + ") 56(84) bytes of data.");
                     (this?.int ?? __sink).step = 0;
                     (this?.int ?? __sink).counter = 0;
                     (this?.int ?? __sink).ip = com?.args?.[0];
                     (this?.int ?? __sink).console = this?.console;
                     (this?.int ?? __sink).onEnterFrame = function()
                     {
                        (this ?? __sink).counter++;
                        var _loc2_;
                        if(!(this?.counter < 15))
                        {
                           (this ?? __sink).counter = 0;
                           (this ?? __sink).step++;
                           if(__eq(this?.step , 1))
                           {
                              this?.console?.setSystemAnswer?.("From 192.168.100.5 icmp_seq=1 Destination Host Unreachable");
                           }
                           else if(__eq(this?.step , 2))
                           {
                              this?.console?.setSystemAnswer?.("From 192.168.100.5 icmp_seq=2 Destination Host Unreachable");
                           }
                           else if(__eq(this?.step , 3))
                           {
                              this?.console?.setSystemAnswer?.("From 192.168.100.5 icmp_seq=3 Destination Host Unreachable");
                           }
                           else if(__eq(this?.step , 4))
                           {
                              (this ?? __sink).step = 0;
                              _loc2_ = "\\r--- 192.168.0.6 ping statistics ---\\r3 packets transmitted, 0 received, +3 errors, 100% packet loss, time 2999ms\\r, pipe 3";
                              this?.console?.setSystemAnswer?.(_loc2_);
                              this?.console?.closeRow?.();
                              delete this?.onEnterFrame;
                              this?.removeMovieClip?.();
                           }
                        }
                     };
                  }
                  else
                  {
                     _loc5_ = "PING " + com?.args?.[0] + " (" + com?.args?.[0] + ") 56(84) bytes of data." + "\\n" + "--- {" + com?.args?.[0] + "} ping statistics ---" + "\\n" + "3 packets transmitted, 0 received, 100% packet loss, time " + Math?.round?.(Math?.random?.() * 50 + 1975) + "ms";
                     this?.console?.setSystemAnswer?.(_loc5_);
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ifconfig"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined) || __eq(com?.args?.[0] , "eth0") && __eq(com?.args , 1))
               {
                  _loc5_ = "eth0   Link encap:Ethernet  HWaddr 00:04:ED:57:B1:0B\\r       inet addr:192.168.100.5  Bcast:192.168.100.255  Mask:255.255.255.0\\r       UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1\\r       RX packets:2289172 errors:3 dropped:16 overruns:3 frame:0\\r       TX packets:1400364 errors:0 dropped:0 overruns:0 carrier:0\\r       collisions:0 txqueuelen:1000 \\r       RX bytes:3241591663 (3.0 GB)  TX bytes:114218439 (108.9 MB)\\r       Interrupt:19 Base address:0x2c00";
                  this?.console?.setSystemAnswer?.(_loc5_);
                  this?.console?.closeRow?.();
               }
               else if(!__eq(com?.args?.[0] , "eth0"))
               {
                  this?.console?.setSystemAnswer?.(com?.args?.[0] + ": error fetching interface information: Device not found");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "eth0") && (__eq(com?.args?.[1] , "down") || __eq(com?.args?.[1] , "up")))
               {
                  this?.console?.setSystemAnswer?.("SIOCSIFFLAGS: Permission denied");
                  this?.console?.closeRow?.();
               }
               else
               {
                  _loc6_ = com?.args?.[1]?.split?.(".");
                  if(_loc6_?.length < 4 && !__eq(com?.args?.[1] , "localhost"))
                  {
                     this?.console?.setSystemAnswer?.("Try \`man ifconfig\\' for more information.");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("SIOCSIFFLAGS: Permission denied");
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ls"))
            {
               if(!(com?.args?.lenght > 0))
               {
                  _loc5_ = "pass.txt";
                  this?.console?.setSystemAnswer?.(_loc5_);
                  this?.console?.closeRow?.();
               }
               else
               {
                  _loc5_ = "bash: ls: " + com?.args?.[0] + ": No such file or directory.";
                  this?.console?.setSystemAnswer?.(_loc5_);
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "ps"))
            {
               _loc5_ = "PID   TTY     TIME     CMD\\r3444  pts/1   00:00:00 bash\\r3501  pts/1   00:00:00 ps";
               this?.console?.setSystemAnswer?.(_loc5_);
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.name , "sudo"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("usage: sudo <command>");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSu?.("[sudo] password for root:","sudo");
               }
            }
            else if(__eq(com?.name , "su"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSu?.("Password:","su");
               }
               else
               {
                  this?.console?.setSystemAnswer?.("Unknown id: " + com?.args?.[0]);
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "chmod"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man chmod\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("chmod: Permission denied");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "grep"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man grep\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "route"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  _loc5_ = "Kernel IP routing table\\rDestination   Gateway       Genmask       Fl Metric R U Iface\\r192.168.100.0 *             255.255.255.0 U  0      0 0 eth0\\rdefault       192.168.100.1 0.0.0.0       UG 100    0 0 eth0";
                  this?.console?.setSystemAnswer?.(_loc5_);
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "add"))
               {
                  this?.console?.setSystemAnswer?.("SIOCADDRT: Operation not permitted");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "del"))
               {
                  this?.console?.setSystemAnswer?.("SIOCADDRT: Operation not permitted");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("Try \`man route\\' for more information.");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "telnet"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("usage: telnet <host>");
                  this?.console?.closeRow?.();
               }
               else
               {
                  _loc6_ = com?.args?.[0]?.split?.(".");
                  if(_loc6_?.length < 4 && !__eq(com?.args?.[0] , "localhost"))
                  {
                     this?.console?.setSystemAnswer?.("telnet: could not resolve " + com?.args?.[0] + ": Name or service not known");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("Trying " + com?.args?.[0] + "..." + "\\n" + "telnet: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ssh"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man ssh\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.length , 1))
               {
                  if(__eq(com?.args?.[0] , "192.168.0.21"))
                  {
                     (this?.console?.keybord ?? __sink).behavior = keybordProcessor?.IDLE;
                     this?.console?.setSystemAnswerAnim?.("Login:");
                     (this?.console?.keybord ?? __sink).sutype = "telnet";
                     (this?.int ?? __sink).counter = 0;
                     (this?.int ?? __sink).ip = com?.args?.[0];
                     (this?.int ?? __sink).console = this?.console;
                     (this?.int ?? __sink).step = "login";
                     (this?.int ?? __sink).symb = 0;
                     (this?.int ?? __sink).onEnterFrame = function()
                     {
                        (this ?? __sink).counter++;
                        if(__eq(this?.step , "login"))
                        {
                           if(!(this?.counter < 2))
                           {
                              (this ?? __sink).counter = 0;
                              if(__eq(this?.symb , 0))
                              {
                                 this?.console?.setSystemSymbolAnim?.("a");
                                 (this ?? __sink).symb++;
                              }
                              else if(__eq(this?.symb , 1))
                              {
                                 this?.console?.setSystemSymbolAnim?.("d");
                                 (this ?? __sink).symb++;
                              }
                              else if(__eq(this?.symb , 2))
                              {
                                 this?.console?.setSystemSymbolAnim?.("m");
                                 this?.console?.setSystemAnswerAnim?.("Password:");
                                 (this ?? __sink).symb = 0;
                                 (this ?? __sink).step = "password";
                              }
                           }
                        }
                        else if(__eq(this?.step , "password"))
                        {
                           if(__eq(this?.counter , 20))
                           {
                              this?.console?.changeServer?.("webserv");
                              this?.console?.closeRow?.();
                              delete this?.onEnterFrame?.();
                              this?.removeMovieClip?.();
                           }
                        }
                     };
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
               else if(__eq(com?.args?.length , 2))
               {
                  if(__eq(com?.args?.[0] , "-l"))
                  {
                     if(__eq(com?.args?.[1] , "192.168.0.21"))
                     {
                        (this?.console?.keybord ?? __sink).sutype = "ssh";
                        this?.console?.requestPassword?.();
                     }
                     else
                     {
                        this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                        this?.console?.closeRow?.();
                     }
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
               else if(__eq(com?.args?.length , 3))
               {
                  if(__eq(com?.args?.[0] , "-l") && __eq(com?.args?.[1] , "adm") && __eq(com?.args?.[2] , "192.168.0.21"))
                  {
                     (this?.console?.keybord ?? __sink).behavior = keybordProcessor?.IDLE;
                     this?.console?.setSystemAnswerAnim?.("Password:");
                     (this?.console?.keybord ?? __sink).sutype = "telnet";
                     (this?.int ?? __sink).counter = 0;
                     (this?.int ?? __sink).ip = com?.args?.[0];
                     (this?.int ?? __sink).console = this?.console;
                     (this?.int ?? __sink).step = "password";
                     (this?.int ?? __sink).symb = 0;
                     (this?.int ?? __sink).onEnterFrame = function()
                     {
                        (this ?? __sink).counter++;
                        if(__eq(this?.step , "password"))
                        {
                           if(__eq(this?.counter , 20))
                           {
                              this?.console?.changeServer?.("webserv");
                              this?.console?.closeRow?.();
                              delete this?.onEnterFrame?.();
                              this?.removeMovieClip?.();
                           }
                        }
                     };
                  }
                  else if(__eq(com?.args?.[0] , "-l") && !__eq(com?.args?.[1] , "adm") && __eq(com?.args?.[2] , "192.168.0.21"))
                  {
                     (this?.console?.keybord ?? __sink).sutype = "ssh";
                     this?.console?.requestPassword?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
               else
               {
                  this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "cd"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "..") || __eq(com?.args?.[0] , "/home/sysadmin/") || __eq(com?.args?.[0] , "/home/sysadmin"))
               {
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("-bash: cd: " + com?.args?.[0] + ": No such file or directory");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "apachectl"))
            {
               this?.console?.setSystemAnswer?.("-bash: apachectl: command not found");
               this?.console?.closeRow?.();
            }
         }
         else if(__eq(Console?.levelNowServer , "webserv"))
         {
            if(__eq(com?.name , "ping"))
            {
               if(__eq(com?.args , undefined) || !(com?.args?.length > 0))
               {
                  this?.console?.setSystemAnswer?.("Usage: ping destination");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "192.168.100.5") || __eq(com?.args?.[0] , "192.168.100.1") || __eq(com?.args?.[0] , "192.168.100.10") || __eq(com?.args?.[0] , "192.168.100.11"))
               {
                  if(__eq(Console?.level3_eth1 , true))
                  {
                     this?.console?.setSystemAnswer?.("PING " + this?.command?.args?.[0] + " (" + this?.command?.args?.[0] + ") 56(84) bytes of data.");
                     (this?.int ?? __sink).step = 0;
                     (this?.int ?? __sink).counter = 0;
                     (this?.int ?? __sink).ip = com?.args?.[0];
                     (this?.int ?? __sink).console = this?.console;
                     (this?.int ?? __sink).onEnterFrame = function()
                     {
                        (this ?? __sink).counter++;
                        var _loc2_;
                        if(!(this?.counter < 15))
                        {
                           (this ?? __sink).counter = 0;
                           (this ?? __sink).step++;
                           if(__eq(this?.step , 1))
                           {
                              this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=1 ttl=64 time=1.66 ms");
                           }
                           else if(__eq(this?.step , 2))
                           {
                              this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=2 ttl=64 time=1.00 ms");
                           }
                           else if(__eq(this?.step , 3))
                           {
                              this?.console?.setSystemAnswer?.("64 bytes from " + this?.ip + ": icmp_seq=3 ttl=64 time=1.00 ms");
                           }
                           else if(__eq(this?.step , 4))
                           {
                              (this ?? __sink).step = 0;
                              _loc2_ = "\\r--- 192.168.100.5 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                              this?.console?.setSystemAnswer?.(_loc2_);
                              this?.console?.closeRow?.();
                              delete this?.onEnterFrame;
                              this?.removeMovieClip?.();
                           }
                        }
                     };
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("connect: Network is unreachable");
                     this?.console?.closeRow?.();
                  }
               }
               else if(__eq(com?.args?.[0] , "192.168.100.0") || __eq(com?.args?.[0] , "192.168.100.255") || __eq(com?.args?.[0] , "255.255.255.255"))
               {
                  if(__eq(Console?.level3_eth1 , true))
                  {
                     this?.console?.setSystemAnswer?.("Do you want to ping broadcast?");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("connect: Network is unreachable");
                     this?.console?.closeRow?.();
                  }
               }
               if(__eq(com?.args , undefined) || !(com?.args?.length > 0))
               {
                  this?.console?.setSystemAnswer?.("Usage: ping destination");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "255.255.255.255"))
               {
                  this?.console?.setSystemAnswer?.("Do you want to ping broadcast?");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "0.0.0.0"))
               {
                  this?.console?.setSystemAnswer?.("PING 0.0.0.0 (127.0.0.1) 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=1 ttl=64 time=0.049 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=2 ttl=64 time=0.028 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from 127.0.0.1: icmp_seq=3 ttl=64 time=0.030 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- 0.0.0.0 ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else if(__eq(com?.args?.[0] , "localhost"))
               {
                  this?.console?.setSystemAnswer?.("PING localhost (127.0.0.1) 56(84) bytes of data.");
                  (this?.int ?? __sink).step = 0;
                  (this?.int ?? __sink).counter = 0;
                  (this?.int ?? __sink).ip = com?.args?.[0];
                  (this?.int ?? __sink).console = this?.console;
                  (this?.int ?? __sink).onEnterFrame = function()
                  {
                     (this ?? __sink).counter++;
                     var _loc2_;
                     if(!(this?.counter < 15))
                     {
                        (this ?? __sink).counter = 0;
                        (this ?? __sink).step++;
                        if(__eq(this?.step , 1))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=1 ttl=64 time=0.049 ms");
                        }
                        else if(__eq(this?.step , 2))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=2 ttl=64 time=0.028 ms");
                        }
                        else if(__eq(this?.step , 3))
                        {
                           this?.console?.setSystemAnswer?.("64 bytes from localhost (127.0.0.1): icmp_seq=3 ttl=64 time=0.030 ms");
                        }
                        else if(__eq(this?.step , 4))
                        {
                           (this ?? __sink).step = 0;
                           _loc2_ = "\\r--- localhost ping statistics ---\\r3 packets transmitted, 3 received, 0% packet loss, time 1998ms\\rrtt min/avg/max/mdev = 1.005/1.224/1.661/0.310 ms";
                           this?.console?.setSystemAnswer?.(_loc2_);
                           this?.console?.closeRow?.();
                           delete this?.onEnterFrame;
                           this?.removeMovieClip?.();
                        }
                     }
                  };
               }
               else
               {
                  _loc6_ = com?.args?.[0]?.split?.(".");
                  if(_loc6_?.length < 4)
                  {
                     this?.console?.setSystemAnswer?.("ping: unknown host " + com?.args?.[0]);
                     this?.console?.closeRow?.();
                  }
                  else if(__eq(_loc6_?.[0] , "192") && __eq(_loc6_?.[1] , "168"))
                  {
                     this?.console?.setSystemAnswer?.("Network is unreachable");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     _loc5_ = "PING " + com?.args?.[0] + " (" + com?.args?.[0] + ") 56(84) bytes of data." + "\\n" + "--- {" + com?.args?.[0] + "} ping statistics ---" + "\\n" + "3 packets transmitted, 0 received, 100% packet loss, time " + Math?.round?.(Math?.random?.() * 50 + 1975) + "ms";
                     this?.console?.setSystemAnswer?.(_loc5_);
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ifconfig"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined) || __eq(com?.args?.[0] , "eth0") && __eq(com?.args , 1))
               {
                  _loc5_ = "eth0   Link encap:Ethernet  HWaddr 00:11:D2:57:B1:0C  \\r  inet addr:192.168.0.21  Bcast:192.168.0.255  Mask:255.255.255.0\\r  UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1\\r  RX packets:2289172 errors:3 dropped:16 overruns:3 frame:0\\r  TX packets:1400364 errors:0 dropped:0 overruns:0 carrier:0\\r  collisions:0 txqueuelen:1000 \\r  RX bytes:3241591663 (3.0 GB)  TX bytes:114218439 (108.9 MB)\\r  Interrupt:19 Base address:0x2c00";
                  this?.console?.setSystemAnswer?.(_loc5_);
                  this?.console?.closeRow?.();
               }
               else
               {
                  _loc6_ = com?.args?.[1]?.split?.(".");
                  if(_loc6_?.length < 4 && !__eq(com?.args?.[1] , "localhost"))
                  {
                     this?.console?.setSystemAnswer?.("Try \`man ifconfig\\' for more information.");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("SIOCSIFFLAGS: Permission denied");
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ls"))
            {
               _loc5_ = "pidgin-guifications_2.14-3_i386.deb\\r??????? - black.mp3\\r??????? - black normal.mp3 \\r??????? - cemetary.mp3 \\r??????? - ? ?????? ? ????.mp3 \\r????????? - ? ????????? ??? ??????.mp3 \\r??????? - ?? ????.mp3 \\r??????? - ???? ? ???????.mp3 \\r??????? - ????? ? ????????????.mp3 \\r??????? - ????? ?????.mp3 \\r??????? - ????? ????.mp3 \\r??????? - ????? ????.mp3 \\r??????? - ?????????.mp3 \\r??????? - ????????????.mp3 \\r??????? - ??????????.mp3 \\r??????? - ??????????? ????.mp3 \\r??????? - ????????? ??.mp3 \\r??????? - ????????? ??? ??????.mp3 \\r??????? - ?????????????.mp3 \\r??????? - ???????????????3.mp3 \\r??????? - ????????? zsc.mp3 \\r??????? - ?????.mp3 \\r??????? - ?????.mp3 \\r??????? - redivider.mp3 \\r??????? - Waiting for tomorrow.mp3 \\r??? ?????? - SHAKE.mp3 \\r??????? - ??? ???? ? ???????.mp3 \\r??????? - ????? ???.mp3 \\r??????? - ??????.mp3 \\r??????? - ?????.mp3 \\r??????? - ?????.mp3";
               this?.console?.setSystemAnswer?.(_loc5_);
               this?.console?.closeRow?.();
            }
            else if(__eq(com?.name , "ps"))
            {
               if(__eq(com?.args?.[0] , "-uac") && __eq(com?.args?.[1] , "|") && __eq(com?.args?.[2] , "grep") && __eq(com?.args?.[3] , "httpd"))
               {
                  if(__eq(Console?.level5_serv , false))
                  {
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     _loc4_ = "www-data  5562  0.0  0.4  29076  4152 ? S 08:42  0:00 httpd\\rwww-data  5563  0.0  0.4  29076  4152 ? S 08:42  0:00 httpd\\rwww-data  5564  0.0  0.4  29076  4152 ? S 08:42  0:00 httpd\\rwww-data  5565  0.0  0.4  29076  4152 ? S 08:42  0:00 httpd\\rwww-data  5566  0.0  0.4  29076  4152 ? S 08:42  0:00 httpd";
                     this?.console?.setSystemAnswer?.(_loc4_);
                     this?.console?.closeRow?.();
                  }
               }
               else
               {
                  _loc5_ = "PID   TTY     TIME     CMD\\r3444  pts/1   00:00:00 bash\\r3501  pts/1   00:00:00 ps";
                  this?.console?.setSystemAnswer?.(_loc5_);
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "sudo"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("usage: sudo <command>");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "chmod"))
               {
                  if(__eq(com?.args?.[2] , "644") && __eq(com?.args?.[3] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[2] , "664") && __eq(com?.args?.[3] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[2] , "666") && __eq(com?.args?.[3] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[2] , "667") && __eq(com?.args?.[3] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[2] , "674") && __eq(com?.args?.[3] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[2] , "676") && __eq(com?.args?.[3] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[2] , "677") && __eq(com?.args?.[3] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[2] , "764") && __eq(com?.args?.[3] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[2] , "766") && __eq(com?.args?.[3] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[2] , "767") && __eq(com?.args?.[3] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[2] , "774") && __eq(com?.args?.[3] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[2] , "776") && __eq(com?.args?.[3] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[2] , "777") && __eq(com?.args?.[3] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[1] , "664") && __eq(com?.args?.[2] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[1] , "644") && __eq(com?.args?.[2] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[1] , "666") && __eq(com?.args?.[2] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[1] , "667") && __eq(com?.args?.[2] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[1] , "674") && __eq(com?.args?.[2] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[1] , "676") && __eq(com?.args?.[2] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[1] , "677") && __eq(com?.args?.[2] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[1] , "764") && __eq(com?.args?.[2] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[1] , "766") && __eq(com?.args?.[2] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[1] , "767") && __eq(com?.args?.[2] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[1] , "774") && __eq(com?.args?.[2] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[1] , "776") && __eq(com?.args?.[2] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else if(__eq(com?.args?.[1] , "777") && __eq(com?.args?.[2] , "/files"))
                  {
                     this?.console?.closeRow?.();
                     gameDriver?.endOfLevel?.(6);
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("Try \`man chmod\\' for more information.");
                     this?.console?.closeRow?.();
                  }
               }
               else
               {
                  this?.console?.setSu?.("[sudo] password for root:","sudo");
               }
            }
            else if(__eq(com?.name , "su"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSu?.("Password:","su");
               }
               else
               {
                  this?.console?.setSystemAnswer?.("Unknown id: " + com?.args?.[0]);
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "chmod"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man chmod\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("chmod: Permission denied");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "grep"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man grep\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "route"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  _loc5_ = "Kernel IP routing table\\rDestination\\tGateway\\tGenmask\\tFlags\\tMetric\\tRef\\tUse\\tIface\\r192.168.0.0\\t*\\t\\t255.255.255.0\\tU\\t0\\t0\\t0\\teth0\\rlink-local\\t*\\t\\t255.255.0.0\\tU\\t1000\\t0\\t0\\teth0\\rdefault\\t\\t192.168.0.26\\t0.0.0.0\\t\\tUG\\t100\\t0\\t0\\teth0";
                  this?.console?.setSystemAnswer?.(_loc5_);
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("Try \`man route\\' for more information.");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "telnet"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("usage: telnet <host>");
                  this?.console?.closeRow?.();
               }
               else
               {
                  _loc6_ = com?.args?.[0]?.split?.(".");
                  if(_loc6_?.length < 4 && !__eq(com?.args?.[0] , "localhost"))
                  {
                     this?.console?.setSystemAnswer?.("telnet: could not resolve " + com?.args?.[0] + ": Name or service not known");
                     this?.console?.closeRow?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("Trying " + com?.args?.[0] + "..." + "\\n" + "telnet: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
            }
            else if(__eq(com?.name , "ssh"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("Try \`man ssh\\' for more information.");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.length , 1))
               {
                  if(__eq(com?.args?.[0] , "192.168.100.1"))
                  {
                     (this?.console?.keybord ?? __sink).sutype = "ssh";
                     this?.console?.requestLogin?.();
                  }
                  else
                  {
                     this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                     this?.console?.closeRow?.();
                  }
               }
               else if(__eq(com?.args?.length , 3) && __eq(com?.args?.[0] , "-l") && __eq(com?.args?.[2] , "192.168.100.1"))
               {
                  (this?.console?.keybord ?? __sink).sutype = "ssh";
                  this?.console?.requestPassword?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("ssh: Unable to connect to remote host: Connection refused");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "cd"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "..") || __eq(com?.args?.[0] , "/home/sysadmin/") || __eq(com?.args?.[0] , "/home/sysadmin"))
               {
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("-bash: cd: " + com?.args?.[0] + ": No such file or directory");
                  this?.console?.closeRow?.();
               }
            }
            else if(__eq(com?.name , "apachectl"))
            {
               if(!(com?.args?.length > 0) || __eq(com?.args , undefined))
               {
                  this?.console?.setSystemAnswer?.("usage: apachectl <start | restart | stop>");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "start"))
               {
                  this?.console?.setSystemAnswer?.("webserver already work! =)");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "stop"))
               {
                  this?.console?.setSystemAnswer?.("webserver already work! =)");
                  this?.console?.closeRow?.();
               }
               else if(__eq(com?.args?.[0] , "restart"))
               {
                  this?.console?.setSystemAnswer?.("webserver already work! =)");
                  this?.console?.closeRow?.();
               }
               else
               {
                  this?.console?.setSystemAnswer?.("usage: apachectl <start | restart | stop>");
                  this?.console?.closeRow?.();
               }
            }
         }
         else
         {
            this?.console?.timeoutClose?.();
         }
      }
   }
}

return {gameDriver, Command, ConsoleCommands, commandProcessor, keybordProcessor, Console, levelCommands, levelCommands2, levelCommands3};
`,Ye={save:{key:"sysadmin_save",legacy:"sysadmin-js.save.v1"},sound:{key:"sysadmin_sound",legacy:"sysadmin-js.sound.v1"}};function gn(i){const n=Ye[i];if(!n)throw new Error(`unknown slot "${i}"`);return n}function Wn({store:i=null,storage:n=globalThis.localStorage}={}){return{read(e){const{key:t,legacy:s}=gn(e);try{if(i){const o=i.get(t,null);if(typeof o=="string")return o}return n?.getItem(s)??null}catch{return null}},write(e,t){const{key:s,legacy:o}=gn(e);try{i?i.set(s,t):n?.setItem(o,t)}catch{}},remove(e){const{key:t,legacy:s}=gn(e);try{i?.remove(t)}catch{}try{n?.removeItem(s)}catch{}}}}let mn=Wn();const Vn=i=>mn.read(i),Qn=(i,n)=>mn.write(i,n),ze=i=>mn.remove(i);async function We({base:i=globalThis.document?.baseURI,importer:n=t=>import(t),leave:e=t=>globalThis.location.assign(t)}={}){try{const{default:t}=await n(new URL("../../_platform/batm.js",i).href);return await t.init({headerColor:"#000000",backgroundColor:"#000000",slugs:["sysadmin"]}),mn=Wn({store:t.store}),t.back.show(()=>{try{t.store.flush()}catch{}e(new URL("../../",i).href)}),t}catch(t){return console.info("sysadmin: running without batmGAMES",t?.message),null}}const $n="save";let Jn=!0;function Ve(){Jn=!1}const hn=30,Zn=55;function Nn(i,n){const e={};for(const t of Object.keys(i)){if(t.startsWith("$")||n&&n(t))continue;const s=i[t],o=typeof s;(o==="string"||o==="number"||o==="boolean")&&(e[t]=s)}return e}function Qe(){try{const i=Vn($n);if(!i)return null;const n=JSON.parse(i);return n&&n.v===1&&n.frame>=hn&&n.frame<=Zn?n:null}catch{return null}}function ne(){ze($n)}function Tn(i){const n=i.frame,e=n===45||n===46||n<35?1:n<=42?2:3,t=i.driver&&i.driver.nowLevel?i.driver.nowLevel:1;return`день ${e}, задание ${Math.min(t,7)}`}function Je(i,n){const e=i.root.$raw;return{v:1,time:Date.now(),frame:e.$frame,driver:{etap:n.gameDriver.etap,nowLevel:n.gameDriver.nowLevel},consoleLevel:n.Console.level,global:Nn(i.avm.global),root:Nn(e,t=>e.$byName&&e.$byName.has(t))}}function Ze(i,n){let e=-1,t=!0;const s=i.hooks.afterTick;i.hooks.afterTick=o=>{s&&s(o);const r=o.root.$raw.$frame;if(r!==e&&(e=r,!(!t||!Jn||r<hn))){if(r>Zn){ne();return}try{Qn($n,JSON.stringify(Je(o,n)))}catch(l){console.warn("save failed",l),t=!1}}}}function nt(i,n,e){const t=i.root.$self;t.gotoAndStop(26),i.drainActions(),t.gotoAndStop(29),i.drainActions(),t.gotoAndStop(hn),i.drainActions(),Object.assign(i.avm.global,e.global||{});const s=i.root.$raw;for(const[o,r]of Object.entries(e.root||{}))s.$byName.has(o)||(s[o]=r);e.driver&&(n.gameDriver.etap=e.driver.etap,n.gameDriver.nowLevel=e.driver.nowLevel),e.consoleLevel!==void 0&&(n.Console.level=e.consoleLevel),e.frame!==hn&&(t.gotoAndStop(e.frame),i.drainActions())}const et=58,tt=2671,st=2664,ot=2670,bn={x0:166,x1:634,y0:206,y1:380},it={x0:30,x1:770,y0:478,y1:540},rt="Поздравляем!",lt=["Ты прошёл «Симулятор системного администратора» до конца.","Сеть настроена, серверы работают, пользователи довольны — а значит, доволен и босс."],at="Отличная работа, админ!";function Fn(i,n,e){const t=Math.round(e.x0*n),s=Math.round(e.x1*n),o=Math.round(e.y0*n),r=Math.round(e.y1*n),l=s-t+1,a=r-o+1,_=i.getImageData(t,o,l,a),c=_.data;for(let p=0;p<a;p++){const d=p*l*4,u=(p*l+l-1)*4;for(let g=1;g<l-1;g++){const w=g/(l-1),f=(p*l+g)*4;for(let k=0;k<4;k++)c[f+k]=c[d+k]*(1-w)+c[u+k]*w}}i.putImageData(_,t,o)}function _t(i,n,e){const t=[];let s="";for(const o of n.split(" ")){const r=s?s+" "+o:o;s&&i.measureText(r).width>e?(t.push(s),s=o):s=r}return s&&t.push(s),t}function ct(i,n){Fn(i,n,bn),Fn(i,n,it),i.save(),i.setTransform(n,0,0,n,0,0),i.textAlign="center",i.textBaseline="alphabetic";const e=400;i.font='600 20px "ui-inter", Arial, sans-serif';const t=[];i.font='400 14px "ui-inter", Arial, sans-serif';for(const l of lt)t.push(..._t(i,l,450));const s=21,o=26+t.length*s+12+s;let r=(bn.y0+bn.y1)/2-o/2+18;i.fillStyle="#1c1c1c",i.font='600 20px "ui-inter", Arial, sans-serif',i.fillText(rt,e,r),r+=30,i.fillStyle="#8c1010",i.font='400 14px "ui-inter", Arial, sans-serif';for(const l of t)i.fillText(l,e,r),r+=s;r+=12,i.fillStyle="#1c1c1c",i.font='600 15px "ui-inter", Arial, sans-serif',i.fillText(at,e,r),i.restore()}function ht(i){i.assets.rasterHooks.set(st,ct);const n=i.hooks.afterTick;i.hooks.afterTick=e=>{if(n&&n(e),e.root.$raw.$frame===et){for(const t of e.root.$raw.$children)if(t.$id===tt)for(const s of t.$children||[])(s.$name==="bled_btn"||s.$name==="priz_btn"||s.$id===ot)&&s.$visible&&(s.$visible=!1)}}}const ee="sound";function mt(){try{const i=JSON.parse(Vn(ee));return i&&typeof i=="object"?i:null}catch{return null}}function pt(i){Qn(ee,JSON.stringify(i))}function dt(i){let n=mt(),e=!1,t=n?JSON.stringify(n):"";const s=i.hooks.afterTick;i.hooks.afterTick=o=>{s&&s(o);const r=o.avm.global,l=o.root.so,a=l&&l.alpha_mow&&l.alpha_mow.alphas&&l.alpha_mow.alphas.slider;if(!a||r.ist!==!0){if(n&&!e){const u=n.on===!1?0:typeof n.x=="number"?n.x*3/100:1;o.sound&&o.sound.globalVolume!==u&&(o.sound.globalVolume=u,o.sound.refreshVolumes())}return}const _=l.sol;if(!e&&(e=!0,n)){if(typeof n.x=="number"&&isFinite(n.x)){const u=Math.max(+r.left_g||0,Math.min(+r.right_g||n.x,n.x));a._x=u,r.xvol_g=u}typeof n.on=="boolean"&&(r.sndcheck=n.on,_&&_.gotoAndStop(n.on?1:2))}const c=Math.round(a._x*100)/100;if(!isFinite(c))return;if(!o.root.mys7&&o.sound){const u=r.sndcheck===!1?0:c*3/100;o.sound.globalVolume!==u&&(o.sound.globalVolume=u,o.sound.refreshVolumes())}r.xvol_g=c;const p={x:c,on:r.sndcheck!==!1},d=JSON.stringify(p);d!==t&&(t=d,n=p,pt(p))}}const nn=[1322,2512],Sn=1152,Ln=1321,ft=1230,On="jsGastIPs",kn=911,Bn=22,wn="jsSecrIP",ut="192.168.100.20",gt=2512,bt=["192.168.0.18","192.168.0.19","192.168.0.22","192.168.0.23","192.168.0.24","192.168.0.27","192.168.0.28","192.168.0.30"];function yn(i,n,e){for(const t of i.chars[n].frames)for(const s of t)if(s[0]==="p"&&s[1].c===e&&s[1].m)return s[1].m;return null}function kt(i){const n=[];for(const e of i.chars[Sn].frames)for(const t of e){const s=t[1];t[0]==="p"&&s&&/^t[1-8]$/.test(s.n||"")&&s.c&&(n[+s.n.slice(1)-1]=[s.c,s.m])}return n}function wt(i){const n=i.movie,e=kt(n);if(e.length!==8||e.some(f=>!f))return;const t=yn(n,nn[0],Sn),s=yn(n,nn[0],Ln);if(!t||!s)return;const o=T(H(s),t);let r=null;n.chars[kn].frames[Bn-1].forEach(f=>{f[0]==="p"&&f[1].n==="t1"&&f[1].c&&(r=[f[1].c,f[1].m])});const l=yn(n,nn[0],kn),a=r&&l?T(T(H(s),l),r[1]):null,_=[],c=(f,k)=>{for(const h of f.$children||[])nn.includes(h.$id)?_.push(h):k<3&&h.$children&&c(h,k+1)},p=i.hooks.afterTick;i.hooks.afterTick=f=>{p&&p(f),_.length=0,c(f.root.$raw,0);for(const k of _)if(k.$visible)for(const h of k.$children)h.$id===Sn?d(f,h):h.$id===kn?g(f,h):h.$id===Ln&&w(f,h,k.$id)};function d(f,k){const h=k.$self,m=[];for(let b=1;b<=8;b++){const y=h["t"+b];m.push(y&&typeof y.text=="string"?y.text.trim():"")}m.every(b=>b)&&(f.avm.global[On]=m.join("|"))}function u(f,k){return String(f.avm.global[wn]||"")||(k===gt?ut:"")}function g(f,k){const h=k.$self;if(k.$frame===Bn){const y=h.t1,q=h.comp1;y&&q&&q.$raw.$frame>1&&String(y.text).trim()&&(f.avm.global[wn]=String(y.text).trim()),k.$secrTf&&(k.$removeChild(k.$secrTf),k.$secrTf=null);return}const m=String(f.avm.global[wn]||"");if(!m||k.$secrTf||!r)return;const b=f.makeTextField({...n.chars[r[0]],readOnly:!0,noSelect:!0},r[0]);k.$addChild(b,2e4,"secrIp"),b.$m=r[1],b.text=m,k.$secrTf=b}function w(f,k,h){const m=k.$children.find(y=>y.$id===ft);if(!m)return;if(m.$ips){if(m.$ipsM===m.$m)return}else{const y=String(f.avm.global[On]||"").split("|"),q=y.length===8&&y.every(A=>A)?y:bt;m.$ips=e.map(([A],R)=>{const D=f.makeTextField({...n.chars[A],readOnly:!0,noSelect:!0},A);return m.$addChild(D,2e4+R,"ip"+(R+1)),D.text=q[R],D});const $=a&&u(f,h);if($){const A=f.makeTextField({...n.chars[r[0]],readOnly:!0,noSelect:!0},r[0]);m.$addChild(A,20010,"secrIp"),A.text=$,m.$secrTf=A}}m.$ipsM=m.$m;const b=H(m.$m)||[1,0,0,1,0,0];e.forEach(([,y],q)=>{m.$ips[q].$m=T(b,T(o,y))}),m.$secrTf&&(m.$secrTf.$m=T(b,a))}}const yt="pidgin-guifications_2.14-3_i386.deb\r??????? - black.mp3\r??????? - black normal.mp3 \r??????? - cemetary.mp3 \r??????? - ? ?????? ? ????.mp3 \r????????? - ? ????????? ??? ??????.mp3 \r??????? - ?? ????.mp3 \r??????? - ???? ? ???????.mp3 \r??????? - ????? ? ????????????.mp3 \r??????? - ????? ?????.mp3 \r??????? - ????? ????.mp3 \r??????? - ????? ????.mp3 \r??????? - ?????????.mp3 \r??????? - ????????????.mp3 \r??????? - ??????????.mp3 \r??????? - ??????????? ????.mp3 \r??????? - ????????? ??.mp3 \r??????? - ????????? ??? ??????.mp3 \r??????? - ?????????????.mp3 \r??????? - ???????????????3.mp3 \r??????? - ????????? zsc.mp3 \r??????? - ?????.mp3 \r??????? - ?????.mp3 \r??????? - redivider.mp3 \r??????? - Waiting for tomorrow.mp3 \r??? ?????? - SHAKE.mp3 \r??????? - ??? ???? ? ???????.mp3 \r??????? - ????? ???.mp3 \r??????? - ??????.mp3 \r??????? - ?????.mp3 \r??????? - ?????.mp3",vt=["login: buhgalter pass: 19650312","login: boss pass: boss2008","login: kotenok_mur pass: kotenok_mur","login: menedger pass: qwerty","login: lekha pass: lekha_rulez","login: ork pass: 1000_fragov","login: designer pass: photoshop"].join(`
`),vn=["127.0.0.1       localhost","192.168.100.5   admin","192.168.100.1   serv1","192.168.100.10  printer","192.168.100.11  boss","192.168.0.21    webserv"].join(`
`);function St(i){const n="ÿØ¤Ã©♦☺▒ÐŠ¶ž±µ¿ÆŒ×þ§øß¬¯°·";let e=0;for(const o of i)e=e*31+o.charCodeAt(0)>>>0;let s=(i.endsWith(".deb")?`!<arch>
debian-binary   1199283723  0     0     100644  4`:"ID3\0\0\0\0\x07vTIT2")+`
`;for(let o=0;o<3;o++){for(let r=0;r<54;r++)e=e*1103515245+12345>>>0,s+=n[(e>>>16)%n.length];s+=`
`}return s.trimEnd()}function Un(i){const n={};for(const e of yt.split("\r")){const t=e.trim();n[i+"/"+t]=()=>St(t)}return n}const Hn={admin:{home:"/home/admin",files:{"/home/admin/pass.txt":vt,"/etc/hostname":"admin","/etc/hosts":vn}},serv1:{home:"/home/adm",files:{...Un("/home/adm"),"/etc/hostname":"serv1","/etc/hosts":vn}},webserv:{home:"/home/admin",files:{...Un("/home/admin"),"/etc/hostname":"webserv","/etc/hosts":vn},dirs:["/files"]}};function te(i){return Hn[i]||Hn.admin}function xt(i){const n=[];for(const e of i.split("/"))!e||e==="."||(e===".."?n.pop():n.push(e));return"/"+n.join("/")}function se(i,n){const e=te(i);return n=String(n).trim().replace(/^(["'])(.*)\1$/,"$2"),n==="~"?n=e.home:n.startsWith("~/")?n=e.home+n.slice(1):n.startsWith("/")||(n=e.home+"/"+n),xt(n)}function qt(i,n){if(n==="/"||i.dirs&&i.dirs.includes(n))return!0;const e=n+"/";return Object.keys(i.files).some(t=>t.startsWith(e))}function Rn(i,n){const e=te(i),t=se(i,n),s=e.files[t];return s!==void 0?{text:typeof s=="function"?s():s}:{error:qt(e,t)?"Is a directory":"No such file or directory"}}const At=["NAME","cat - concatenate files and print on the standard output","","SYNOPSIS","cat FILE...","","DESCRIPTION","Concatenate FILE(s) to standard output. A FILE is given either with a full path (/home/admin/pass.txt) or relative to the home directory (pass.txt, ./pass.txt, ~/pass.txt).","","EXAMPLES","cat pass.txt","       Output the contents of pass.txt.","","cat /etc/hosts /etc/hostname","       Output the contents of both files, one after the other."].join("\r"),$t=["NAME","clear - clear the terminal screen","","SYNOPSIS","clear","","DESCRIPTION","clear clears your screen if this is possible. Ctrl+C and Ctrl+L do the same here."].join("\r"),Tt=i=>String(i).replace(/\n/g,"\r");function oe(i,n){const e=n.join(" ");return n.length>1&&!Rn(i,e).error?[e]:n}function Rt(i,n,e){if(!e.length){i.setSystemAnswer("Try `man cat' for more information.");return}const t=[];for(const s of oe(n,e)){const o=Rn(n,s);t.push(o.error?"cat: "+s+": "+o.error:Tt(o.text))}i.setSystemAnswer(t.join("\r"))}function Ct(i,n,e){const[t,...s]=e;if(!s.length)return i.setSystemAnswer("Usage: grep PATTERN FILE...\rTry `man grep' for more information."),[];const o=[],r=[];for(const l of oe(n,s)){const a=Rn(n,l);if(a.error){o.push("grep: "+l+": "+a.error);continue}for(const _ of a.text.split(`
`))_.includes(t)&&(o.push(_),r.push(se(n,l)))}return o.length&&i.setSystemAnswer(o.join("\r")),r}function It(i){const n=i.commandProcessor,e=n.prototype.doCommand;n.prototype.doCommand=function(l){const a=i.gameDriver,_=i.Console,c=l&&l.name,p=(l&&l.args||[]).join(" ").split(/[\s\u00a0]+/).filter(Boolean),d=_.levelNowServer;if(c==="cat"){Rt(this.console,d,p),this.console.closeRow();return}if(c==="man"&&p[0]==="cat"){this.console.setSystemAnswerMan(At);return}if(c==="clear"){this.console.clearScreen();return}if(c==="man"&&p[0]==="clear"){this.console.setSystemAnswerMan($t);return}if(c==="grep"&&p.length>=1){const u=Ct(this.console,d,p);this.console.closeRow(),p[0]==="kotenok_mur"&&u.includes("/home/admin/pass.txt")&&d==="admin"&&a.nowLevel===4&&a.etap==="four1"&&a.endOfLevel(4);return}return e.call(this,l)};const t=i.Console;t.prototype.clearScreen=function(){const l=this.parent&&this.parent.$raw,a=this.selection&&this.selection.$raw;if(l)for(const _ of[...l.$children])_!==a&&l.$removeChild(_);this.letterArray=[],this.nowAns=void 0,this.parent._y=0,this.nowY=this.baseY-15,this.closeRow()};const s=t.prototype.closeRow;t.prototype.closeRow=function(){const l=s.apply(this,arguments),a=this._bounds.height-5;return this.parent._y+this.parent._height>a&&(this.parent._y=a-this.parent._height),l};const o=t.prototype.createRequest;t.prototype.createRequest=function(l){return typeof l=="string"&&(l=l.replace(/Display all (\d+) possibilities/,(a,_)=>`Display all ${+_+2} possibilities`)),o.call(this,l)};const r=t.prototype.setSystemAnswer;t.prototype.setSystemAnswer=function(l){if(typeof l=="string"&&l.startsWith("ssh            man")){const a=l.split(/\s+/).filter(Boolean);a.push("cat","clear");const _=[];for(let c=0;c<a.length;c+=3)_.push(a.slice(c,c+3).map(p=>p.padEnd(15)).join("").trimEnd());l=_.join("\r")}return r.call(this,l)}}const Pt="1720",Dt=1696;function Mt(i){const n=i.chars[Pt],e=n&&n.frames&&n.frames[1];e&&(n.frames[1]=e.filter(t=>!(t[0]==="s"&&t[1]===Dt)))}function Et(i,n){window.addEventListener("keydown",e=>{if(!e.ctrlKey||e.metaKey||e.altKey||e.code!=="KeyC"&&e.code!=="KeyL")return;const t=i.root&&i.root.MainConsole;!t||typeof t.clearScreen!="function"||i.avm.global.consEnabled===!1||(e.preventDefault(),t.clearScreen())},{capture:!0})}const jt=3;function Nt(i){i.avm.intervalRepeat=n=>n==="LetterByLetter"?jt:1}const Ft=700,Lt=27,Ot=29,Bt=8,Ut=500;function Ht(i){let n=[],e=[];const t=i.hooks.afterTick;i.hooks.afterTick=s=>{t&&t(s);const o=s.root.$self,r=s.root.$raw.$frame;if(r===Lt){Array.isArray(o.m_gas)&&(o.m_gas=o.m_gas.join(","));for(let l=0;l<Bt;l++){const a=o["s"+l];if(a&&a.n===""&&(a.n=void 0),a&&a.$raw.$timeline){const _=s.root.$raw.$detached,c=new Set(_);a.swapDepths(Ut+l);for(const p of _)c.has(p)||e.push(p);n.push(a)}}}else if(n.length&&(r!==Ot||o.perehods&&o.perehods._visible)){for(const l of n)l.$raw.$parent&&l.$raw.$parent.$removeChild(l.$raw);for(const l of e)s.root.$raw.$detached.delete(l);e=[],n=[]}}}function Xt(i){const n=i.hooks.afterTick;let e=!1;i.hooks.afterTick=t=>{n&&n(t),!e&&(e=!0,t.root.$raw.$frame===1&&t.root.$self.gotoAndStop(2))}}function Gt(i){const n=i.hooks.afterTick;i.hooks.afterTick=e=>{n&&n(e);const t=e.avm.global,s=t.tsk;if(!s||!s.$raw||s.$raw.$frame!==2)return;const o=e.root.ii,r=o&&o.$raw&&o.$raw.$frame>1;(t.newTask!==!0||r)&&(t.newTask=!1,s.gotoAndStop(1))}}function Kt(i,n){It(i),n&&n.assets&&ht(n),n&&n.hooks&&dt(n),n&&n.avm&&Nt(n),n&&Et(n),n&&n.movie&&Mt(n.movie),n&&n.hitByBounds&&n.hitByBounds.add(Ft),n&&n.hooks&&(Ht(n),Xt(n),wt(n),Gt(n))}function ie(i,n){for(let e=(i.$children||[]).length-1;e>=0;e--){const t=i.$children[e];if(t.$visible!==!1){if(n(t))return t;if(t.$children){const s=ie(t,n);if(s)return s}}}return null}function Yt(i){const n=[],e=i.ii;e&&e._visible&&e._currentframe===30&&n.push({clip:e,close:()=>e.play()});const t=i.stick;t&&t._visible&&t._currentframe===12&&n.push({clip:t,close:()=>t.play()});const s=i.schema_perehod;if(s&&s._visible&&s._currentframe===14&&s.schema10&&s.schema10._visible){const o=ie(s.schema10.$raw,r=>r.$id===700&&r.$clipActions&&r.$clipActions.release);o&&n.push({clip:s,close:r=>r.dispatchClipEvent(o,"release",!0)})}return n}function zt(i){window.addEventListener("keydown",n=>{if(n.key!=="Escape"||!i.root)return;const e=Yt(i.root.$self);e.length&&(e.sort((t,s)=>s.clip.getDepth()-t.clip.getDepth()),e[0].close(i),i.drainActions(),n.preventDefault())})}function Wt(i){const n=i.avm,e=n.scopeFor({});let t;try{t=new Function("__s",`with(__s){
`+Ke+`
}`)(e)}catch(s){console.error("failed to init game classes",s);return}Object.assign(n.builtins,t),Kt(t,i),zt(i),Ze(i,t),globalThis.__game={player:i,classes:t,avm:n}}function Vt(i,n){const e=globalThis.__game;!e||!n||(nt(i,e.classes,n),typeof n.then=="function"&&n.then(i))}const xn=[{v:1,time:1796767079543,frame:30,driver:{etap:"zero",nowLevel:1},consoleLevel:2,global:{schem_num:1,ist:!0,xvol_g:73,left_g:.5,right_g:72.5,consEnabled:!0},root:{_focusrect:!1,tabEnabled:!1,tabChildren:!1,lds:0,mk:"100%",alpha:219,p:8,sound_n:1,dg:0,mas:"4|2|7|1|6|5|0|3|",mo_g:8,nom:9,m_gas:"1,2,4,5,6,3,8,7,",l:0,m:3,c:28,i:9,s:9,no:0}},{v:1,time:1796767090807,frame:31,driver:{etap:"one2",nowLevel:2},consoleLevel:2,global:{schem_num:1,ist:!0,xvol_g:73,left_g:.5,right_g:72.5,consEnabled:!0,newTask:!0},root:{_focusrect:!1,tabEnabled:!1,tabChildren:!1,lds:0,mk:"100%",alpha:219,p:8,sound_n:1,dg:0,mas:"4|2|7|1|6|5|0|3|",mo_g:8,nom:13,m_gas:"1,2,4,5,6,3,8,7,",l:0,m:3,c:28,i:9,s:9,no:0}},{v:1,time:1796767117738,frame:32,driver:{etap:"one3",nowLevel:2},consoleLevel:2,global:{schem_num:1,ist:!0,xvol_g:73,left_g:.5,right_g:72.5,consEnabled:!0,newTask:!0},root:{_focusrect:!1,tabEnabled:!1,tabChildren:!1,lds:0,mk:"100%",alpha:219,p:8,sound_n:1,dg:0,mas:"4|2|7|1|6|5|0|3|",mo_g:8,nom:13,m_gas:"1,2,4,5,6,3,8,7,",l:0,m:3,c:28,i:9,s:9,no:0}},{v:1,time:1796767154638,frame:33,driver:{etap:"two2",nowLevel:3},consoleLevel:3,global:{schem_num:3,ist:!0,xvol_g:73,left_g:.5,right_g:72.5,consEnabled:!0,newTask:!0,bosssay1:!0,clear:!0},root:{_focusrect:!1,tabEnabled:!1,tabChildren:!1,lds:0,mk:"100%",alpha:219,p:8,sound_n:1,dg:0,mas:"4|2|7|1|6|5|0|3|",mo_g:8,nom:13,m_gas:"1,2,4,5,6,3,8,7,",l:0,m:3,c:28,i:9,s:9,no:0}},{v:1,time:1796767199969,frame:45,driver:{etap:"three2",nowLevel:4},consoleLevel:4,global:{schem_num:3,ist:!0,xvol_g:73,left_g:.5,right_g:72.5,consEnabled:!0,newTask:!0,bosssay1:!0,clear:!0,avir:!1},root:{_focusrect:!1,tabEnabled:!1,tabChildren:!1,lds:0,mk:"100%",alpha:219,p:8,sound_n:1,dg:0,mas:"4|2|7|1|6|5|0|3|",mo_g:8,nom:27,m_gas:"1,2,4,5,6,3,8,7,",l:0,m:3,c:28,i:9,s:9,no:0}},{v:1,time:1796767207477,frame:46,driver:{etap:"three2",nowLevel:4},consoleLevel:4,global:{schem_num:3,ist:!0,xvol_g:73,left_g:.5,right_g:72.5,consEnabled:!1,newTask:!0,bosssay1:!0,clear:!0,avir:!1},root:{_focusrect:!1,tabEnabled:!1,tabChildren:!1,lds:0,mk:"100%",alpha:219,p:8,sound_n:1,dg:0,mas:"4|2|7|1|6|5|0|3|",mo_g:8,nom:27,m_gas:"1,2,4,5,6,3,8,7,",l:0,m:3,c:28,i:9,s:9,no:0}},{v:1,time:1796767263500,frame:35,driver:{etap:"three2",nowLevel:4},consoleLevel:4,global:{schem_num:3,ist:!0,xvol_g:73,left_g:.5,right_g:72.5,consEnabled:!0,newTask:!0,bosssay1:!0,clear:!0,avir:!1},root:{_focusrect:!1,tabEnabled:!1,tabChildren:!1,lds:0,mk:"100%",alpha:219,p:8,sound_n:1,dg:0,mas:"4|2|7|1|6|5|0|3|",mo_g:8,nom:27,m_gas:"1,2,4,5,6,3,8,7,",l:0,m:3,c:28,i:9,s:9,no:0,shet:10}},{v:1,time:1796767290466,frame:36,driver:{etap:"four2",nowLevel:5},consoleLevel:5,global:{schem_num:3,ist:!0,xvol_g:73,left_g:.5,right_g:72.5,consEnabled:!0,newTask:!0,bosssay1:!0,clear:!0,avir:!1},root:{_focusrect:!1,tabEnabled:!1,tabChildren:!1,lds:0,mk:"100%",alpha:219,p:8,sound_n:1,dg:0,mas:"4|2|7|1|6|5|0|3|",mo_g:8,nom:13,m_gas:"1,2,4,5,6,3,8,7,",l:0,m:3,c:28,i:9,s:9,no:0,shet:10}},{v:1,time:1796767315832,frame:37,driver:{etap:"four3",nowLevel:5},consoleLevel:5,global:{schem_num:3,ist:!0,xvol_g:73,left_g:.5,right_g:72.5,consEnabled:!0,newTask:!0,bosssay1:!0,clear:!0,avir:!1},root:{_focusrect:!1,tabEnabled:!1,tabChildren:!1,lds:0,mk:"100%",alpha:219,p:8,sound_n:1,dg:0,mas:"4|2|7|1|6|5|0|3|",mo_g:8,nom:13,m_gas:"1,2,4,5,6,3,8,7,",l:0,m:3,c:28,i:9,s:9,no:0,shet:10}},{v:1,time:1796767349780,frame:38,driver:{etap:"five2",nowLevel:6},consoleLevel:6,global:{schem_num:3,ist:!0,xvol_g:73,left_g:.5,right_g:72.5,consEnabled:!0,newTask:!0,bosssay1:!0,clear:!0,avir:!1},root:{_focusrect:!1,tabEnabled:!1,tabChildren:!1,lds:0,mk:"100%",alpha:219,p:8,sound_n:1,dg:0,mas:"4|2|7|1|6|5|0|3|",mo_g:8,nom:13,m_gas:"1,2,4,5,6,3,8,7,",l:0,m:3,c:28,i:9,s:9,no:0,shet:10}},{v:1,time:1796767372496,frame:39,driver:{etap:"five3",nowLevel:6},consoleLevel:6,global:{schem_num:3,ist:!0,xvol_g:73,left_g:.5,right_g:72.5,consEnabled:!0,newTask:!0,bosssay1:!0,clear:!0,avir:!1},root:{_focusrect:!1,tabEnabled:!1,tabChildren:!1,lds:0,mk:"100%",alpha:219,p:8,sound_n:1,dg:0,mas:"4|2|7|1|6|5|0|3|",mo_g:8,nom:13,m_gas:"1,2,4,5,6,3,8,7,",l:0,m:3,c:28,i:9,s:9,no:0,shet:10}},{v:1,time:1796767421327,frame:40,driver:{etap:"six2",nowLevel:7},consoleLevel:7,global:{schem_num:3,ist:!0,xvol_g:73,left_g:.5,right_g:72.5,consEnabled:!0,newTask:!0,bosssay1:!0,clear:!0,avir:!1},root:{_focusrect:!1,tabEnabled:!1,tabChildren:!1,lds:0,mk:"100%",alpha:219,p:8,sound_n:1,dg:0,mas:"4|2|7|1|6|5|0|3|",mo_g:8,nom:13,m_gas:"1,2,4,5,6,3,8,7,",l:0,m:3,c:28,i:9,s:9,no:0,shet:10}},{v:1,time:1796767430944,frame:41,driver:{etap:"six3",nowLevel:7},consoleLevel:7,global:{schem_num:3,ist:!0,xvol_g:73,left_g:.5,right_g:72.5,consEnabled:!0,newTask:!0,bosssay1:!0,clear:!0,avir:!1},root:{_focusrect:!1,tabEnabled:!1,tabChildren:!1,lds:0,mk:"100%",alpha:219,p:8,sound_n:1,dg:0,mas:"4|2|7|1|6|5|0|3|",mo_g:8,nom:13,m_gas:"1,2,4,5,6,3,8,7,",l:0,m:3,c:28,i:9,s:9,no:0,shet:10}},{v:1,time:1796767490875,frame:42,driver:{etap:"six4",nowLevel:7},consoleLevel:7,global:{schem_num:3,ist:!0,xvol_g:73,left_g:.5,right_g:72.5,consEnabled:!0,newTask:!0,bosssay1:!0,clear:!0,avir:!1,sixcontrol:!0},root:{_focusrect:!1,tabEnabled:!1,tabChildren:!1,lds:0,mk:"100%",alpha:219,p:8,sound_n:1,dg:0,mas:"4|2|7|1|6|5|0|3|",mo_g:8,nom:27,m_gas:"1,2,4,5,6,3,8,7,",l:0,m:3,c:28,i:9,s:9,no:0,shet:10}},{v:1,time:1796767521574,frame:43,driver:{etap:"six5",nowLevel:7},consoleLevel:7,global:{schem_num:3,ist:!0,xvol_g:73,left_g:.5,right_g:72.5,consEnabled:!0,newTask:!0,bosssay1:!0,clear:!0,avir:!1,sixcontrol:!0},root:{_focusrect:!1,tabEnabled:!1,tabChildren:!1,lds:0,mk:"100%",alpha:219,p:8,sound_n:1,dg:0,mas:"4|2|7|1|6|5|0|3|",mo_g:8,nom:27,m_gas:"1,2,4,5,6,3,8,7,",l:0,m:3,c:28,i:9,s:9,no:0,shet:10}},{v:1,time:1796767545123,frame:50,driver:{etap:"seven1",nowLevel:7},consoleLevel:7,global:{schem_num:3,ist:!0,xvol_g:73,left_g:.5,right_g:72.5,consEnabled:!1,newTask:!0,bosssay1:!0,clear:!0,avir:!1,sixcontrol:!0},root:{_focusrect:!1,tabEnabled:!1,tabChildren:!1,lds:0,mk:"100%",alpha:219,p:8,sound_n:1,dg:0,mas:"4|2|7|1|6|5|0|3|",mo_g:8,nom:27,m_gas:"1,2,4,5,6,3,8,7,",l:0,m:3,c:28,i:9,s:9,no:0,shet:10}}];function Qt(i=location.search){return new URLSearchParams(i).has("debug")}function Jt(i){const n=new URLSearchParams(i);if(!n.has("debug"))return null;const e=n.get("task"),t=n.get("day"),s=n.get("frame"),o=c=>xn.find(p=>p.frame===c),r=c=>c.root.$raw.$children.find(p=>p.$id===2513);if(n.has("ending")){const c=o(50);return console.info("debug start: ending, from",c.frame),{...c,then:p=>{const d=r(p);if(d){const u=g=>{g.$self&&typeof g.$self.stop=="function"&&g.$self.stop(),p.sound.stopStream(g);for(const w of g.$children||[])u(w)};u(d),d.$visible=!1}p.root.gotoAndStop(58)}}}if(n.has("lights")){const c=o(50);return console.info("debug start: lights, from",c.frame),{...c,then:p=>{let d=0;const u=()=>{const g=p.avm.global,w=g.schFinn&&g.schFinn.schema10;if(!w||!w.turkmeny){++d<50&&setTimeout(u,100);return}g.zzz8=!0,w.turkmeny.gotoAndPlay("off"),w.gotoAndStop(11)};setTimeout(u,300)}}}const l=n.get("blackout");if(l==="1"||l==="2"){const c=o(l==="1"?46:50);return console.info("debug start: blackout",l,"from",c.frame),{...c,then:p=>{if(l==="1"){const u=g=>{for(const w of g.$children||[]){if(typeof w.NextPhrase=="function")return w;const f=u(w);if(f)return f}return null};setTimeout(()=>{for(let g=0;g<30;g++){const w=u(p.root.$raw);if(!w)break;w.NextPhrase(),p.drainActions()}},800);return}const d=r(p)&&r(p).$self;d&&(d._visible=!0,d.gotoAndStop(14),p.drainActions(),d.schema10.gotoAndStop(14))}}}if(e===null&&t===null&&s===null)return null;const a=xn.map(c=>({c,d:Tn(c)}));if(e==="list"||t==="list"||s==="list")return console.table(a.map(({c,d:p})=>({frame:c.frame,etap:c.driver.etap,info:p}))),null;let _;return s!==null?_=a.find(({c})=>c.frame===+s):e!==null?_=a.find(({d:c})=>c.endsWith("задание "+ +e)):_=a.find(({d:c})=>c.startsWith("день "+ +t+",")),_?(console.info("debug start:",_.c.frame,_.d),_.c):(console.warn("debug start: no checkpoint for",i,"— use ?task=list"),null)}const L=document.getElementById("stage"),Cn=document.getElementById("loader"),U=document.getElementById("menu"),en=document.getElementById("credit"),O=document.getElementById("stage-link");function re(){const i=Math.min(window.devicePixelRatio||1,2),n=window.innerWidth,e=window.innerHeight,t=Math.min(n/800,e/600);L.style.width=Math.floor(800*t)+"px",L.style.height=Math.floor(600*t)+"px",L.width=Math.round(800*t*i),L.height=Math.round(600*t*i);const s=Math.floor(800*t),o=Math.floor(600*t),r=13*t,l=Math.max(7,Math.min(11,r*.75));en.style.fontSize=l+"px",en.style.right=Math.round((n-s)/2+14*t)+"px",en.style.bottom=Math.round((e-o)/2+(r-l)/2)+"px",O.style.fontSize=l+"px",O.style.left=Math.round((n-s)/2+14*t)+"px",O.style.bottom=en.style.bottom}re();const C=new An(L,{base:"./",scripts:Ge,hooks:{onStart:i=>Wt(i)}});for(const i of["pointerdown","keydown"])window.addEventListener(i,()=>{C.sound&&C.sound.unlock()},{capture:!0});const Zt=new Map(xn.map(i=>[i.frame,i]));let Xn=-1;const ns=Qt();function es(){if(!ns)return;const i=C.root&&C.root.$raw.$frame,n=Zt.get(i);if(!n||i===Xn)return;Xn=i;const e=new URL(location.href);e.search="?debug&frame="+i,O.href=e.pathname+e.search,O.textContent="↻ "+Tn(n),O.title="Открыть эту стадию заново: "+e.href,O.style.display="block"}const qn=document.getElementById("ambient"),ts=qn.getContext("2d");setInterval(()=>{!C.running||document.hidden||(es(),ts.drawImage(L,0,0,qn.width,qn.height))},250);window.addEventListener("resize",()=>{re(),C.running&&C.renderer.render()});function ss(i){return new Promise(n=>{U.querySelector(".info").textContent=Tn(i),U.style.display="flex",U.querySelector(".continue").onclick=()=>{U.style.display="none",n(i)},U.querySelector(".new").onclick=()=>{U.style.display="none",ne(),n(null)}})}const x=new He(Cn);Xe(x);let le=0;v.onFile=(i,n,e)=>{le++;const t=i.replace(C.base,"").replace(/^\.?\//,"");x.kernel(`fetch: ${t} ${K(n)}${e?" (cache)":""}`)};let I="",ae=performance.now();const tn=()=>((performance.now()-ae)/1e3).toFixed(2)+"s";function os(i,n){if(!n)return;const{net:e,done:t,total:s}=n;n.stage!==I&&(I==="download"?(x.progress("",null),x.ok(`Reached target Game Assets (${le} files, ${K(e.total)}${e.cached?", "+K(e.cached)+" from cache":""}, ${tn()}).`)):I==="shapes"?x.done("shapes",`Started Vector Graphics Renderer (${tn()}).`):I==="video"&&x.done("video",`Started Video Frame Decoder (${tn()}).`),I&&console.info("[boot]",I,tn()),I=n.stage,ae=performance.now(),I==="download"&&x.ok("Started Asset Download Service (wget).")),I==="download"?x.progress("sysadmin-assets",e.loaded,e.total):I==="shapes"?x.job("shapes",`A start job is running for Vector Graphics (${t} of ${s} shapes)`):I==="video"&&x.job("video",`A start job is running for Video Frames (${t} of ${s})`)}async function is(){x.ok("Reached target Multi-User System."),x.text(" "),x.text('ОАО "Мосглавсветстройрыбэнерго" GNU/Linux tty1',"white"),x.text(" "),await x.drained();const i=Cn.querySelector(".log").lastElementChild,n=document.createElement("div");if(n.innerHTML='mosglav-srv01 login: <span class="typed"></span><span class="cursor"></span>',i.after(n),!navigator.webdriver&&!(C.sound&&C.sound.unlocked)){const t=document.createElement("div");t.className="hint",t.textContent="(нажмите любую клавишу или кликните, чтобы войти)",n.after(t),await new Promise(s=>{const o=r=>{r.type==="keydown"&&(r.metaKey||r.ctrlKey||r.altKey)||(window.removeEventListener("keydown",o,!0),window.removeEventListener("pointerdown",o,!0),s())};window.addEventListener("keydown",o,!0),window.addEventListener("pointerdown",o,!0)}),t.remove()}const e=n.querySelector(".typed");for(const t of"admin")e.textContent+=t,await new Promise(s=>setTimeout(s,60));await new Promise(t=>setTimeout(t,250)),x.stop()}const rs=new URLSearchParams(location.search);(rs.has("nocache")?Te():Promise.resolve()).then(()=>We()).then(()=>C.load(os)).then(async()=>{await is(),Cn.style.display="none";const i=Jt(location.search);i&&Ve();const n=i?null:Qe(),e=i||(n?await ss(n):null);C.start(),document.body.classList.add("playing"),e&&Vt(C,e),L.focus()}).catch(i=>{console.error(i),x.progress("",null);for(const n of["shapes","video"])x.jobs.has(n)&&x.done(n,"Failed to start "+(n==="shapes"?"Vector Graphics Renderer.":"Video Frame Decoder."),!0);(I==="download"||!I)&&x.fail("Failed to start Asset Download Service."),x.$push([["panic","Kernel panic - not syncing: "+i.message]])});globalThis.__player=C;
