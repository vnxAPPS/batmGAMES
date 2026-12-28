/// Страница-пульт, которую телевизор отдаёт телефонам. Без внешних файлов:
/// в домашней сети может не быть интернета. Имена игроков выводятся только
/// через textContent.
const controllerPage = r'''<!doctype html>
<html><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1,maximum-scale=1">
<meta name="theme-color" content="#111A3D">
<title>vnxAIRconnect</title>
<style>
:root{--bg1:#111A3D;--bg2:#050A1C;--text:#EAF1FF;--dim:#8D9BC0;--glass:#ffffff14;--stroke:#ffffff26;--accent:#A98BFF;--mint:#3BE08C;--err:#FF6B81;--amber:#FFC857}
*{box-sizing:border-box;-webkit-tap-highlight-color:transparent}
html,body{margin:0;min-height:100%;background:linear-gradient(180deg,var(--bg1),var(--bg2));color:var(--text);font:600 17px/1.35 system-ui,-apple-system,Segoe UI,Roboto,sans-serif}
main{max-width:520px;margin:0 auto;padding:16px 16px 28px;min-height:100vh;display:flex;flex-direction:column;gap:14px}
header{display:flex;justify-content:space-between;align-items:center}
.brand{font-weight:500;color:var(--dim);font-size:18px}.brand b{font-weight:800;color:var(--accent)}
.me{color:var(--dim);font-size:15px;text-align:right}
.card{background:var(--glass);border:1px solid var(--stroke);border-radius:22px;padding:16px 18px}
h1{font-size:24px;margin:4px 0 6px}
p{margin:6px 0;color:var(--dim)}
input{width:100%;font:inherit;font-size:20px;padding:16px 18px;border-radius:18px;border:1px solid var(--stroke);background:#ffffff10;color:var(--text);outline:none}
input:focus{border-color:var(--accent)}
button{font:inherit;border:0;cursor:pointer}
.go{width:100%;margin-top:12px;padding:18px;border-radius:30px;font-size:20px;font-weight:800;color:var(--bg2);background:linear-gradient(90deg,#C3A6FF,#7F9BFF)}
.go:disabled{opacity:.5}
.opts{display:grid;gap:12px}
.opt{display:flex;align-items:center;gap:14px;width:100%;min-height:76px;padding:12px 16px;border-radius:20px;background:var(--glass);border:2px solid var(--stroke);color:var(--text);font-size:19px;text-align:left}
.opt .l{flex:none;width:40px;height:40px;border-radius:12px;display:grid;place-items:center;font-weight:800;color:var(--bg2)}
.opt:nth-child(1) .l{background:#A98BFF}.opt:nth-child(2) .l{background:#6E8BFF}.opt:nth-child(3) .l{background:#FFC857}.opt:nth-child(4) .l{background:#FF7EB6}
.opt.picked{border-color:var(--accent);background:#A98BFF33}
.opt.right{border-color:var(--mint);background:#3BE08C2E}
.opt.wrong{border-color:var(--err);background:#FF6B812A}
.opt:disabled{cursor:default}
.big{font-size:28px;font-weight:800;margin:2px 0}
.ok{color:var(--mint)}.bad{color:var(--err)}.gold{color:var(--amber)}
ul{margin:8px 0 0;padding:0;list-style:none;display:flex;flex-wrap:wrap;gap:8px}
li{background:#ffffff12;border:1px solid var(--stroke);border-radius:14px;padding:6px 12px;font-size:15px}
.status{color:var(--dim);font-size:14px;text-align:center;margin-top:auto}
.langs{display:flex;justify-content:center;gap:18px;font-size:14px}.langs a{color:var(--dim);text-decoration:none;padding:6px}.langs a.on{color:var(--text);font-weight:800}
.hint{color:var(--dim);font-size:15px;text-align:center;margin:0}
#numIn{font-size:34px;font-weight:800;text-align:center;letter-spacing:2px}
.star{color:var(--amber)}
.qbar{background:var(--glass);border:1px solid var(--stroke);border-radius:16px;padding:0}
.qbar button{display:flex;align-items:center;gap:10px;width:100%;padding:11px 14px;background:none;color:var(--text);font-size:15px;text-align:left}
.qbar .qt{flex:1;min-width:0;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;color:var(--dim)}
.qbar .qa{flex:none;color:var(--accent);font-size:13px;transition:transform .2s}
.qbar.open .qa{transform:rotate(180deg)}
.qbar .qf{display:none;padding:0 16px 14px;font-size:17px;line-height:1.4;white-space:pre-line}
.qbar.open .qf{display:block}.qbar.open .qt{visibility:hidden}
.tip{background:#FFC8571F;border:1px solid #FFC85766;border-radius:16px;padding:10px 14px;font-size:15px;color:var(--text)}
.final{display:flex;flex-direction:column;gap:12px}
.hero{display:flex;align-items:center;gap:16px}
.hero.win{border-color:#FFD25E99;background:linear-gradient(135deg,#FFD25E2E,#A98BFF1F);box-shadow:0 0 34px #FFD25E33}
.medal{flex:none;width:64px;height:64px;border-radius:50%;display:grid;place-items:center;font-size:26px;font-weight:900;color:var(--bg2);background:#ffffff1f;border:1px solid var(--stroke)}
.m1{background:#FFD25E;border-color:#FFD25E}.m2{background:#DDE4EF;border-color:#DDE4EF}.m3{background:#E79C63;border-color:#E79C63}
.medal:not(.m1):not(.m2):not(.m3){color:var(--text)}
.cap{color:var(--dim);font-size:13px;font-weight:700;letter-spacing:1.5px;text-transform:uppercase}
.hero .big{font-size:30px;line-height:1.15}
.hero p{margin:4px 0 0}
.board{padding:12px 12px 8px}.board .cap{padding:2px 6px 8px}
ol.rows{list-style:none;margin:0;padding:0;display:flex;flex-direction:column;gap:6px}
ol.rows li{display:flex;align-items:center;gap:12px;padding:9px 10px;border-radius:16px;background:#ffffff0a;border:1px solid transparent;font-size:17px}
ol.rows li.mine{border-color:var(--accent);background:#A98BFF26}
ol.rows .pl{flex:none;width:30px;height:30px;border-radius:50%;display:grid;place-items:center;font-size:14px;font-weight:900;color:var(--bg2);background:#ffffff1f}
ol.rows .pl:not(.m1):not(.m2):not(.m3){color:var(--dim)}
ol.rows .nm{flex:1;min-width:0;text-align:left;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
ol.rows .you{color:var(--accent);font-size:13px;margin-left:8px}
ol.rows .sc{flex:none;font-weight:800;font-variant-numeric:tabular-nums}
ol.rows li.p1 .sc{color:var(--amber)}
[hidden]{display:none!important}
</style></head>
<body><main>
<header><div class="brand">vnx<b>AIR</b>connect</div><div class="me" id="me"></div></header>
<section id="qbar" class="qbar" hidden><button id="qbtn" aria-expanded="false"><span class="qt" id="qshort"></span><span class="qa" aria-hidden="true">&#9660;</span></button><div class="qf" id="qfull"></div></section>
<section id="join" class="card" hidden>
  <h1 id="joinTitle"></h1><p id="joinText"></p>
  <input id="name" maxlength="16" autocomplete="nickname" enterkeyhint="go">
  <button class="go" id="joinBtn"></button>
</section>
<section id="final" class="final" hidden>
  <div class="hero card" id="fHero"><div class="medal" id="fMedal"></div><div><div class="cap" id="fCap"></div><div class="big" id="fTitle"></div><p id="fText"></p></div></div>
  <div class="board card"><div class="cap" id="fBoard"></div><ol class="rows" id="fRows"></ol></div>
</section>
<section id="info" class="card" hidden><div class="big" id="infoTitle"></div><p id="infoText"></p><ul id="players"></ul></section>
<p class="tip" id="tip" hidden></p>
<section id="opts" class="opts" hidden></section>
<section id="num" class="card" hidden>
  <input id="numIn" inputmode="numeric" pattern="-?[0-9]*" maxlength="8" autocomplete="off" enterkeyhint="send">
  <button class="go" id="numBtn"></button>
</section>
<p class="hint" id="hint" hidden></p>
<button class="go" id="act" hidden></button>
<div class="status" id="status"></div>
<nav class="langs" id="langs"></nav>
</main>
<script>
(function(){
var lang=(navigator.language||'').toLowerCase().slice(0,2);
var TEXTS={
ru:{
 numTask:'Какое число вместо «?»',numPh:'Число',send:'Ответить',rightIs:'Ответ: ',yours:'Твой ответ: ',
 question:'Вопрос',tip:'Подсказка: ',replaced:'Игра открыта в другом окне',replacedText:'Ты играешь в другом окне или в другом браузере этого телефона. Продолжить здесь?',here:'Играть здесь',
 joinTitle:'Игра на телевизоре',joinText:'Введи имя — оно появится на экране. Можно и без имени.',name:'Твоё имя',play:'Играть',
 wait:'Ты в игре!',waitText:'Ждём начала на телевизоре. Уже в игре:',
 look:'Смотри на экран и жми ответ!',got:'Ответ принят',gotText:'Смотри на экран — кто окажется быстрее?',
 right:'Верно!',wrong:'Неверно',first:'Ты первый!',plus:function(n){return n===1?'очко':(n<5?'очка':'очков')},points:'Очки',place:function(n){return n+' место'},
 noAnswer:'Без ответа',firstWas:'Первым верно ответил(а): ',over:'Игра окончена',winner:'Победитель: ',
 full:'Комната полна',started:'Игра уже идёт',refusedText:'Подожди следующую игру на телевизоре.',startedText:'Уже играл? Введи то же имя, что было, — вернёшься со своими очками. Новые игроки — в следующей игре.',
 connecting:'Подключаемся к телевизору…',lost:'Связь с телевизором потеряна, переподключаемся…',
 host:'Ты ведущий ★',hostText:'Начни игру, когда все подключатся. Уже в игре:',start:'Начать игру',
 hostIs:function(n){return 'Игру начнёт ведущий ★ '+n},next:'Дальше',again:'Сыграть ещё',
 nextIn:function(n){return 'Дальше — через '+n+' с'},againHost:function(n){return 'Новую игру начнёт ведущий ★ '+n},
 won:'Победа!',placeBig:function(n){return n+' место'},board:'Итоговая таблица',you:'ты',winners:'Победители: ',
 joining:'Подключаемся…'
},
tr:{
 numTask:'“?” yerine hangi sayı?',numPh:'Sayı',send:'Cevapla',rightIs:'Cevap: ',yours:'Senin cevabın: ',
 question:'Soru',tip:'İpucu: ',replaced:'Oyun başka bir pencerede açık',replacedText:'Bu telefonda başka bir pencerede ya da tarayıcıda oynuyorsun. Burada devam edilsin mi?',here:'Burada oyna',
 joinTitle:'Televizyonda oyun',joinText:'Adını yaz — ekranda görünecek. İstersen boş bırakabilirsin.',name:'Adın',play:'Oyna',
 wait:'Oyundasın!',waitText:'Televizyonda başlamasını bekliyoruz. Oyuncular:',
 look:'Ekrana bak ve cevabı seç!',got:'Cevabın alındı',gotText:'Ekrana bak — kim daha hızlıydı?',
 right:'Doğru!',wrong:'Yanlış',first:'İlk sen bildin!',plus:function(n){return 'puan'},points:'Puan',place:function(n){return n+'. sıra'},
 noAnswer:'Cevap yok',firstWas:'İlk doğru cevap: ',over:'Oyun bitti',winner:'Kazanan: ',
 full:'Oda dolu',started:'Oyun zaten başladı',refusedText:'Televizyondaki bir sonraki oyunu bekle.',startedText:'Zaten oynuyor muydun? Önceki adını yaz, puanlarınla geri dön. Yeni oyuncular bir sonraki oyuna katılır.',
 connecting:'Televizyona bağlanılıyor…',lost:'Televizyonla bağlantı koptu, yeniden bağlanılıyor…',
 host:'Oyunu sen yönetiyorsun ★',hostText:'Herkes bağlanınca oyunu başlat. Oyuncular:',start:'Oyunu başlat',
 hostIs:function(n){return 'Oyunu yönetici ★ '+n+' başlatacak'},next:'Devam',again:'Bir daha oyna',
 nextIn:function(n){return n+' sn sonra devam'},againHost:function(n){return 'Yeni oyunu yönetici ★ '+n+' başlatacak'},
 won:'Kazandın!',placeBig:function(n){return n+'. sıra'},board:'Sonuç tablosu',you:'sen',winners:'Kazananlar: ',
 joining:'Bağlanılıyor…'
},
en:{
 numTask:'Which number replaces “?”',numPh:'Number',send:'Answer',rightIs:'Answer: ',yours:'Your answer: ',
 question:'Question',tip:'Hint: ',replaced:'The game is open in another window',replacedText:'You are playing in another window or browser on this phone. Continue here?',here:'Play here',
 joinTitle:'Game on the TV',joinText:'Enter your name — it will show on the screen. You can skip it.',name:'Your name',play:'Play',
 wait:'You are in!',waitText:'Waiting for the TV to start. Players:',
 look:'Look at the screen and tap the answer!',got:'Answer sent',gotText:'Watch the screen — who was faster?',
 right:'Correct!',wrong:'Incorrect',first:'You were first!',plus:function(n){return n===1?'pt':'pts'},points:'Points',place:function(n){return 'place '+n},
 noAnswer:'No answer',firstWas:'First correct: ',over:'Game over',winner:'Winner: ',
 full:'The room is full',started:'A game is already on',refusedText:'Wait for the next game on the TV.',startedText:'Already playing? Enter the same name as before to come back with your points. New players join the next game.',
 connecting:'Connecting to the TV…',lost:'Lost the TV, reconnecting…',
 host:'You are the host ★',hostText:'Start the game when everyone has joined. Players:',start:'Start the game',
 hostIs:function(n){return 'The host ★ '+n+' will start the game'},next:'Next',again:'Play again',
 nextIn:function(n){return 'Next in '+n+' s'},againHost:function(n){return 'The host ★ '+n+' can start a new game'},
 won:'You won!',placeBig:function(n){var t=n%100>10&&n%100<14?'th':({1:'st',2:'nd',3:'rd'})[n%10]||'th';return n+t+' place'},board:'Final standings',you:'you',winners:'Winners: ',
 joining:'Connecting…'
}};
// Язык — как у телефона; внизу можно выбрать другой (запоминается).
var saved=store('vnxc-lang');if(saved&&TEXTS[saved])lang=saved;
var T=TEXTS[lang]||TEXTS.en;
// Вопрос, варианты и подсказка — тоже на языке телефона: экран присылает
// их на всех языках игры (i18n, hints). Нет перевода — язык экрана.
var CL=TEXTS[lang]?lang:'en';
function loc(s){var L=s&&s.i18n&&s.i18n[CL];
 return{text:L&&L.text!=null?L.text:s.text,options:L&&L.options&&s.options&&L.options.length===s.options.length?L.options:s.options,
  hint:s.hints&&s.hints[CL]||s.hint}}
['ru','en','tr'].forEach(function(c){var a=document.createElement('a');a.href='#';a.textContent=c.toUpperCase();
 if(c===(TEXTS[lang]?lang:'en'))a.className='on';
 a.onclick=function(e){e.preventDefault();store('vnxc-lang',c);location.reload()};document.getElementById('langs').appendChild(a)});
document.documentElement.lang=TEXTS[lang]?lang:'en';
function $(id){return document.getElementById(id)}
function txt(id,s){$(id).textContent=s}
function store(k,v){try{if(v===undefined)return localStorage.getItem(k);localStorage.setItem(k,v)}catch(e){return null}}
function session(k,v){try{if(v===undefined)return sessionStorage.getItem(k);sessionStorage.setItem(k,v)}catch(e){return null}}
txt('numBtn',T.send);$('numIn').placeholder=T.numPh;
txt('joinTitle',T.joinTitle);txt('joinText',T.joinText);$('name').placeholder=T.name;txt('joinBtn',T.play);
$('name').value=store('vnxc-name')||'';
$('name').oninput=function(){store('vnxc-name',this.value.trim())};
var ws=null,token=store('vnxc-token'),joined=false,state=null,lastPhase='',deadline=0,tick=null,replaced=false;
// Вопрос на телефоне — свёрнутой строкой: развернул один раз — так и
// остаётся (запоминается).
var qOpen=store('vnxc-q-open')==='1';
$('qbtn').onclick=function(){qOpen=!qOpen;store('vnxc-q-open',qOpen?'1':'0');strip()};
function strip(){var s=state,t=s&&(s.phase==='question'||s.phase==='reveal')?loc(s).text:'';
 show('qbar',!!t);if(!t)return;
 $('qbar').className='qbar'+(qOpen?' open':'');$('qbtn').setAttribute('aria-expanded',qOpen?'true':'false');
 txt('qshort',T.question+': '+t.replace(/\s+/g,' '));txt('qfull',t)}
function next(){send({t:'next'});if(navigator.vibrate)navigator.vibrate(25);$('act').disabled=true}
$('act').onclick=next;
// Вернулись к вкладке, а связь пропала, пока она спала, — подключаемся сразу.
var resumed=false;
document.addEventListener('visibilitychange',function(){if(document.hidden){resumed=true;return}if(!ws&&!replaced)connect()});
function hint(s){var h=$('hint');h.hidden=!s;h.textContent=s||''}
function action(label){var a=$('act');a.hidden=false;a.disabled=false;a.textContent=label}
function countdown(){if(!state||state.phase!=='reveal'||!deadline){clearInterval(tick);tick=null;return}
 var n=Math.max(0,Math.ceil((deadline-Date.now())/1000));hint(T.nextIn(n))}
function show(id,on){$(id).hidden=!on}
function send(m){if(ws&&ws.readyState===1)ws.send(JSON.stringify(m))}
// «Играть» нажали, а связи с экраном ещё нет (iPhone подключается
// дольше): нажатие не теряется — вход уйдёт, как только связь появится.
var wantJoin=session('vnxc-want')==='1';
function join(){var n=$('name').value.trim();store('vnxc-name',n);
 if(ws&&ws.readyState===1){send({t:'join',name:n,token:token||undefined});return}
 wantJoin=true;session('vnxc-want','1');joinButton()}
function joinButton(){var b=$('joinBtn');b.disabled=wantJoin;b.textContent=wantJoin?T.joining:T.play}
function joined_(){wantJoin=false;session('vnxc-want','')}
$('joinBtn').onclick=join;$('name').onkeydown=function(e){if(e.key==='Enter')join()};
var retry=null,hung=0;
// iOS 26: WebSocket к адресу в домашней сети иногда так и висит в
// «подключаемся» — без ошибки и без конца, чаще после возврата к вкладке.
// Ждём всё дольше (5, 10, 15 с) и пробуем заново; не вышло дважды после
// возврата или трижды подряд — перезагружаем страницу, не чаще раза в
// полминуты: секрет игрока в памяти телефона, игра продолжится.
function connect(){
 // Одно соединение за раз: и таймер переподключения, и возврат к вкладке
 // могут позвать connect одновременно.
 if(ws)return;clearTimeout(retry);retry=null;
 txt('status',joined?T.lost:T.connecting);
 var sock=new WebSocket('ws://'+location.host+'/ws');ws=sock;
 var guard=setTimeout(function(){if(ws!==sock||sock.readyState!==0)return;
  ws=null;hung++;try{sock.close()}catch(x){}
  var last=+(session('vnxc-reload')||0);
  if((hung>=3||resumed&&hung>=2)&&Date.now()-last>30000){session('vnxc-reload',String(Date.now()));location.reload();return}
  connect()},Math.min(15000,5000*(hung+1)));
 sock.onopen=function(){if(ws!==sock)return;clearTimeout(guard);hung=0;txt('status','');
  if(token||wantJoin)send({t:'join',name:store('vnxc-name')||'',token:token||undefined});else render()};
 sock.onmessage=function(e){if(ws!==sock)return;var m;try{m=JSON.parse(e.data)}catch(x){return}
  if(m.t==='welcome'){token=m.token;store('vnxc-token',token);joined=true;joined_()}
  // Секрет от прошлой игры: в новую игру сами не входим — имя уже
  // вписано, остаётся нажать «Играть».
  else if(m.t==='refused'){token=null;joined=false;joined_();state=m.why==='stale'?null:{phase:'refused',why:m.why};render()}
  else if(m.t==='state'){state=m;deadline=m.nextIn!=null?Date.now()+m.nextIn*1000:0;render()}};
 sock.onclose=function(e){clearTimeout(guard);if(ws!==sock)return;ws=null;
  // Игрока забрало другое окно этого телефона: само не переподключаемся,
  // иначе два окна выбивали бы друг друга по кругу.
  if(e&&e.code===4001){replaced=true;render();return}
  retry=setTimeout(connect,1500);txt('status',T.lost)};
}
function info(title,text,cls){show('info',true);var t=$('infoTitle');t.textContent=title;t.className='big '+(cls||'');txt('infoText',text||'');$('players').innerHTML=''}
function options(s,clickable){
 var box=$('opts');box.innerHTML='';show('opts',true);
 (loc(s).options||[]).forEach(function(o,i){
  var b=document.createElement('button');b.className='opt';b.disabled=!clickable;
  var l=document.createElement('span');l.className='l';l.textContent='ABCD'.charAt(i)||String(i+1);
  var v=document.createElement('span');v.textContent=o;b.appendChild(l);b.appendChild(v);
  if(s.answered===i)b.classList.add('picked');
  if(s.phase==='reveal'){if(i===s.right)b.classList.add('right');else if(s.answered===i)b.classList.add('wrong')}
  b.onclick=function(){if(!clickable)return;send({t:'answer',round:s.round,option:i});if(navigator.vibrate)navigator.vibrate(25);b.classList.add('picked');info(T.got,T.gotText);
   Array.prototype.forEach.call(box.children,function(c){c.disabled=true})};
  box.appendChild(b)});
}
function sendNumber(){var s=state,v=$('numIn').value.trim();
 if(!s||s.phase!=='question'||s.answered!=null||!/^-?[0-9]{1,7}$/.test(v))return;
 send({t:'answer',round:s.round,option:parseInt(v,10)});if(navigator.vibrate)navigator.vibrate(25);
 $('numBtn').disabled=true;info(T.got,T.yours+v)}
$('numBtn').onclick=sendNumber;$('numIn').onkeydown=function(e){if(e.key==='Enter')sendNumber()};
// Конфетти за верный ответ и победу: две «хлопушки» из нижних углов.
function confetti(n){
 if(window.matchMedia&&matchMedia('(prefers-reduced-motion: reduce)').matches)return;
 var r=window.devicePixelRatio||1,c=document.createElement('canvas'),x=c.getContext('2d');
 if(!x)return;var W=c.width=innerWidth*r,H=c.height=innerHeight*r;
 c.style.cssText='position:fixed;left:0;top:0;width:100%;height:100%;pointer-events:none;z-index:9';document.body.appendChild(c);
 var cols=['#A98BFF','#6E8BFF','#3BE08C','#FFC857','#FF7EB6','#D9CCFF'],P=[];
 for(var i=0;i<n;i++){var L=i%2===0,a=(58+Math.random()*26)*Math.PI/180,v=(0.95+Math.random()*0.6)*H;
  P.push({L:L,vx:Math.cos(a)*v*(L?1:-1),vy:-Math.sin(a)*v,s:(5+Math.random()*6)*r,c:cols[i%cols.length],sp:(Math.random()-.5)*14,f:6+Math.random()*10,ph:Math.random()*6.28})}
 var t0=0,D=2600,k=1.7,g=1.1*H;
 function frame(now){if(!t0)t0=now;var s=(now-t0)/1000,t=s*1000/D;if(t>=1){c.remove();return}
  x.clearRect(0,0,W,H);var dec=(1-Math.exp(-k*s))/k;x.globalAlpha=Math.max(0,t<.72?1:(1-t)/.28);
  P.forEach(function(p){x.save();x.translate((p.L?0:W)+p.vx*dec,H+g/k*s+(p.vy-g/k)*dec);x.rotate(p.sp*s);
   x.scale(1,Math.max(.15,Math.abs(Math.cos(p.ph+p.f*s))));x.fillStyle=p.c;x.fillRect(-p.s/2,-p.s*.3,p.s,p.s*.6);x.restore()});
  requestAnimationFrame(frame)}
 requestAnimationFrame(frame);
}
// Итоги игры на каждом телефоне: своё место крупно и вся таблица.
function final(s){
 var rows=s.standings||[],me=null,win=[];
 rows.forEach(function(r){if(r.me)me=r;if(r.place===1)win.push(r.name)});
 var place=me?me.place:s.place;show('final',true);
 var m=$('fMedal');m.textContent=place;m.className='medal'+(place<=3?' m'+place:'');
 $('fHero').className='hero card'+(place===1?' win':'');txt('fCap',T.over);
 var t=$('fTitle');t.textContent=place===1?T.won:T.placeBig(place);t.className='big'+(place===1?' gold':'');
 txt('fText',T.points+': '+s.score+(place!==1&&win.length?' · '+(win.length>1?T.winners:T.winner)+win.join(', '):''));
 txt('fBoard',T.board);var ol=$('fRows');ol.innerHTML='';
 rows.forEach(function(r){var li=document.createElement('li');if(r.me)li.className='mine';if(r.place===1)li.classList.add('p1');
  var b=document.createElement('span');b.className='pl'+(r.place<=3?' m'+r.place:'');b.textContent=r.place;
  var n=document.createElement('span');n.className='nm';n.textContent=r.name;
  if(r.me){var y=document.createElement('span');y.className='you';y.textContent=T.you;n.appendChild(y)}
  var c=document.createElement('span');c.className='sc';c.textContent=r.score;
  li.appendChild(b);li.appendChild(n);li.appendChild(c);ol.appendChild(li)});
}
function render(){
 show('final',false);show('join',false);show('info',false);show('opts',false);show('num',false);show('act',false);show('tip',false);hint('');
 var s=state;
 if(replaced){show('qbar',false);info(T.replaced,T.replacedText);action(T.here);
  $('act').onclick=function(){replaced=false;$('act').onclick=next;render();connect()};return}
 strip();
 if(s&&s.phase==='question'&&loc(s).hint){show('tip',true);txt('tip',T.tip+loc(s).hint)}
 if(!s||s.phase==='refused'&&!s.name){
  // Игра идёт: тот, кто выбыл, вводит то же имя и возвращается с очками.
  joinButton();
  if(s&&s.phase==='refused'&&s.why==='started'){txt('joinTitle',T.started);txt('joinText',T.startedText);show('join',true);return}
  if(s&&s.phase==='refused'){info(T.full,T.refusedText);return}
  txt('joinTitle',T.joinTitle);txt('joinText',T.joinText);show('join',true);return}
 txt('me',(s.host?'★ ':'')+s.name+' · '+s.score);
 if(s.phase==='lobby'){if(s.host){info(T.host,T.hostText,'star');action(T.start)}else{info(T.wait,T.waitText);if(s.hostName)hint(T.hostIs(s.hostName))}
  var ul=$('players');
  (s.players||[]).forEach(function(n){var li=document.createElement('li');li.textContent=(n===s.hostName?'★ ':'')+n;ul.appendChild(li)})}
 else if(s.phase==='question'&&s.numeric){
  if(s.answered==null){info(T.numTask,'');show('num',true);$('numBtn').disabled=false;
   if(lastPhase!=='question'){$('numIn').value='';$('numIn').focus()}}
  else{info(T.got,T.yours+s.answered)}}
 else if(s.phase==='question'){
  if(s.answered==null){info(T.look,'')}else{info(T.got,T.gotText)}
  options(s,s.answered==null)}
 else if(s.phase==='reveal'){
  var ok=s.answered===s.right,first=s.first===s.name&&ok;
  var head=s.answered==null?T.noAnswer:(ok?T.right:T.wrong);
  var line=(s.points>0?'+'+s.points+' '+T.plus(s.points)+(first?' · '+T.first:''):(s.first?T.firstWas+s.first:''));
  info(head,line+' · '+T.points+': '+s.score+' · '+T.place(s.place),ok?'ok':'bad');
  if(s.numeric){$('infoText').textContent=T.rightIs+s.right+(s.answered!=null&&!ok?' · '+T.yours+s.answered:'')+' · '+$('infoText').textContent}
  else options(s,false);
  if(s.host)action(T.next);
  if(deadline){countdown();if(!tick)tick=setInterval(countdown,500)}
  if(lastPhase!=='reveal'){if(navigator.vibrate)navigator.vibrate(ok?[30,40,30]:120);if(ok)confetti(first?70:40)}}
 else if(s.phase==='over'){if(lastPhase!=='over'&&s.place===1)confetti(130);
  if(s.standings)final(s);else info(T.over,T.points+': '+s.score+' · '+T.place(s.place)+(s.winner?' · '+T.winner+s.winner:''),s.place===1?'gold':'');
  if(s.host)action(T.again);else if(s.hostName)hint(T.againHost(s.hostName))}
 lastPhase=s.phase;
}
render();connect();
})();
</script></body></html>''';
