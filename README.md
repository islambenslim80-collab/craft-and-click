# craft-and-click
Craft and Click Arcana Amplify — Arabic social-style educational website
<!doctype html>
<html lang="ar" dir="rtl">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Craft and Click Arcana Amplify</title>
<meta name="claude:search" content="موقع عربي بأسلوب شبكة اجتماعية لعلامة Craft and Click Arcana Amplify. يعرض منشورات تثقيفية وخدمات تصميم وتسويق ونموذج استفسار.">
<link href="https://fonts.googleapis.com/css2?family=Reem+Kufi:wght@600&family=Tajawal:wght@400;700&display=swap" rel="stylesheet">
<style>
:root{color-scheme:light;--bg:#edf4f3;--card:#fff;--ink:#102f33;--mut:#527075;--a:#086a70;--on:#fff;--hi:#ff7a59;--line:#cfe0df}
@media(prefers-color-scheme:dark){:root:not([data-theme=light]){color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}}
:root[data-theme=dark]{color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}
:root{box-sizing:border-box;padding:env(safe-area-inset-top,0) 0 env(safe-area-inset-bottom,0)}
*{box-sizing:inherit;margin:0}
body{background:var(--bg);color:var(--ink);font:16px/1.7 Tajawal,Tahoma,sans-serif;padding-bottom:80px}
h1,h2,h3{font-family:"Reem Kufi",Tajawal,sans-serif;line-height:1.4}
.wrap{max-width:1000px;margin:auto;padding:14px;display:grid;gap:14px}
.card{background:var(--card);border:1px solid var(--line);border-radius:18px;padding:16px;display:grid;gap:10px}
.head{display:flex;gap:12px;align-items:center}
.logo{width:54px;height:54px;flex:none;border-radius:50%;background:var(--a);color:var(--on);display:grid;place-items:center;font:600 20px "Reem Kufi";border:3px solid var(--hi)}
button,.btn{font:700 15px Tajawal,sans-serif;min-height:44px;padding:8px 16px;border-radius:12px;border:1px solid var(--a);background:transparent;color:var(--a);cursor:pointer;text-decoration:none;display:inline-flex;align-items:center;justify-content:center}
.main,button[aria-pressed=true]{background:var(--a);color:var(--on)}
:focus-visible{outline:3px solid var(--hi)}
.row{display:flex;gap:8px;flex-wrap:wrap}
.row>*{flex:1}
nav{position:fixed;bottom:0;inset-inline:0;background:var(--card);border-top:1px solid var(--line);display:flex;gap:6px;padding:8px 8px calc(8px + env(safe-area-inset-bottom,0px));z-index:5}
nav a{flex:1;border:0}
nav a[aria-current]{background:var(--a);color:var(--on)}
.page{display:none;gap:14px;grid-template-columns:repeat(auto-fit,minmax(min(100%,300px),1fr));align-items:start}
.page.on{display:grid}
.wide{grid-column:1/-1}
input,textarea,select{font:inherit;width:100%;padding:10px;border-radius:12px;border:1px solid var(--line);background:var(--bg);color:var(--ink)}
.answer{background:var(--bg);border-inline-start:4px solid var(--hi);padding:10px;border-radius:8px}
small{color:var(--mut)}
[hidden]{display:none!important}
.top{display:flex;justify-content:space-between;gap:8px}
header.card{border-top:6px solid var(--hi)}
#filters button{border-radius:30px}
dialog{width:min(92vw,420px);max-height:90vh;margin:auto;padding:14px;border:1px solid var(--line);border-radius:18px;background:var(--card);color:var(--ink)}
dialog::backdrop{background:#0009}
details{border:1px solid var(--line);border-radius:12px;margin-top:8px}
summary{padding:11px 14px;font-weight:700;cursor:pointer}
details>div{display:grid;gap:8px;padding:0 12px 12px}
</style>
</head>
<body>
<div class="wrap">
<div class="top"><button type="button" id="open">☰ القائمة</button><button type="button" id="me">تسجيل الدخول</button></div>
<header class="card">
 <div class="head"><div class="logo">CC</div><div><h1 style="font-size:1.25rem" dir="ltr">Craft and Click Arcana Amplify</h1><p>نساعدك توصل لما تريد</p></div></div>
 <div class="row" id="social"></div>
</header>

<section class="page" id="home">
 <div class="wide row" id="filters"></div>
 <input class="wide" id="q" type="search" placeholder="ابحث في المنشورات" aria-label="ابحث في المنشورات">
 <div class="wide page on" id="feed"></div>
 <p class="wide" id="none" hidden>لا توجد منشورات مطابقة. جرّب كلمة أخرى أو اختر «الكل».</p>
</section>

<section class="page" id="services"></section>

<section class="page" id="contact">
 <form class="card wide" id="form">
  <h2>أرسل استفسارك أو منشورك</h2>
  <input id="name" required placeholder="اسمك" aria-label="اسمك">
  <select id="type" aria-label="نوع الرسالة"><option>استفسار</option><option>طلب خدمة</option><option>اقتراح منشور</option></select>
  <textarea id="msg" rows="4" required placeholder="اكتب رسالتك" aria-label="رسالتك"></textarea>
  <button class="main">تجهيز الرسالة</button>
  <div id="ready" class="answer" hidden>
   <p id="status">انسخ رسالتك ثم ألصقها في المحادثة.</p>
   <textarea id="out" rows="4" readonly aria-label="الرسالة الجاهزة"></textarea>
   <div class="row"><button type="button" id="copy">نسخ الرسالة</button><a class="btn main" id="send" target="_blank" rel="noopener">فتح المحادثة</a></div>
  </div>
 </form>
</section>
</div>
<nav></nav>
<dialog id="menu">
<form method="dialog"><button>إغلاق</button></form>
<details><summary>القائمة</summary><div><a class="btn" href="#home">الرئيسية</a><a class="btn" href="#services">الخدمات</a><a class="btn" href="#contact">تواصل</a></div></details>
<details><summary>الفئات</summary><div id="cats"></div></details>
<details><summary>الأدوات</summary><div><input id="topic" placeholder="موضوع منشورك" aria-label="موضوع منشورك"><button type="button" id="hook">اقترح سؤال البداية</button><p id="hookOut" class="answer" hidden></p><textarea id="cap" placeholder="ألصق نص المنشور لعدّ حروفه" aria-label="نص المنشور"></textarea><strong id="count">0</strong></div></details>
<details><summary>الأضواء</summary><div><button type="button" data-th="light">فاتح</button><button type="button" data-th="dark">داكن</button></div></details>
<details><summary>سطح المكتب</summary><div><button type="button" id="desk">تبديل عرض سطح المكتب</button></div></details>
<details><summary>اللغات</summary><div><button type="button" data-l="-1">العربية</button><button type="button" data-l="0">Français</button><button type="button" data-l="1">English</button></div></details>
<details id="acc"><summary>حسابي</summary><div><input id="user" placeholder="اسمك" aria-label="اسمك"><button type="button" id="login" class="main">حفظ اسمي</button><button type="button" id="logout">مسح اسمي</button><small>يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.</small></div></details>
</dialog>

<script>
/* ضع روابطك هنا. رقم واتساب بالصيغة الدولية بدون + */
const WHATSAPP="";
const LINKS={"انستغرام":"https://www.instagram.com/craft_and_click_arcana_amplify/","فيسبوك":"","تيكتوك":"","يوتيوب":"","X":""};
/* لإضافة منشور جديد: انسخ سطرًا وعدّله */
const POSTS=[
 ["تسويق","لماذا يمرّ الناس على منشورك دون توقف؟","المشكلة غالبًا ليست في التصميم بل في أول سطر.","ابدأ بسؤال يمسّ مشكلة حقيقية لجمهورك، ثم قدّم الحل."],
 ["تصميم","هل كثرة الألوان تجذب أكثر؟","العكس: كلما زادت الألوان ضاعت الرسالة.","اختر لونًا أساسيًا ولونًا للتنبيه، وكرّرهما في كل منشوراتك."],
 ["توعية","وصلك رابط يعدك بجائزة، ماذا تفعل؟","أخطر الروابط قد تأتي من حساب صديق مخترق.","لا تُدخل كلمة السر، تأكد من صاحب الحساب، وفعّل التحقق بخطوتين."]];
const SERVICES=[["تصميم المنشورات","منشورات وكاروسيل بهوية موحدة لعلامتك."],["صناعة الريلز","فيديو يبدأ بسؤال، ثم مفاجأة، ثم الحل."],["هوية علامتك","ألوان وخطوط وأسلوب يميّزك."],["محتوى صفحاتك","أفكار وخطة نشر لفيسبوك وانستغرام."]];
const $=s=>document.querySelector(s);
const el=(t,p={},...c)=>{const e=Object.assign(document.createElement(t),p);e.append(...c);return e};
let saved={};try{saved=JSON.parse(localStorage.cc||"{}")||{}}catch(e){}
let filter="الكل";
for(const [n,u] of Object.entries(LINKS)) if(u)$("#social").append(el("a",{className:"btn",href:u,target:"_blank",rel:"noopener",textContent:n}));
if(WHATSAPP)$("#social").append(el("a",{className:"btn",href:"https://wa.me/"+WHATSAPP,target:"_blank",rel:"noopener",textContent:"واتساب"}));

function toggle(key,label,onLabel){
 const b=el("button",{type:"button"});
 const paint=()=>{b.textContent=saved[key]?onLabel:label;b.setAttribute("aria-pressed",!!saved[key])};
 b.onclick=()=>{saved[key]=!saved[key];try{localStorage.cc=JSON.stringify(saved)}catch(e){}paint();draw()};
 paint();return b;
}
const cards=POSTS.map(([tag,q,twist,fix],i)=>{
 const ans=el("div",{className:"answer",hidden:true},el("strong",{textContent:twist}),el("p",{textContent:fix}));
 const show=el("button",{type:"button",className:"main",textContent:"اكشف المفاجأة"});
 show.onclick=()=>{ans.hidden=!ans.hidden;show.textContent=ans.hidden?"اكشف المفاجأة":"إخفاء"};
 const ask=el("button",{type:"button",textContent:"علّق"});
 ask.onclick=()=>{$("#msg").value="تعليق على «"+q+"»: ";location.hash="contact"};
 const c=el("article",{className:"card"},el("small",{textContent:tag}),el("h2",{textContent:q}),show,ans,el("div",{className:"row"},toggle("l"+i,"أعجبني","أعجبك"),toggle("s"+i,"حفظ","محفوظ"),ask));
 $("#feed").append(c);return {c,tag,i,text:q+twist+fix};
});
function draw(){
 let n=0;
 for(const p of cards){const ok=(filter=="الكل"||(filter=="المحفوظات"?saved["s"+p.i]:p.tag==filter))&&p.text.includes($("#q").value.trim());p.c.hidden=!ok;n+=ok}
 $("#none").hidden=n>0;
}
["الكل","تسويق","تصميم","توعية","المحفوظات"].forEach(f=>{
 const b=el("button",{textContent:f});b.setAttribute("aria-pressed",f==filter);
 b.onclick=()=>{filter=f;for(const x of $("#filters").children)x.setAttribute("aria-pressed",x==b);draw()};
 $("#filters").append(b);
});
$("#q").oninput=draw;
for(const [t,d] of SERVICES){
 const b=el("button",{className:"main",textContent:"اطلب الخدمة"});
 b.onclick=()=>{$("#type").value="طلب خدمة";$("#msg").value="أريد خدمة: "+t;location.hash="contact"};
 $("#services").append(el("article",{className:"card"},el("h2",{textContent:t}),el("p",{textContent:d}),b));
}
$("#form").onsubmit=e=>{
 e.preventDefault();
 const text=$("#type").value+" من "+$("#name").value+":\n"+$("#msg").value;
 $("#out").value=text;$("#ready").hidden=false;
 $("#send").href=WHATSAPP?"https://wa.me/"+WHATSAPP+"?text="+encodeURIComponent(text):"https://ig.me/m/craft_and_click_arcana_amplify";
};
$("#copy").onclick=async()=>{
 try{await navigator.clipboard.writeText($("#out").value);$("#status").textContent="تم النسخ. افتح المحادثة وألصق الرسالة."}
 catch(e){$("#out").select();$("#status").textContent="حدّدنا النص، انسخه يدويًا."}
};
const tabs={home:"الرئيسية",services:"الخدمات",contact:"تواصل"};
for(const k in tabs)$("nav").append(el("a",{className:"btn",href:"#"+k,textContent:tabs[k]}));
function route(){
 const h=tabs[location.hash.slice(1)]?location.hash.slice(1):"home";
 for(const k in tabs)$("#"+k).classList.toggle("on",k==h);
 for(const a of $("nav").children)a.hash=="#"+h?a.setAttribute("aria-current","page"):a.removeAttribute("aria-current");
 scrollTo(0,0);
}
onhashchange=()=>{$("#menu").close();route()};route();draw();
const keep=()=>{try{localStorage.cc=JSON.stringify(saved)}catch(e){}};
const D={"☰ القائمة":["☰ Menu","☰ Menu"],"تسجيل الدخول":["Connexion","Sign in"],"إغلاق":["Fermer","Close"],"القائمة":["Menu","Menu"],"الرئيسية":["Accueil","Home"],"الخدمات":["Services","Services"],"تواصل":["Contact","Contact"],"الفئات":["Catégories","Categories"],"الأدوات":["Outils","Tools"],"الأضواء":["Éclairage","Lights"],"فاتح":["Clair","Light"],"داكن":["Sombre","Dark"],"سطح المكتب":["Vue bureau","Desktop view"],"تبديل عرض سطح المكتب":["Changer de vue","Switch view"],"اللغات":["Langues","Languages"],"حسابي":["Mon profil","My profile"],"حفظ اسمي":["Enregistrer","Save my name"],"مسح اسمي":["Effacer","Clear my name"],"يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.":["Votre nom reste sur cet appareil, sans mot de passe.","Your name stays on this device, no password."],"اقترح سؤال البداية":["Proposer une accroche","Suggest a hook"],"نساعدك توصل لما تريد":["Nous vous aidons à atteindre vos objectifs","We help you get where you want"],"الكل":["Tout","All"],"تسويق":["Marketing","Marketing"],"تصميم":["Design","Design"],"توعية":["Sensibilisation","Awareness"],"المحفوظات":["Enregistrés","Saved"],"اكشف المفاجأة":["Voir la surprise","Reveal the twist"],"إخفاء":["Masquer","Hide"],"أعجبني":["J’aime","Like"],"أعجبك":["Aimé","Liked"],"حفظ":["Enregistrer","Save"],"محفوظ":["Enregistré","Saved"],"علّق":["Commenter","Comment"],"اطلب الخدمة":["Commander","Order"],"تصميم المنشورات":["Design de publications","Post design"],"صناعة الريلز":["Création de Reels","Reels production"],"هوية علامتك":["Identité de marque","Brand identity"],"محتوى صفحاتك":["Contenu de vos pages","Page content"],"أرسل استفسارك أو منشورك":["Envoyez votre message","Send your message"],"تجهيز الرسالة":["Préparer le message","Prepare message"],"استفسار":["Question","Question"],"طلب خدمة":["Demande de service","Service request"],"اقتراح منشور":["Idée de publication","Post idea"],"نسخ الرسالة":["Copier","Copy"],"فتح المحادثة":["Ouvrir la discussion","Open chat"]};
let lang=saved.lang??-1;
function tr(){
 const w=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT);let n;
 while(n=w.nextNode()){
  if(n.parentNode.closest("script"))continue;
  if(n.nodeValue!==n._t)n._o=n.nodeValue;
  n._t=D[n._o]?.[lang]??n._o;
  if(n.nodeValue!==n._t)n.nodeValue=n._t;
 }
 document.documentElement.dir=lang<0?"rtl":"ltr";
}
new MutationObserver(tr).observe(document.body,{subtree:true,childList:true,characterData:true});
document.querySelectorAll("[data-l]").forEach(b=>b.onclick=()=>{lang=saved.lang=+b.dataset.l;keep();tr()});
const theme=t=>{if(t)document.documentElement.dataset.theme=t};theme(saved.th);
document.querySelectorAll("[data-th]").forEach(b=>b.onclick=()=>{saved.th=b.dataset.th;keep();theme(saved.th)});
let desk=false;$("#desk").onclick=()=>{desk=!desk;$("meta[name=viewport]").content=desk?"width=1100":"width=device-width, initial-scale=1, viewport-fit=cover";$("#menu").close()};
[...$("#filters").children].forEach(f=>{const b=el("button",{type:"button",textContent:f.textContent});b.onclick=()=>{f.click();location.hash="home";$("#menu").close()};$("#cats").append(b)});
$("#open").onclick=()=>$("#menu").showModal();
$("#me").onclick=()=>{$("#menu").showModal();$("#acc").open=true};
const hello=()=>{$("#name").value=$("#user").value=saved.user||""};hello();
$("#login").onclick=()=>{saved.user=$("#user").value.trim();keep();hello();$("#menu").close()};
$("#logout").onclick=()=>{delete saved.user;keep();hello()};
$("#hook").onclick=()=>{const t=$("#topic").value.trim();$("#hookOut").hidden=!t;$("#hookOut").textContent="لماذا يتعب كثيرون في «"+t+"» دون نتيجة؟"};
$("#cap").oninput=()=>$("#count").textContent=$("#cap").value.length;
tr();
</script>
</body>
</html>
<!doctype html>
<html lang="ar" dir="rtl">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Craft and Click Arcana Amplify</title>
<meta name="claude:search" content="موقع عربي بأسلوب شبكة اجتماعية لعلامة Craft and Click Arcana Amplify. يعرض منشورات تثقيفية وخدمات تصميم وتسويق ونموذج استفسار.">
<link href="https://fonts.googleapis.com/css2?family=Reem+Kufi:wght@600&family=Tajawal:wght@400;700&display=swap" rel="stylesheet">
<style>
:root{color-scheme:light;--bg:#edf4f3;--card:#fff;--ink:#102f33;--mut:#527075;--a:#086a70;--on:#fff;--hi:#ff7a59;--line:#cfe0df}
@media(prefers-color-scheme:dark){:root:not([data-theme=light]){color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}}
:root[data-theme=dark]{color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}
:root{box-sizing:border-box;padding:env(safe-area-inset-top,0) 0 env(safe-area-inset-bottom,0)}
*{box-sizing:inherit;margin:0}
body{background:var(--bg);color:var(--ink);font:16px/1.7 Tajawal,Tahoma,sans-serif;padding-bottom:80px}
h1,h2,h3{font-family:"Reem Kufi",Tajawal,sans-serif;line-height:1.4}
.wrap{max-width:1000px;margin:auto;padding:14px;display:grid;gap:14px}
.card{background:var(--card);border:1px solid var(--line);border-radius:18px;padding:16px;display:grid;gap:10px}
.head{display:flex;gap:12px;align-items:center}
.logo{width:54px;height:54px;flex:none;border-radius:50%;background:var(--a);color:var(--on);display:grid;place-items:center;font:600 20px "Reem Kufi";border:3px solid var(--hi)}
button,.btn{font:700 15px Tajawal,sans-serif;min-height:44px;padding:8px 16px;border-radius:12px;border:1px solid var(--a);background:transparent;color:var(--a);cursor:pointer;text-decoration:none;display:inline-flex;align-items:center;justify-content:center}
.main,button[aria-pressed=true]{background:var(--a);color:var(--on)}
:focus-visible{outline:3px solid var(--hi)}
.row{display:flex;gap:8px;flex-wrap:wrap}
.row>*{flex:1}
nav{position:fixed;bottom:0;inset-inline:0;background:var(--card);border-top:1px solid var(--line);display:flex;gap:6px;padding:8px 8px calc(8px + env(safe-area-inset-bottom,0px));z-index:5}
nav a{flex:1;border:0}
nav a[aria-current]{background:var(--a);color:var(--on)}
.page{display:none;gap:14px;grid-template-columns:repeat(auto-fit,minmax(min(100%,300px),1fr));align-items:start}
.page.on{display:grid}
.wide{grid-column:1/-1}
input,textarea,select{font:inherit;width:100%;padding:10px;border-radius:12px;border:1px solid var(--line);background:var(--bg);color:var(--ink)}
.answer{background:var(--bg);border-inline-start:4px solid var(--hi);padding:10px;border-radius:8px}
small{color:var(--mut)}
[hidden]{display:none!important}
.top{display:flex;justify-content:space-between;gap:8px}
header.card{border-top:6px solid var(--hi)}
#filters button{border-radius:30px}
dialog{width:min(92vw,420px);max-height:90vh;margin:auto;padding:14px;border:1px solid var(--line);border-radius:18px;background:var(--card);color:var(--ink)}
dialog::backdrop{background:#0009}
details{border:1px solid var(--line);border-radius:12px;margin-top:8px}
summary{padding:11px 14px;font-weight:700;cursor:pointer}
details>div{display:grid;gap:8px;padding:0 12px 12px}
</style>
</head>
<body>
<div class="wrap">
<div class="top"><button type="button" id="open">☰ القائمة</button><button type="button" id="me">تسجيل الدخول</button></div>
<header class="card">
 <div class="head"><div class="logo">CC</div><div><h1 style="font-size:1.25rem" dir="ltr">Craft and Click Arcana Amplify</h1><p>نساعدك توصل لما تريد</p></div></div>
 <div class="row" id="social"></div>
</header>

<section class="page" id="home">
 <div class="wide row" id="filters"></div>
 <input class="wide" id="q" type="search" placeholder="ابحث في المنشورات" aria-label="ابحث في المنشورات">
 <div class="wide page on" id="feed"></div>
 <p class="wide" id="none" hidden>لا توجد منشورات مطابقة. جرّب كلمة أخرى أو اختر «الكل».</p>
</section>

<section class="page" id="services"></section>

<section class="page" id="contact">
 <form class="card wide" id="form">
  <h2>أرسل استفسارك أو منشورك</h2>
  <input id="name" required placeholder="اسمك" aria-label="اسمك">
  <select id="type" aria-label="نوع الرسالة"><option>استفسار</option><option>طلب خدمة</option><option>اقتراح منشور</option></select>
  <textarea id="msg" rows="4" required placeholder="اكتب رسالتك" aria-label="رسالتك"></textarea>
  <button class="main">تجهيز الرسالة</button>
  <div id="ready" class="answer" hidden>
   <p id="status">انسخ رسالتك ثم ألصقها في المحادثة.</p>
   <textarea id="out" rows="4" readonly aria-label="الرسالة الجاهزة"></textarea>
   <div class="row"><button type="button" id="copy">نسخ الرسالة</button><a class="btn main" id="send" target="_blank" rel="noopener">فتح المحادثة</a></div>
  </div>
 </form>
</section>
</div>
<nav></nav>
<dialog id="menu">
<form method="dialog"><button>إغلاق</button></form>
<details><summary>القائمة</summary><div><a class="btn" href="#home">الرئيسية</a><a class="btn" href="#services">الخدمات</a><a class="btn" href="#contact">تواصل</a></div></details>
<details><summary>الفئات</summary><div id="cats"></div></details>
<details><summary>الأدوات</summary><div><input id="topic" placeholder="موضوع منشورك" aria-label="موضوع منشورك"><button type="button" id="hook">اقترح سؤال البداية</button><p id="hookOut" class="answer" hidden></p><textarea id="cap" placeholder="ألصق نص المنشور لعدّ حروفه" aria-label="نص المنشور"></textarea><strong id="count">0</strong></div></details>
<details><summary>الأضواء</summary><div><button type="button" data-th="light">فاتح</button><button type="button" data-th="dark">داكن</button></div></details>
<details><summary>سطح المكتب</summary><div><button type="button" id="desk">تبديل عرض سطح المكتب</button></div></details>
<details><summary>اللغات</summary><div><button type="button" data-l="-1">العربية</button><button type="button" data-l="0">Français</button><button type="button" data-l="1">English</button></div></details>
<details id="acc"><summary>حسابي</summary><div><input id="user" placeholder="اسمك" aria-label="اسمك"><button type="button" id="login" class="main">حفظ اسمي</button><button type="button" id="logout">مسح اسمي</button><small>يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.</small></div></details>
</dialog>

<script>
/* ضع روابطك هنا. رقم واتساب بالصيغة الدولية بدون + */
const WHATSAPP="";
const LINKS={"انستغرام":"https://www.instagram.com/craft_and_click_arcana_amplify/","فيسبوك":"","تيكتوك":"","يوتيوب":"","X":""};
/* لإضافة منشور جديد: انسخ سطرًا وعدّله */
const POSTS=[
 ["تسويق","لماذا يمرّ الناس على منشورك دون توقف؟","المشكلة غالبًا ليست في التصميم بل في أول سطر.","ابدأ بسؤال يمسّ مشكلة حقيقية لجمهورك، ثم قدّم الحل."],
 ["تصميم","هل كثرة الألوان تجذب أكثر؟","العكس: كلما زادت الألوان ضاعت الرسالة.","اختر لونًا أساسيًا ولونًا للتنبيه، وكرّرهما في كل منشوراتك."],
 ["توعية","وصلك رابط يعدك بجائزة، ماذا تفعل؟","أخطر الروابط قد تأتي من حساب صديق مخترق.","لا تُدخل كلمة السر، تأكد من صاحب الحساب، وفعّل التحقق بخطوتين."]];
const SERVICES=[["تصميم المنشورات","منشورات وكاروسيل بهوية موحدة لعلامتك."],["صناعة الريلز","فيديو يبدأ بسؤال، ثم مفاجأة، ثم الحل."],["هوية علامتك","ألوان وخطوط وأسلوب يميّزك."],["محتوى صفحاتك","أفكار وخطة نشر لفيسبوك وانستغرام."]];
const $=s=>document.querySelector(s);
const el=(t,p={},...c)=>{const e=Object.assign(document.createElement(t),p);e.append(...c);return e};
let saved={};try{saved=JSON.parse(localStorage.cc||"{}")||{}}catch(e){}
let filter="الكل";
for(const [n,u] of Object.entries(LINKS)) if(u)$("#social").append(el("a",{className:"btn",href:u,target:"_blank",rel:"noopener",textContent:n}));
if(WHATSAPP)$("#social").append(el("a",{className:"btn",href:"https://wa.me/"+WHATSAPP,target:"_blank",rel:"noopener",textContent:"واتساب"}));

function toggle(key,label,onLabel){
 const b=el("button",{type:"button"});
 const paint=()=>{b.textContent=saved[key]?onLabel:label;b.setAttribute("aria-pressed",!!saved[key])};
 b.onclick=()=>{saved[key]=!saved[key];try{localStorage.cc=JSON.stringify(saved)}catch(e){}paint();draw()};
 paint();return b;
}
const cards=POSTS.map(([tag,q,twist,fix],i)=>{
 const ans=el("div",{className:"answer",hidden:true},el("strong",{textContent:twist}),el("p",{textContent:fix}));
 const show=el("button",{type:"button",className:"main",textContent:"اكشف المفاجأة"});
 show.onclick=()=>{ans.hidden=!ans.hidden;show.textContent=ans.hidden?"اكشف المفاجأة":"إخفاء"};
 const ask=el("button",{type:"button",textContent:"علّق"});
 ask.onclick=()=>{$("#msg").value="تعليق على «"+q+"»: ";location.hash="contact"};
 const c=el("article",{className:"card"},el("small",{textContent:tag}),el("h2",{textContent:q}),show,ans,el("div",{className:"row"},toggle("l"+i,"أعجبني","أعجبك"),toggle("s"+i,"حفظ","محفوظ"),ask));
 $("#feed").append(c);return {c,tag,i,text:q+twist+fix};
});
function draw(){
 let n=0;
 for(const p of cards){const ok=(filter=="الكل"||(filter=="المحفوظات"?saved["s"+p.i]:p.tag==filter))&&p.text.includes($("#q").value.trim());p.c.hidden=!ok;n+=ok}
 $("#none").hidden=n>0;
}
["الكل","تسويق","تصميم","توعية","المحفوظات"].forEach(f=>{
 const b=el("button",{textContent:f});b.setAttribute("aria-pressed",f==filter);
 b.onclick=()=>{filter=f;for(const x of $("#filters").children)x.setAttribute("aria-pressed",x==b);draw()};
 $("#filters").append(b);
});
$("#q").oninput=draw;
for(const [t,d] of SERVICES){
 const b=el("button",{className:"main",textContent:"اطلب الخدمة"});
 b.onclick=()=>{$("#type").value="طلب خدمة";$("#msg").value="أريد خدمة: "+t;location.hash="contact"};
 $("#services").append(el("article",{className:"card"},el("h2",{textContent:t}),el("p",{textContent:d}),b));
}
$("#form").onsubmit=e=>{
 e.preventDefault();
 const text=$("#type").value+" من "+$("#name").value+":\n"+$("#msg").value;
 $("#out").value=text;$("#ready").hidden=false;
 $("#send").href=WHATSAPP?"https://wa.me/"+WHATSAPP+"?text="+encodeURIComponent(text):"https://ig.me/m/craft_and_click_arcana_amplify";
};
$("#copy").onclick=async()=>{
 try{await navigator.clipboard.writeText($("#out").value);$("#status").textContent="تم النسخ. افتح المحادثة وألصق الرسالة."}
 catch(e){$("#out").select();$("#status").textContent="حدّدنا النص، انسخه يدويًا."}
};
const tabs={home:"الرئيسية",services:"الخدمات",contact:"تواصل"};
for(const k in tabs)$("nav").append(el("a",{className:"btn",href:"#"+k,textContent:tabs[k]}));
function route(){
 const h=tabs[location.hash.slice(1)]?location.hash.slice(1):"home";
 for(const k in tabs)$("#"+k).classList.toggle("on",k==h);
 for(const a of $("nav").children)a.hash=="#"+h?a.setAttribute("aria-current","page"):a.removeAttribute("aria-current");
 scrollTo(0,0);
}
onhashchange=()=>{$("#menu").close();route()};route();draw();
const keep=()=>{try{localStorage.cc=JSON.stringify(saved)}catch(e){}};
const D={"☰ القائمة":["☰ Menu","☰ Menu"],"تسجيل الدخول":["Connexion","Sign in"],"إغلاق":["Fermer","Close"],"القائمة":["Menu","Menu"],"الرئيسية":["Accueil","Home"],"الخدمات":["Services","Services"],"تواصل":["Contact","Contact"],"الفئات":["Catégories","Categories"],"الأدوات":["Outils","Tools"],"الأضواء":["Éclairage","Lights"],"فاتح":["Clair","Light"],"داكن":["Sombre","Dark"],"سطح المكتب":["Vue bureau","Desktop view"],"تبديل عرض سطح المكتب":["Changer de vue","Switch view"],"اللغات":["Langues","Languages"],"حسابي":["Mon profil","My profile"],"حفظ اسمي":["Enregistrer","Save my name"],"مسح اسمي":["Effacer","Clear my name"],"يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.":["Votre nom reste sur cet appareil, sans mot de passe.","Your name stays on this device, no password."],"اقترح سؤال البداية":["Proposer une accroche","Suggest a hook"],"نساعدك توصل لما تريد":["Nous vous aidons à atteindre vos objectifs","We help you get where you want"],"الكل":["Tout","All"],"تسويق":["Marketing","Marketing"],"تصميم":["Design","Design"],"توعية":["Sensibilisation","Awareness"],"المحفوظات":["Enregistrés","Saved"],"اكشف المفاجأة":["Voir la surprise","Reveal the twist"],"إخفاء":["Masquer","Hide"],"أعجبني":["J’aime","Like"],"أعجبك":["Aimé","Liked"],"حفظ":["Enregistrer","Save"],"محفوظ":["Enregistré","Saved"],"علّق":["Commenter","Comment"],"اطلب الخدمة":["Commander","Order"],"تصميم المنشورات":["Design de publications","Post design"],"صناعة الريلز":["Création de Reels","Reels production"],"هوية علامتك":["Identité de marque","Brand identity"],"محتوى صفحاتك":["Contenu de vos pages","Page content"],"أرسل استفسارك أو منشورك":["Envoyez votre message","Send your message"],"تجهيز الرسالة":["Préparer le message","Prepare message"],"استفسار":["Question","Question"],"طلب خدمة":["Demande de service","Service request"],"اقتراح منشور":["Idée de publication","Post idea"],"نسخ الرسالة":["Copier","Copy"],"فتح المحادثة":["Ouvrir la discussion","Open chat"]};
let lang=saved.lang??-1;
function tr(){
 const w=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT);let n;
 while(n=w.nextNode()){
  if(n.parentNode.closest("script"))continue;
  if(n.nodeValue!==n._t)n._o=n.nodeValue;
  n._t=D[n._o]?.[lang]??n._o;
  if(n.nodeValue!==n._t)n.nodeValue=n._t;
 }
 document.documentElement.dir=lang<0?"rtl":"ltr";
}
new MutationObserver(tr).observe(document.body,{subtree:true,childList:true,characterData:true});
document.querySelectorAll("[data-l]").forEach(b=>b.onclick=()=>{lang=saved.lang=+b.dataset.l;keep();tr()});
const theme=t=>{if(t)document.documentElement.dataset.theme=t};theme(saved.th);
document.querySelectorAll("[data-th]").forEach(b=>b.onclick=()=>{saved.th=b.dataset.th;keep();theme(saved.th)});
let desk=false;$("#desk").onclick=()=>{desk=!desk;$("meta[name=viewport]").content=desk?"width=1100":"width=device-width, initial-scale=1, viewport-fit=cover";$("#menu").close()};
[...$("#filters").children].forEach(f=>{const b=el("button",{type:"button",textContent:f.textContent});b.onclick=()=>{f.click();location.hash="home";$("#menu").close()};$("#cats").append(b)});
$("#open").onclick=()=>$("#menu").showModal();
$("#me").onclick=()=>{$("#menu").showModal();$("#acc").open=true};
const hello=()=>{$("#name").value=$("#user").value=saved.user||""};hello();
$("#login").onclick=()=>{saved.user=$("#user").value.trim();keep();hello();$("#menu").close()};
$("#logout").onclick=()=>{delete saved.user;keep();hello()};
$("#hook").onclick=()=>{const t=$("#topic").value.trim();$("#hookOut").hidden=!t;$("#hookOut").textContent="لماذا يتعب كثيرون في «"+t+"» دون نتيجة؟"};
$("#cap").oninput=()=>$("#count").textContent=$("#cap").value.length;
tr();
</script>
</body>
</html>
<!doctype html>
<html lang="ar" dir="rtl">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Craft and Click Arcana Amplify</title>
<meta name="claude:search" content="موقع عربي بأسلوب شبكة اجتماعية لعلامة Craft and Click Arcana Amplify. يعرض منشورات تثقيفية وخدمات تصميم وتسويق ونموذج استفسار.">
<link href="https://fonts.googleapis.com/css2?family=Reem+Kufi:wght@600&family=Tajawal:wght@400;700&display=swap" rel="stylesheet">
<style>
:root{color-scheme:light;--bg:#edf4f3;--card:#fff;--ink:#102f33;--mut:#527075;--a:#086a70;--on:#fff;--hi:#ff7a59;--line:#cfe0df}
@media(prefers-color-scheme:dark){:root:not([data-theme=light]){color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}}
:root[data-theme=dark]{color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}
:root{box-sizing:border-box;padding:env(safe-area-inset-top,0) 0 env(safe-area-inset-bottom,0)}
*{box-sizing:inherit;margin:0}
body{background:var(--bg);color:var(--ink);font:16px/1.7 Tajawal,Tahoma,sans-serif;padding-bottom:80px}
h1,h2,h3{font-family:"Reem Kufi",Tajawal,sans-serif;line-height:1.4}
.wrap{max-width:1000px;margin:auto;padding:14px;display:grid;gap:14px}
.card{background:var(--card);border:1px solid var(--line);border-radius:18px;padding:16px;display:grid;gap:10px}
.head{display:flex;gap:12px;align-items:center}
.logo{width:54px;height:54px;flex:none;border-radius:50%;background:var(--a);color:var(--on);display:grid;place-items:center;font:600 20px "Reem Kufi";border:3px solid var(--hi)}
button,.btn{font:700 15px Tajawal,sans-serif;min-height:44px;padding:8px 16px;border-radius:12px;border:1px solid var(--a);background:transparent;color:var(--a);cursor:pointer;text-decoration:none;display:inline-flex;align-items:center;justify-content:center}
.main,button[aria-pressed=true]{background:var(--a);color:var(--on)}
:focus-visible{outline:3px solid var(--hi)}
.row{display:flex;gap:8px;flex-wrap:wrap}
.row>*{flex:1}
nav{position:fixed;bottom:0;inset-inline:0;background:var(--card);border-top:1px solid var(--line);display:flex;gap:6px;padding:8px 8px calc(8px + env(safe-area-inset-bottom,0px));z-index:5}
nav a{flex:1;border:0}
nav a[aria-current]{background:var(--a);color:var(--on)}
.page{display:none;gap:14px;grid-template-columns:repeat(auto-fit,minmax(min(100%,300px),1fr));align-items:start}
.page.on{display:grid}
.wide{grid-column:1/-1}
input,textarea,select{font:inherit;width:100%;padding:10px;border-radius:12px;border:1px solid var(--line);background:var(--bg);color:var(--ink)}
.answer{background:var(--bg);border-inline-start:4px solid var(--hi);padding:10px;border-radius:8px}
small{color:var(--mut)}
[hidden]{display:none!important}
.top{display:flex;justify-content:space-between;gap:8px}
header.card{border-top:6px solid var(--hi)}
#filters button{border-radius:30px}
dialog{width:min(92vw,420px);max-height:90vh;margin:auto;padding:14px;border:1px solid var(--line);border-radius:18px;background:var(--card);color:var(--ink)}
dialog::backdrop{background:#0009}
details{border:1px solid var(--line);border-radius:12px;margin-top:8px}
summary{padding:11px 14px;font-weight:700;cursor:pointer}
details>div{display:grid;gap:8px;padding:0 12px 12px}
</style>
</head>
<body>
<div class="wrap">
<div class="top"><button type="button" id="open">☰ القائمة</button><button type="button" id="me">تسجيل الدخول</button></div>
<header class="card">
 <div class="head"><div class="logo">CC</div><div><h1 style="font-size:1.25rem" dir="ltr">Craft and Click Arcana Amplify</h1><p>نساعدك توصل لما تريد</p></div></div>
 <div class="row" id="social"></div>
</header>

<section class="page" id="home">
 <div class="wide row" id="filters"></div>
 <input class="wide" id="q" type="search" placeholder="ابحث في المنشورات" aria-label="ابحث في المنشورات">
 <div class="wide page on" id="feed"></div>
 <p class="wide" id="none" hidden>لا توجد منشورات مطابقة. جرّب كلمة أخرى أو اختر «الكل».</p>
</section>

<section class="page" id="services"></section>

<section class="page" id="contact">
 <form class="card wide" id="form">
  <h2>أرسل استفسارك أو منشورك</h2>
  <input id="name" required placeholder="اسمك" aria-label="اسمك">
  <select id="type" aria-label="نوع الرسالة"><option>استفسار</option><option>طلب خدمة</option><option>اقتراح منشور</option></select>
  <textarea id="msg" rows="4" required placeholder="اكتب رسالتك" aria-label="رسالتك"></textarea>
  <button class="main">تجهيز الرسالة</button>
  <div id="ready" class="answer" hidden>
   <p id="status">انسخ رسالتك ثم ألصقها في المحادثة.</p>
   <textarea id="out" rows="4" readonly aria-label="الرسالة الجاهزة"></textarea>
   <div class="row"><button type="button" id="copy">نسخ الرسالة</button><a class="btn main" id="send" target="_blank" rel="noopener">فتح المحادثة</a></div>
  </div>
 </form>
</section>
</div>
<nav></nav>
<dialog id="menu">
<form method="dialog"><button>إغلاق</button></form>
<details><summary>القائمة</summary><div><a class="btn" href="#home">الرئيسية</a><a class="btn" href="#services">الخدمات</a><a class="btn" href="#contact">تواصل</a></div></details>
<details><summary>الفئات</summary><div id="cats"></div></details>
<details><summary>الأدوات</summary><div><input id="topic" placeholder="موضوع منشورك" aria-label="موضوع منشورك"><button type="button" id="hook">اقترح سؤال البداية</button><p id="hookOut" class="answer" hidden></p><textarea id="cap" placeholder="ألصق نص المنشور لعدّ حروفه" aria-label="نص المنشور"></textarea><strong id="count">0</strong></div></details>
<details><summary>الأضواء</summary><div><button type="button" data-th="light">فاتح</button><button type="button" data-th="dark">داكن</button></div></details>
<details><summary>سطح المكتب</summary><div><button type="button" id="desk">تبديل عرض سطح المكتب</button></div></details>
<details><summary>اللغات</summary><div><button type="button" data-l="-1">العربية</button><button type="button" data-l="0">Français</button><button type="button" data-l="1">English</button></div></details>
<details id="acc"><summary>حسابي</summary><div><input id="user" placeholder="اسمك" aria-label="اسمك"><button type="button" id="login" class="main">حفظ اسمي</button><button type="button" id="logout">مسح اسمي</button><small>يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.</small></div></details>
</dialog>

<script>
/* ضع روابطك هنا. رقم واتساب بالصيغة الدولية بدون + */
const WHATSAPP="";
const LINKS={"انستغرام":"https://www.instagram.com/craft_and_click_arcana_amplify/","فيسبوك":"","تيكتوك":"","يوتيوب":"","X":""};
/* لإضافة منشور جديد: انسخ سطرًا وعدّله */
const POSTS=[
 ["تسويق","لماذا يمرّ الناس على منشورك دون توقف؟","المشكلة غالبًا ليست في التصميم بل في أول سطر.","ابدأ بسؤال يمسّ مشكلة حقيقية لجمهورك، ثم قدّم الحل."],
 ["تصميم","هل كثرة الألوان تجذب أكثر؟","العكس: كلما زادت الألوان ضاعت الرسالة.","اختر لونًا أساسيًا ولونًا للتنبيه، وكرّرهما في كل منشوراتك."],
 ["توعية","وصلك رابط يعدك بجائزة، ماذا تفعل؟","أخطر الروابط قد تأتي من حساب صديق مخترق.","لا تُدخل كلمة السر، تأكد من صاحب الحساب، وفعّل التحقق بخطوتين."]];
const SERVICES=[["تصميم المنشورات","منشورات وكاروسيل بهوية موحدة لعلامتك."],["صناعة الريلز","فيديو يبدأ بسؤال، ثم مفاجأة، ثم الحل."],["هوية علامتك","ألوان وخطوط وأسلوب يميّزك."],["محتوى صفحاتك","أفكار وخطة نشر لفيسبوك وانستغرام."]];
const $=s=>document.querySelector(s);
const el=(t,p={},...c)=>{const e=Object.assign(document.createElement(t),p);e.append(...c);return e};
let saved={};try{saved=JSON.parse(localStorage.cc||"{}")||{}}catch(e){}
let filter="الكل";
for(const [n,u] of Object.entries(LINKS)) if(u)$("#social").append(el("a",{className:"btn",href:u,target:"_blank",rel:"noopener",textContent:n}));
if(WHATSAPP)$("#social").append(el("a",{className:"btn",href:"https://wa.me/"+WHATSAPP,target:"_blank",rel:"noopener",textContent:"واتساب"}));

function toggle(key,label,onLabel){
 const b=el("button",{type:"button"});
 const paint=()=>{b.textContent=saved[key]?onLabel:label;b.setAttribute("aria-pressed",!!saved[key])};
 b.onclick=()=>{saved[key]=!saved[key];try{localStorage.cc=JSON.stringify(saved)}catch(e){}paint();draw()};
 paint();return b;
}
const cards=POSTS.map(([tag,q,twist,fix],i)=>{
 const ans=el("div",{className:"answer",hidden:true},el("strong",{textContent:twist}),el("p",{textContent:fix}));
 const show=el("button",{type:"button",className:"main",textContent:"اكشف المفاجأة"});
 show.onclick=()=>{ans.hidden=!ans.hidden;show.textContent=ans.hidden?"اكشف المفاجأة":"إخفاء"};
 const ask=el("button",{type:"button",textContent:"علّق"});
 ask.onclick=()=>{$("#msg").value="تعليق على «"+q+"»: ";location.hash="contact"};
 const c=el("article",{className:"card"},el("small",{textContent:tag}),el("h2",{textContent:q}),show,ans,el("div",{className:"row"},toggle("l"+i,"أعجبني","أعجبك"),toggle("s"+i,"حفظ","محفوظ"),ask));
 $("#feed").append(c);return {c,tag,i,text:q+twist+fix};
});
function draw(){
 let n=0;
 for(const p of cards){const ok=(filter=="الكل"||(filter=="المحفوظات"?saved["s"+p.i]:p.tag==filter))&&p.text.includes($("#q").value.trim());p.c.hidden=!ok;n+=ok}
 $("#none").hidden=n>0;
}
["الكل","تسويق","تصميم","توعية","المحفوظات"].forEach(f=>{
 const b=el("button",{textContent:f});b.setAttribute("aria-pressed",f==filter);
 b.onclick=()=>{filter=f;for(const x of $("#filters").children)x.setAttribute("aria-pressed",x==b);draw()};
 $("#filters").append(b);
});
$("#q").oninput=draw;
for(const [t,d] of SERVICES){
 const b=el("button",{className:"main",textContent:"اطلب الخدمة"});
 b.onclick=()=>{$("#type").value="طلب خدمة";$("#msg").value="أريد خدمة: "+t;location.hash="contact"};
 $("#services").append(el("article",{className:"card"},el("h2",{textContent:t}),el("p",{textContent:d}),b));
}
$("#form").onsubmit=e=>{
 e.preventDefault();
 const text=$("#type").value+" من "+$("#name").value+":\n"+$("#msg").value;
 $("#out").value=text;$("#ready").hidden=false;
 $("#send").href=WHATSAPP?"https://wa.me/"+WHATSAPP+"?text="+encodeURIComponent(text):"https://ig.me/m/craft_and_click_arcana_amplify";
};
$("#copy").onclick=async()=>{
 try{await navigator.clipboard.writeText($("#out").value);$("#status").textContent="تم النسخ. افتح المحادثة وألصق الرسالة."}
 catch(e){$("#out").select();$("#status").textContent="حدّدنا النص، انسخه يدويًا."}
};
const tabs={home:"الرئيسية",services:"الخدمات",contact:"تواصل"};
for(const k in tabs)$("nav").append(el("a",{className:"btn",href:"#"+k,textContent:tabs[k]}));
function route(){
 const h=tabs[location.hash.slice(1)]?location.hash.slice(1):"home";
 for(const k in tabs)$("#"+k).classList.toggle("on",k==h);
 for(const a of $("nav").children)a.hash=="#"+h?a.setAttribute("aria-current","page"):a.removeAttribute("aria-current");
 scrollTo(0,0);
}
onhashchange=()=>{$("#menu").close();route()};route();draw();
const keep=()=>{try{localStorage.cc=JSON.stringify(saved)}catch(e){}};
const D={"☰ القائمة":["☰ Menu","☰ Menu"],"تسجيل الدخول":["Connexion","Sign in"],"إغلاق":["Fermer","Close"],"القائمة":["Menu","Menu"],"الرئيسية":["Accueil","Home"],"الخدمات":["Services","Services"],"تواصل":["Contact","Contact"],"الفئات":["Catégories","Categories"],"الأدوات":["Outils","Tools"],"الأضواء":["Éclairage","Lights"],"فاتح":["Clair","Light"],"داكن":["Sombre","Dark"],"سطح المكتب":["Vue bureau","Desktop view"],"تبديل عرض سطح المكتب":["Changer de vue","Switch view"],"اللغات":["Langues","Languages"],"حسابي":["Mon profil","My profile"],"حفظ اسمي":["Enregistrer","Save my name"],"مسح اسمي":["Effacer","Clear my name"],"يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.":["Votre nom reste sur cet appareil, sans mot de passe.","Your name stays on this device, no password."],"اقترح سؤال البداية":["Proposer une accroche","Suggest a hook"],"نساعدك توصل لما تريد":["Nous vous aidons à atteindre vos objectifs","We help you get where you want"],"الكل":["Tout","All"],"تسويق":["Marketing","Marketing"],"تصميم":["Design","Design"],"توعية":["Sensibilisation","Awareness"],"المحفوظات":["Enregistrés","Saved"],"اكشف المفاجأة":["Voir la surprise","Reveal the twist"],"إخفاء":["Masquer","Hide"],"أعجبني":["J’aime","Like"],"أعجبك":["Aimé","Liked"],"حفظ":["Enregistrer","Save"],"محفوظ":["Enregistré","Saved"],"علّق":["Commenter","Comment"],"اطلب الخدمة":["Commander","Order"],"تصميم المنشورات":["Design de publications","Post design"],"صناعة الريلز":["Création de Reels","Reels production"],"هوية علامتك":["Identité de marque","Brand identity"],"محتوى صفحاتك":["Contenu de vos pages","Page content"],"أرسل استفسارك أو منشورك":["Envoyez votre message","Send your message"],"تجهيز الرسالة":["Préparer le message","Prepare message"],"استفسار":["Question","Question"],"طلب خدمة":["Demande de service","Service request"],"اقتراح منشور":["Idée de publication","Post idea"],"نسخ الرسالة":["Copier","Copy"],"فتح المحادثة":["Ouvrir la discussion","Open chat"]};
let lang=saved.lang??-1;
function tr(){
 const w=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT);let n;
 while(n=w.nextNode()){
  if(n.parentNode.closest("script"))continue;
  if(n.nodeValue!==n._t)n._o=n.nodeValue;
  n._t=D[n._o]?.[lang]??n._o;
  if(n.nodeValue!==n._t)n.nodeValue=n._t;
 }
 document.documentElement.dir=lang<0?"rtl":"ltr";
}
new MutationObserver(tr).observe(document.body,{subtree:true,childList:true,characterData:true});
document.querySelectorAll("[data-l]").forEach(b=>b.onclick=()=>{lang=saved.lang=+b.dataset.l;keep();tr()});
const theme=t=>{if(t)document.documentElement.dataset.theme=t};theme(saved.th);
document.querySelectorAll("[data-th]").forEach(b=>b.onclick=()=>{saved.th=b.dataset.th;keep();theme(saved.th)});
let desk=false;$("#desk").onclick=()=>{desk=!desk;$("meta[name=viewport]").content=desk?"width=1100":"width=device-width, initial-scale=1, viewport-fit=cover";$("#menu").close()};
[...$("#filters").children].forEach(f=>{const b=el("button",{type:"button",textContent:f.textContent});b.onclick=()=>{f.click();location.hash="home";$("#menu").close()};$("#cats").append(b)});
$("#open").onclick=()=>$("#menu").showModal();
$("#me").onclick=()=>{$("#menu").showModal();$("#acc").open=true};
const hello=()=>{$("#name").value=$("#user").value=saved.user||""};hello();
$("#login").onclick=()=>{saved.user=$("#user").value.trim();keep();hello();$("#menu").close()};
$("#logout").onclick=()=>{delete saved.user;keep();hello()};
$("#hook").onclick=()=>{const t=$("#topic").value.trim();$("#hookOut").hidden=!t;$("#hookOut").textContent="لماذا يتعب كثيرون في «"+t+"» دون نتيجة؟"};
$("#cap").oninput=()=>$("#count").textContent=$("#cap").value.length;
tr();
</script>
</body>
</html>
<!doctype html>
<html lang="ar" dir="rtl">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Craft and Click Arcana Amplify</title>
<meta name="claude:search" content="موقع عربي بأسلوب شبكة اجتماعية لعلامة Craft and Click Arcana Amplify. يعرض منشورات تثقيفية وخدمات تصميم وتسويق ونموذج استفسار.">
<link href="https://fonts.googleapis.com/css2?family=Reem+Kufi:wght@600&family=Tajawal:wght@400;700&display=swap" rel="stylesheet">
<style>
:root{color-scheme:light;--bg:#edf4f3;--card:#fff;--ink:#102f33;--mut:#527075;--a:#086a70;--on:#fff;--hi:#ff7a59;--line:#cfe0df}
@media(prefers-color-scheme:dark){:root:not([data-theme=light]){color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}}
:root[data-theme=dark]{color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}
:root{box-sizing:border-box;padding:env(safe-area-inset-top,0) 0 env(safe-area-inset-bottom,0)}
*{box-sizing:inherit;margin:0}
body{background:var(--bg);color:var(--ink);font:16px/1.7 Tajawal,Tahoma,sans-serif;padding-bottom:80px}
h1,h2,h3{font-family:"Reem Kufi",Tajawal,sans-serif;line-height:1.4}
.wrap{max-width:1000px;margin:auto;padding:14px;display:grid;gap:14px}
.card{background:var(--card);border:1px solid var(--line);border-radius:18px;padding:16px;display:grid;gap:10px}
.head{display:flex;gap:12px;align-items:center}
.logo{width:54px;height:54px;flex:none;border-radius:50%;background:var(--a);color:var(--on);display:grid;place-items:center;font:600 20px "Reem Kufi";border:3px solid var(--hi)}
button,.btn{font:700 15px Tajawal,sans-serif;min-height:44px;padding:8px 16px;border-radius:12px;border:1px solid var(--a);background:transparent;color:var(--a);cursor:pointer;text-decoration:none;display:inline-flex;align-items:center;justify-content:center}
.main,button[aria-pressed=true]{background:var(--a);color:var(--on)}
:focus-visible{outline:3px solid var(--hi)}
.row{display:flex;gap:8px;flex-wrap:wrap}
.row>*{flex:1}
nav{position:fixed;bottom:0;inset-inline:0;background:var(--card);border-top:1px solid var(--line);display:flex;gap:6px;padding:8px 8px calc(8px + env(safe-area-inset-bottom,0px));z-index:5}
nav a{flex:1;border:0}
nav a[aria-current]{background:var(--a);color:var(--on)}
.page{display:none;gap:14px;grid-template-columns:repeat(auto-fit,minmax(min(100%,300px),1fr));align-items:start}
.page.on{display:grid}
.wide{grid-column:1/-1}
input,textarea,select{font:inherit;width:100%;padding:10px;border-radius:12px;border:1px solid var(--line);background:var(--bg);color:var(--ink)}
.answer{background:var(--bg);border-inline-start:4px solid var(--hi);padding:10px;border-radius:8px}
small{color:var(--mut)}
[hidden]{display:none!important}
.top{display:flex;justify-content:space-between;gap:8px}
header.card{border-top:6px solid var(--hi)}
#filters button{border-radius:30px}
dialog{width:min(92vw,420px);max-height:90vh;margin:auto;padding:14px;border:1px solid var(--line);border-radius:18px;background:var(--card);color:var(--ink)}
dialog::backdrop{background:#0009}
details{border:1px solid var(--line);border-radius:12px;margin-top:8px}
summary{padding:11px 14px;font-weight:700;cursor:pointer}
details>div{display:grid;gap:8px;padding:0 12px 12px}
</style>
</head>
<body>
<div class="wrap">
<div class="top"><button type="button" id="open">☰ القائمة</button><button type="button" id="me">تسجيل الدخول</button></div>
<header class="card">
 <div class="head"><div class="logo">CC</div><div><h1 style="font-size:1.25rem" dir="ltr">Craft and Click Arcana Amplify</h1><p>نساعدك توصل لما تريد</p></div></div>
 <div class="row" id="social"></div>
</header>

<section class="page" id="home">
 <div class="wide row" id="filters"></div>
 <input class="wide" id="q" type="search" placeholder="ابحث في المنشورات" aria-label="ابحث في المنشورات">
 <div class="wide page on" id="feed"></div>
 <p class="wide" id="none" hidden>لا توجد منشورات مطابقة. جرّب كلمة أخرى أو اختر «الكل».</p>
</section>

<section class="page" id="services"></section>

<section class="page" id="contact">
 <form class="card wide" id="form">
  <h2>أرسل استفسارك أو منشورك</h2>
  <input id="name" required placeholder="اسمك" aria-label="اسمك">
  <select id="type" aria-label="نوع الرسالة"><option>استفسار</option><option>طلب خدمة</option><option>اقتراح منشور</option></select>
  <textarea id="msg" rows="4" required placeholder="اكتب رسالتك" aria-label="رسالتك"></textarea>
  <button class="main">تجهيز الرسالة</button>
  <div id="ready" class="answer" hidden>
   <p id="status">انسخ رسالتك ثم ألصقها في المحادثة.</p>
   <textarea id="out" rows="4" readonly aria-label="الرسالة الجاهزة"></textarea>
   <div class="row"><button type="button" id="copy">نسخ الرسالة</button><a class="btn main" id="send" target="_blank" rel="noopener">فتح المحادثة</a></div>
  </div>
 </form>
</section>
</div>
<nav></nav>
<dialog id="menu">
<form method="dialog"><button>إغلاق</button></form>
<details><summary>القائمة</summary><div><a class="btn" href="#home">الرئيسية</a><a class="btn" href="#services">الخدمات</a><a class="btn" href="#contact">تواصل</a></div></details>
<details><summary>الفئات</summary><div id="cats"></div></details>
<details><summary>الأدوات</summary><div><input id="topic" placeholder="موضوع منشورك" aria-label="موضوع منشورك"><button type="button" id="hook">اقترح سؤال البداية</button><p id="hookOut" class="answer" hidden></p><textarea id="cap" placeholder="ألصق نص المنشور لعدّ حروفه" aria-label="نص المنشور"></textarea><strong id="count">0</strong></div></details>
<details><summary>الأضواء</summary><div><button type="button" data-th="light">فاتح</button><button type="button" data-th="dark">داكن</button></div></details>
<details><summary>سطح المكتب</summary><div><button type="button" id="desk">تبديل عرض سطح المكتب</button></div></details>
<details><summary>اللغات</summary><div><button type="button" data-l="-1">العربية</button><button type="button" data-l="0">Français</button><button type="button" data-l="1">English</button></div></details>
<details id="acc"><summary>حسابي</summary><div><input id="user" placeholder="اسمك" aria-label="اسمك"><button type="button" id="login" class="main">حفظ اسمي</button><button type="button" id="logout">مسح اسمي</button><small>يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.</small></div></details>
</dialog>

<script>
/* ضع روابطك هنا. رقم واتساب بالصيغة الدولية بدون + */
const WHATSAPP="";
const LINKS={"انستغرام":"https://www.instagram.com/craft_and_click_arcana_amplify/","فيسبوك":"","تيكتوك":"","يوتيوب":"","X":""};
/* لإضافة منشور جديد: انسخ سطرًا وعدّله */
const POSTS=[
 ["تسويق","لماذا يمرّ الناس على منشورك دون توقف؟","المشكلة غالبًا ليست في التصميم بل في أول سطر.","ابدأ بسؤال يمسّ مشكلة حقيقية لجمهورك، ثم قدّم الحل."],
 ["تصميم","هل كثرة الألوان تجذب أكثر؟","العكس: كلما زادت الألوان ضاعت الرسالة.","اختر لونًا أساسيًا ولونًا للتنبيه، وكرّرهما في كل منشوراتك."],
 ["توعية","وصلك رابط يعدك بجائزة، ماذا تفعل؟","أخطر الروابط قد تأتي من حساب صديق مخترق.","لا تُدخل كلمة السر، تأكد من صاحب الحساب، وفعّل التحقق بخطوتين."]];
const SERVICES=[["تصميم المنشورات","منشورات وكاروسيل بهوية موحدة لعلامتك."],["صناعة الريلز","فيديو يبدأ بسؤال، ثم مفاجأة، ثم الحل."],["هوية علامتك","ألوان وخطوط وأسلوب يميّزك."],["محتوى صفحاتك","أفكار وخطة نشر لفيسبوك وانستغرام."]];
const $=s=>document.querySelector(s);
const el=(t,p={},...c)=>{const e=Object.assign(document.createElement(t),p);e.append(...c);return e};
let saved={};try{saved=JSON.parse(localStorage.cc||"{}")||{}}catch(e){}
let filter="الكل";
for(const [n,u] of Object.entries(LINKS)) if(u)$("#social").append(el("a",{className:"btn",href:u,target:"_blank",rel:"noopener",textContent:n}));
if(WHATSAPP)$("#social").append(el("a",{className:"btn",href:"https://wa.me/"+WHATSAPP,target:"_blank",rel:"noopener",textContent:"واتساب"}));

function toggle(key,label,onLabel){
 const b=el("button",{type:"button"});
 const paint=()=>{b.textContent=saved[key]?onLabel:label;b.setAttribute("aria-pressed",!!saved[key])};
 b.onclick=()=>{saved[key]=!saved[key];try{localStorage.cc=JSON.stringify(saved)}catch(e){}paint();draw()};
 paint();return b;
}
const cards=POSTS.map(([tag,q,twist,fix],i)=>{
 const ans=el("div",{className:"answer",hidden:true},el("strong",{textContent:twist}),el("p",{textContent:fix}));
 const show=el("button",{type:"button",className:"main",textContent:"اكشف المفاجأة"});
 show.onclick=()=>{ans.hidden=!ans.hidden;show.textContent=ans.hidden?"اكشف المفاجأة":"إخفاء"};
 const ask=el("button",{type:"button",textContent:"علّق"});
 ask.onclick=()=>{$("#msg").value="تعليق على «"+q+"»: ";location.hash="contact"};
 const c=el("article",{className:"card"},el("small",{textContent:tag}),el("h2",{textContent:q}),show,ans,el("div",{className:"row"},toggle("l"+i,"أعجبني","أعجبك"),toggle("s"+i,"حفظ","محفوظ"),ask));
 $("#feed").append(c);return {c,tag,i,text:q+twist+fix};
});
function draw(){
 let n=0;
 for(const p of cards){const ok=(filter=="الكل"||(filter=="المحفوظات"?saved["s"+p.i]:p.tag==filter))&&p.text.includes($("#q").value.trim());p.c.hidden=!ok;n+=ok}
 $("#none").hidden=n>0;
}
["الكل","تسويق","تصميم","توعية","المحفوظات"].forEach(f=>{
 const b=el("button",{textContent:f});b.setAttribute("aria-pressed",f==filter);
 b.onclick=()=>{filter=f;for(const x of $("#filters").children)x.setAttribute("aria-pressed",x==b);draw()};
 $("#filters").append(b);
});
$("#q").oninput=draw;
for(const [t,d] of SERVICES){
 const b=el("button",{className:"main",textContent:"اطلب الخدمة"});
 b.onclick=()=>{$("#type").value="طلب خدمة";$("#msg").value="أريد خدمة: "+t;location.hash="contact"};
 $("#services").append(el("article",{className:"card"},el("h2",{textContent:t}),el("p",{textContent:d}),b));
}
$("#form").onsubmit=e=>{
 e.preventDefault();
 const text=$("#type").value+" من "+$("#name").value+":\n"+$("#msg").value;
 $("#out").value=text;$("#ready").hidden=false;
 $("#send").href=WHATSAPP?"https://wa.me/"+WHATSAPP+"?text="+encodeURIComponent(text):"https://ig.me/m/craft_and_click_arcana_amplify";
};
$("#copy").onclick=async()=>{
 try{await navigator.clipboard.writeText($("#out").value);$("#status").textContent="تم النسخ. افتح المحادثة وألصق الرسالة."}
 catch(e){$("#out").select();$("#status").textContent="حدّدنا النص، انسخه يدويًا."}
};
const tabs={home:"الرئيسية",services:"الخدمات",contact:"تواصل"};
for(const k in tabs)$("nav").append(el("a",{className:"btn",href:"#"+k,textContent:tabs[k]}));
function route(){
 const h=tabs[location.hash.slice(1)]?location.hash.slice(1):"home";
 for(const k in tabs)$("#"+k).classList.toggle("on",k==h);
 for(const a of $("nav").children)a.hash=="#"+h?a.setAttribute("aria-current","page"):a.removeAttribute("aria-current");
 scrollTo(0,0);
}
onhashchange=()=>{$("#menu").close();route()};route();draw();
const keep=()=>{try{localStorage.cc=JSON.stringify(saved)}catch(e){}};
const D={"☰ القائمة":["☰ Menu","☰ Menu"],"تسجيل الدخول":["Connexion","Sign in"],"إغلاق":["Fermer","Close"],"القائمة":["Menu","Menu"],"الرئيسية":["Accueil","Home"],"الخدمات":["Services","Services"],"تواصل":["Contact","Contact"],"الفئات":["Catégories","Categories"],"الأدوات":["Outils","Tools"],"الأضواء":["Éclairage","Lights"],"فاتح":["Clair","Light"],"داكن":["Sombre","Dark"],"سطح المكتب":["Vue bureau","Desktop view"],"تبديل عرض سطح المكتب":["Changer de vue","Switch view"],"اللغات":["Langues","Languages"],"حسابي":["Mon profil","My profile"],"حفظ اسمي":["Enregistrer","Save my name"],"مسح اسمي":["Effacer","Clear my name"],"يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.":["Votre nom reste sur cet appareil, sans mot de passe.","Your name stays on this device, no password."],"اقترح سؤال البداية":["Proposer une accroche","Suggest a hook"],"نساعدك توصل لما تريد":["Nous vous aidons à atteindre vos objectifs","We help you get where you want"],"الكل":["Tout","All"],"تسويق":["Marketing","Marketing"],"تصميم":["Design","Design"],"توعية":["Sensibilisation","Awareness"],"المحفوظات":["Enregistrés","Saved"],"اكشف المفاجأة":["Voir la surprise","Reveal the twist"],"إخفاء":["Masquer","Hide"],"أعجبني":["J’aime","Like"],"أعجبك":["Aimé","Liked"],"حفظ":["Enregistrer","Save"],"محفوظ":["Enregistré","Saved"],"علّق":["Commenter","Comment"],"اطلب الخدمة":["Commander","Order"],"تصميم المنشورات":["Design de publications","Post design"],"صناعة الريلز":["Création de Reels","Reels production"],"هوية علامتك":["Identité de marque","Brand identity"],"محتوى صفحاتك":["Contenu de vos pages","Page content"],"أرسل استفسارك أو منشورك":["Envoyez votre message","Send your message"],"تجهيز الرسالة":["Préparer le message","Prepare message"],"استفسار":["Question","Question"],"طلب خدمة":["Demande de service","Service request"],"اقتراح منشور":["Idée de publication","Post idea"],"نسخ الرسالة":["Copier","Copy"],"فتح المحادثة":["Ouvrir la discussion","Open chat"]};
let lang=saved.lang??-1;
function tr(){
 const w=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT);let n;
 while(n=w.nextNode()){
  if(n.parentNode.closest("script"))continue;
  if(n.nodeValue!==n._t)n._o=n.nodeValue;
  n._t=D[n._o]?.[lang]??n._o;
  if(n.nodeValue!==n._t)n.nodeValue=n._t;
 }
 document.documentElement.dir=lang<0?"rtl":"ltr";
}
new MutationObserver(tr).observe(document.body,{subtree:true,childList:true,characterData:true});
document.querySelectorAll("[data-l]").forEach(b=>b.onclick=()=>{lang=saved.lang=+b.dataset.l;keep();tr()});
const theme=t=>{if(t)document.documentElement.dataset.theme=t};theme(saved.th);
document.querySelectorAll("[data-th]").forEach(b=>b.onclick=()=>{saved.th=b.dataset.th;keep();theme(saved.th)});
let desk=false;$("#desk").onclick=()=>{desk=!desk;$("meta[name=viewport]").content=desk?"width=1100":"width=device-width, initial-scale=1, viewport-fit=cover";$("#menu").close()};
[...$("#filters").children].forEach(f=>{const b=el("button",{type:"button",textContent:f.textContent});b.onclick=()=>{f.click();location.hash="home";$("#menu").close()};$("#cats").append(b)});
$("#open").onclick=()=>$("#menu").showModal();
$("#me").onclick=()=>{$("#menu").showModal();$("#acc").open=true};
const hello=()=>{$("#name").value=$("#user").value=saved.user||""};hello();
$("#login").onclick=()=>{saved.user=$("#user").value.trim();keep();hello();$("#menu").close()};
$("#logout").onclick=()=>{delete saved.user;keep();hello()};
$("#hook").onclick=()=>{const t=$("#topic").value.trim();$("#hookOut").hidden=!t;$("#hookOut").textContent="لماذا يتعب كثيرون في «"+t+"» دون نتيجة؟"};
$("#cap").oninput=()=>$("#count").textContent=$("#cap").value.length;
tr();
</script>
</body>
</html>
<!doctype html>
<html lang="ar" dir="rtl">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Craft and Click Arcana Amplify</title>
<meta name="claude:search" content="موقع عربي بأسلوب شبكة اجتماعية لعلامة Craft and Click Arcana Amplify. يعرض منشورات تثقيفية وخدمات تصميم وتسويق ونموذج استفسار.">
<link href="https://fonts.googleapis.com/css2?family=Reem+Kufi:wght@600&family=Tajawal:wght@400;700&display=swap" rel="stylesheet">
<style>
:root{color-scheme:light;--bg:#edf4f3;--card:#fff;--ink:#102f33;--mut:#527075;--a:#086a70;--on:#fff;--hi:#ff7a59;--line:#cfe0df}
@media(prefers-color-scheme:dark){:root:not([data-theme=light]){color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}}
:root[data-theme=dark]{color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}
:root{box-sizing:border-box;padding:env(safe-area-inset-top,0) 0 env(safe-area-inset-bottom,0)}
*{box-sizing:inherit;margin:0}
body{background:var(--bg);color:var(--ink);font:16px/1.7 Tajawal,Tahoma,sans-serif;padding-bottom:80px}
h1,h2,h3{font-family:"Reem Kufi",Tajawal,sans-serif;line-height:1.4}
.wrap{max-width:1000px;margin:auto;padding:14px;display:grid;gap:14px}
.card{background:var(--card);border:1px solid var(--line);border-radius:18px;padding:16px;display:grid;gap:10px}
.head{display:flex;gap:12px;align-items:center}
.logo{width:54px;height:54px;flex:none;border-radius:50%;background:var(--a);color:var(--on);display:grid;place-items:center;font:600 20px "Reem Kufi";border:3px solid var(--hi)}
button,.btn{font:700 15px Tajawal,sans-serif;min-height:44px;padding:8px 16px;border-radius:12px;border:1px solid var(--a);background:transparent;color:var(--a);cursor:pointer;text-decoration:none;display:inline-flex;align-items:center;justify-content:center}
.main,button[aria-pressed=true]{background:var(--a);color:var(--on)}
:focus-visible{outline:3px solid var(--hi)}
.row{display:flex;gap:8px;flex-wrap:wrap}
.row>*{flex:1}
nav{position:fixed;bottom:0;inset-inline:0;background:var(--card);border-top:1px solid var(--line);display:flex;gap:6px;padding:8px 8px calc(8px + env(safe-area-inset-bottom,0px));z-index:5}
nav a{flex:1;border:0}
nav a[aria-current]{background:var(--a);color:var(--on)}
.page{display:none;gap:14px;grid-template-columns:repeat(auto-fit,minmax(min(100%,300px),1fr));align-items:start}
.page.on{display:grid}
.wide{grid-column:1/-1}
input,textarea,select{font:inherit;width:100%;padding:10px;border-radius:12px;border:1px solid var(--line);background:var(--bg);color:var(--ink)}
.answer{background:var(--bg);border-inline-start:4px solid var(--hi);padding:10px;border-radius:8px}
small{color:var(--mut)}
[hidden]{display:none!important}
.top{display:flex;justify-content:space-between;gap:8px}
header.card{border-top:6px solid var(--hi)}
#filters button{border-radius:30px}
dialog{width:min(92vw,420px);max-height:90vh;margin:auto;padding:14px;border:1px solid var(--line);border-radius:18px;background:var(--card);color:var(--ink)}
dialog::backdrop{background:#0009}
details{border:1px solid var(--line);border-radius:12px;margin-top:8px}
summary{padding:11px 14px;font-weight:700;cursor:pointer}
details>div{display:grid;gap:8px;padding:0 12px 12px}
</style>
</head>
<body>
<div class="wrap">
<div class="top"><button type="button" id="open">☰ القائمة</button><button type="button" id="me">تسجيل الدخول</button></div>
<header class="card">
 <div class="head"><div class="logo">CC</div><div><h1 style="font-size:1.25rem" dir="ltr">Craft and Click Arcana Amplify</h1><p>نساعدك توصل لما تريد</p></div></div>
 <div class="row" id="social"></div>
</header>

<section class="page" id="home">
 <div class="wide row" id="filters"></div>
 <input class="wide" id="q" type="search" placeholder="ابحث في المنشورات" aria-label="ابحث في المنشورات">
 <div class="wide page on" id="feed"></div>
 <p class="wide" id="none" hidden>لا توجد منشورات مطابقة. جرّب كلمة أخرى أو اختر «الكل».</p>
</section>

<section class="page" id="services"></section>

<section class="page" id="contact">
 <form class="card wide" id="form">
  <h2>أرسل استفسارك أو منشورك</h2>
  <input id="name" required placeholder="اسمك" aria-label="اسمك">
  <select id="type" aria-label="نوع الرسالة"><option>استفسار</option><option>طلب خدمة</option><option>اقتراح منشور</option></select>
  <textarea id="msg" rows="4" required placeholder="اكتب رسالتك" aria-label="رسالتك"></textarea>
  <button class="main">تجهيز الرسالة</button>
  <div id="ready" class="answer" hidden>
   <p id="status">انسخ رسالتك ثم ألصقها في المحادثة.</p>
   <textarea id="out" rows="4" readonly aria-label="الرسالة الجاهزة"></textarea>
   <div class="row"><button type="button" id="copy">نسخ الرسالة</button><a class="btn main" id="send" target="_blank" rel="noopener">فتح المحادثة</a></div>
  </div>
 </form>
</section>
</div>
<nav></nav>
<dialog id="menu">
<form method="dialog"><button>إغلاق</button></form>
<details><summary>القائمة</summary><div><a class="btn" href="#home">الرئيسية</a><a class="btn" href="#services">الخدمات</a><a class="btn" href="#contact">تواصل</a></div></details>
<details><summary>الفئات</summary><div id="cats"></div></details>
<details><summary>الأدوات</summary><div><input id="topic" placeholder="موضوع منشورك" aria-label="موضوع منشورك"><button type="button" id="hook">اقترح سؤال البداية</button><p id="hookOut" class="answer" hidden></p><textarea id="cap" placeholder="ألصق نص المنشور لعدّ حروفه" aria-label="نص المنشور"></textarea><strong id="count">0</strong></div></details>
<details><summary>الأضواء</summary><div><button type="button" data-th="light">فاتح</button><button type="button" data-th="dark">داكن</button></div></details>
<details><summary>سطح المكتب</summary><div><button type="button" id="desk">تبديل عرض سطح المكتب</button></div></details>
<details><summary>اللغات</summary><div><button type="button" data-l="-1">العربية</button><button type="button" data-l="0">Français</button><button type="button" data-l="1">English</button></div></details>
<details id="acc"><summary>حسابي</summary><div><input id="user" placeholder="اسمك" aria-label="اسمك"><button type="button" id="login" class="main">حفظ اسمي</button><button type="button" id="logout">مسح اسمي</button><small>يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.</small></div></details>
</dialog>

<script>
/* ضع روابطك هنا. رقم واتساب بالصيغة الدولية بدون + */
const WHATSAPP="";
const LINKS={"انستغرام":"https://www.instagram.com/craft_and_click_arcana_amplify/","فيسبوك":"","تيكتوك":"","يوتيوب":"","X":""};
/* لإضافة منشور جديد: انسخ سطرًا وعدّله */
const POSTS=[
 ["تسويق","لماذا يمرّ الناس على منشورك دون توقف؟","المشكلة غالبًا ليست في التصميم بل في أول سطر.","ابدأ بسؤال يمسّ مشكلة حقيقية لجمهورك، ثم قدّم الحل."],
 ["تصميم","هل كثرة الألوان تجذب أكثر؟","العكس: كلما زادت الألوان ضاعت الرسالة.","اختر لونًا أساسيًا ولونًا للتنبيه، وكرّرهما في كل منشوراتك."],
 ["توعية","وصلك رابط يعدك بجائزة، ماذا تفعل؟","أخطر الروابط قد تأتي من حساب صديق مخترق.","لا تُدخل كلمة السر، تأكد من صاحب الحساب، وفعّل التحقق بخطوتين."]];
const SERVICES=[["تصميم المنشورات","منشورات وكاروسيل بهوية موحدة لعلامتك."],["صناعة الريلز","فيديو يبدأ بسؤال، ثم مفاجأة، ثم الحل."],["هوية علامتك","ألوان وخطوط وأسلوب يميّزك."],["محتوى صفحاتك","أفكار وخطة نشر لفيسبوك وانستغرام."]];
const $=s=>document.querySelector(s);
const el=(t,p={},...c)=>{const e=Object.assign(document.createElement(t),p);e.append(...c);return e};
let saved={};try{saved=JSON.parse(localStorage.cc||"{}")||{}}catch(e){}
let filter="الكل";
for(const [n,u] of Object.entries(LINKS)) if(u)$("#social").append(el("a",{className:"btn",href:u,target:"_blank",rel:"noopener",textContent:n}));
if(WHATSAPP)$("#social").append(el("a",{className:"btn",href:"https://wa.me/"+WHATSAPP,target:"_blank",rel:"noopener",textContent:"واتساب"}));

function toggle(key,label,onLabel){
 const b=el("button",{type:"button"});
 const paint=()=>{b.textContent=saved[key]?onLabel:label;b.setAttribute("aria-pressed",!!saved[key])};
 b.onclick=()=>{saved[key]=!saved[key];try{localStorage.cc=JSON.stringify(saved)}catch(e){}paint();draw()};
 paint();return b;
}
const cards=POSTS.map(([tag,q,twist,fix],i)=>{
 const ans=el("div",{className:"answer",hidden:true},el("strong",{textContent:twist}),el("p",{textContent:fix}));
 const show=el("button",{type:"button",className:"main",textContent:"اكشف المفاجأة"});
 show.onclick=()=>{ans.hidden=!ans.hidden;show.textContent=ans.hidden?"اكشف المفاجأة":"إخفاء"};
 const ask=el("button",{type:"button",textContent:"علّق"});
 ask.onclick=()=>{$("#msg").value="تعليق على «"+q+"»: ";location.hash="contact"};
 const c=el("article",{className:"card"},el("small",{textContent:tag}),el("h2",{textContent:q}),show,ans,el("div",{className:"row"},toggle("l"+i,"أعجبني","أعجبك"),toggle("s"+i,"حفظ","محفوظ"),ask));
 $("#feed").append(c);return {c,tag,i,text:q+twist+fix};
});
function draw(){
 let n=0;
 for(const p of cards){const ok=(filter=="الكل"||(filter=="المحفوظات"?saved["s"+p.i]:p.tag==filter))&&p.text.includes($("#q").value.trim());p.c.hidden=!ok;n+=ok}
 $("#none").hidden=n>0;
}
["الكل","تسويق","تصميم","توعية","المحفوظات"].forEach(f=>{
 const b=el("button",{textContent:f});b.setAttribute("aria-pressed",f==filter);
 b.onclick=()=>{filter=f;for(const x of $("#filters").children)x.setAttribute("aria-pressed",x==b);draw()};
 $("#filters").append(b);
});
$("#q").oninput=draw;
for(const [t,d] of SERVICES){
 const b=el("button",{className:"main",textContent:"اطلب الخدمة"});
 b.onclick=()=>{$("#type").value="طلب خدمة";$("#msg").value="أريد خدمة: "+t;location.hash="contact"};
 $("#services").append(el("article",{className:"card"},el("h2",{textContent:t}),el("p",{textContent:d}),b));
}
$("#form").onsubmit=e=>{
 e.preventDefault();
 const text=$("#type").value+" من "+$("#name").value+":\n"+$("#msg").value;
 $("#out").value=text;$("#ready").hidden=false;
 $("#send").href=WHATSAPP?"https://wa.me/"+WHATSAPP+"?text="+encodeURIComponent(text):"https://ig.me/m/craft_and_click_arcana_amplify";
};
$("#copy").onclick=async()=>{
 try{await navigator.clipboard.writeText($("#out").value);$("#status").textContent="تم النسخ. افتح المحادثة وألصق الرسالة."}
 catch(e){$("#out").select();$("#status").textContent="حدّدنا النص، انسخه يدويًا."}
};
const tabs={home:"الرئيسية",services:"الخدمات",contact:"تواصل"};
for(const k in tabs)$("nav").append(el("a",{className:"btn",href:"#"+k,textContent:tabs[k]}));
function route(){
 const h=tabs[location.hash.slice(1)]?location.hash.slice(1):"home";
 for(const k in tabs)$("#"+k).classList.toggle("on",k==h);
 for(const a of $("nav").children)a.hash=="#"+h?a.setAttribute("aria-current","page"):a.removeAttribute("aria-current");
 scrollTo(0,0);
}
onhashchange=()=>{$("#menu").close();route()};route();draw();
const keep=()=>{try{localStorage.cc=JSON.stringify(saved)}catch(e){}};
const D={"☰ القائمة":["☰ Menu","☰ Menu"],"تسجيل الدخول":["Connexion","Sign in"],"إغلاق":["Fermer","Close"],"القائمة":["Menu","Menu"],"الرئيسية":["Accueil","Home"],"الخدمات":["Services","Services"],"تواصل":["Contact","Contact"],"الفئات":["Catégories","Categories"],"الأدوات":["Outils","Tools"],"الأضواء":["Éclairage","Lights"],"فاتح":["Clair","Light"],"داكن":["Sombre","Dark"],"سطح المكتب":["Vue bureau","Desktop view"],"تبديل عرض سطح المكتب":["Changer de vue","Switch view"],"اللغات":["Langues","Languages"],"حسابي":["Mon profil","My profile"],"حفظ اسمي":["Enregistrer","Save my name"],"مسح اسمي":["Effacer","Clear my name"],"يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.":["Votre nom reste sur cet appareil, sans mot de passe.","Your name stays on this device, no password."],"اقترح سؤال البداية":["Proposer une accroche","Suggest a hook"],"نساعدك توصل لما تريد":["Nous vous aidons à atteindre vos objectifs","We help you get where you want"],"الكل":["Tout","All"],"تسويق":["Marketing","Marketing"],"تصميم":["Design","Design"],"توعية":["Sensibilisation","Awareness"],"المحفوظات":["Enregistrés","Saved"],"اكشف المفاجأة":["Voir la surprise","Reveal the twist"],"إخفاء":["Masquer","Hide"],"أعجبني":["J’aime","Like"],"أعجبك":["Aimé","Liked"],"حفظ":["Enregistrer","Save"],"محفوظ":["Enregistré","Saved"],"علّق":["Commenter","Comment"],"اطلب الخدمة":["Commander","Order"],"تصميم المنشورات":["Design de publications","Post design"],"صناعة الريلز":["Création de Reels","Reels production"],"هوية علامتك":["Identité de marque","Brand identity"],"محتوى صفحاتك":["Contenu de vos pages","Page content"],"أرسل استفسارك أو منشورك":["Envoyez votre message","Send your message"],"تجهيز الرسالة":["Préparer le message","Prepare message"],"استفسار":["Question","Question"],"طلب خدمة":["Demande de service","Service request"],"اقتراح منشور":["Idée de publication","Post idea"],"نسخ الرسالة":["Copier","Copy"],"فتح المحادثة":["Ouvrir la discussion","Open chat"]};
let lang=saved.lang??-1;
function tr(){
 const w=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT);let n;
 while(n=w.nextNode()){
  if(n.parentNode.closest("script"))continue;
  if(n.nodeValue!==n._t)n._o=n.nodeValue;
  n._t=D[n._o]?.[lang]??n._o;
  if(n.nodeValue!==n._t)n.nodeValue=n._t;
 }
 document.documentElement.dir=lang<0?"rtl":"ltr";
}
new MutationObserver(tr).observe(document.body,{subtree:true,childList:true,characterData:true});
document.querySelectorAll("[data-l]").forEach(b=>b.onclick=()=>{lang=saved.lang=+b.dataset.l;keep();tr()});
const theme=t=>{if(t)document.documentElement.dataset.theme=t};theme(saved.th);
document.querySelectorAll("[data-th]").forEach(b=>b.onclick=()=>{saved.th=b.dataset.th;keep();theme(saved.th)});
let desk=false;$("#desk").onclick=()=>{desk=!desk;$("meta[name=viewport]").content=desk?"width=1100":"width=device-width, initial-scale=1, viewport-fit=cover";$("#menu").close()};
[...$("#filters").children].forEach(f=>{const b=el("button",{type:"button",textContent:f.textContent});b.onclick=()=>{f.click();location.hash="home";$("#menu").close()};$("#cats").append(b)});
$("#open").onclick=()=>$("#menu").showModal();
$("#me").onclick=()=>{$("#menu").showModal();$("#acc").open=true};
const hello=()=>{$("#name").value=$("#user").value=saved.user||""};hello();
$("#login").onclick=()=>{saved.user=$("#user").value.trim();keep();hello();$("#menu").close()};
$("#logout").onclick=()=>{delete saved.user;keep();hello()};
$("#hook").onclick=()=>{const t=$("#topic").value.trim();$("#hookOut").hidden=!t;$("#hookOut").textContent="لماذا يتعب كثيرون في «"+t+"» دون نتيجة؟"};
$("#cap").oninput=()=>$("#count").textContent=$("#cap").value.length;
tr();
</script>
</body>
</html>
<!doctype html>
<html lang="ar" dir="rtl">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Craft and Click Arcana Amplify</title>
<meta name="claude:search" content="موقع عربي بأسلوب شبكة اجتماعية لعلامة Craft and Click Arcana Amplify. يعرض منشورات تثقيفية وخدمات تصميم وتسويق ونموذج استفسار.">
<link href="https://fonts.googleapis.com/css2?family=Reem+Kufi:wght@600&family=Tajawal:wght@400;700&display=swap" rel="stylesheet">
<style>
:root{color-scheme:light;--bg:#edf4f3;--card:#fff;--ink:#102f33;--mut:#527075;--a:#086a70;--on:#fff;--hi:#ff7a59;--line:#cfe0df}
@media(prefers-color-scheme:dark){:root:not([data-theme=light]){color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}}
:root[data-theme=dark]{color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}
:root{box-sizing:border-box;padding:env(safe-area-inset-top,0) 0 env(safe-area-inset-bottom,0)}
*{box-sizing:inherit;margin:0}
body{background:var(--bg);color:var(--ink);font:16px/1.7 Tajawal,Tahoma,sans-serif;padding-bottom:80px}
h1,h2,h3{font-family:"Reem Kufi",Tajawal,sans-serif;line-height:1.4}
.wrap{max-width:1000px;margin:auto;padding:14px;display:grid;gap:14px}
.card{background:var(--card);border:1px solid var(--line);border-radius:18px;padding:16px;display:grid;gap:10px}
.head{display:flex;gap:12px;align-items:center}
.logo{width:54px;height:54px;flex:none;border-radius:50%;background:var(--a);color:var(--on);display:grid;place-items:center;font:600 20px "Reem Kufi";border:3px solid var(--hi)}
button,.btn{font:700 15px Tajawal,sans-serif;min-height:44px;padding:8px 16px;border-radius:12px;border:1px solid var(--a);background:transparent;color:var(--a);cursor:pointer;text-decoration:none;display:inline-flex;align-items:center;justify-content:center}
.main,button[aria-pressed=true]{background:var(--a);color:var(--on)}
:focus-visible{outline:3px solid var(--hi)}
.row{display:flex;gap:8px;flex-wrap:wrap}
.row>*{flex:1}
nav{position:fixed;bottom:0;inset-inline:0;background:var(--card);border-top:1px solid var(--line);display:flex;gap:6px;padding:8px 8px calc(8px + env(safe-area-inset-bottom,0px));z-index:5}
nav a{flex:1;border:0}
nav a[aria-current]{background:var(--a);color:var(--on)}
.page{display:none;gap:14px;grid-template-columns:repeat(auto-fit,minmax(min(100%,300px),1fr));align-items:start}
.page.on{display:grid}
.wide{grid-column:1/-1}
input,textarea,select{font:inherit;width:100%;padding:10px;border-radius:12px;border:1px solid var(--line);background:var(--bg);color:var(--ink)}
.answer{background:var(--bg);border-inline-start:4px solid var(--hi);padding:10px;border-radius:8px}
small{color:var(--mut)}
[hidden]{display:none!important}
.top{display:flex;justify-content:space-between;gap:8px}
header.card{border-top:6px solid var(--hi)}
#filters button{border-radius:30px}
dialog{width:min(92vw,420px);max-height:90vh;margin:auto;padding:14px;border:1px solid var(--line);border-radius:18px;background:var(--card);color:var(--ink)}
dialog::backdrop{background:#0009}
details{border:1px solid var(--line);border-radius:12px;margin-top:8px}
summary{padding:11px 14px;font-weight:700;cursor:pointer}
details>div{display:grid;gap:8px;padding:0 12px 12px}
</style>
</head>
<body>
<div class="wrap">
<div class="top"><button type="button" id="open">☰ القائمة</button><button type="button" id="me">تسجيل الدخول</button></div>
<header class="card">
 <div class="head"><div class="logo">CC</div><div><h1 style="font-size:1.25rem" dir="ltr">Craft and Click Arcana Amplify</h1><p>نساعدك توصل لما تريد</p></div></div>
 <div class="row" id="social"></div>
</header>

<section class="page" id="home">
 <div class="wide row" id="filters"></div>
 <input class="wide" id="q" type="search" placeholder="ابحث في المنشورات" aria-label="ابحث في المنشورات">
 <div class="wide page on" id="feed"></div>
 <p class="wide" id="none" hidden>لا توجد منشورات مطابقة. جرّب كلمة أخرى أو اختر «الكل».</p>
</section>

<section class="page" id="services"></section>

<section class="page" id="contact">
 <form class="card wide" id="form">
  <h2>أرسل استفسارك أو منشورك</h2>
  <input id="name" required placeholder="اسمك" aria-label="اسمك">
  <select id="type" aria-label="نوع الرسالة"><option>استفسار</option><option>طلب خدمة</option><option>اقتراح منشور</option></select>
  <textarea id="msg" rows="4" required placeholder="اكتب رسالتك" aria-label="رسالتك"></textarea>
  <button class="main">تجهيز الرسالة</button>
  <div id="ready" class="answer" hidden>
   <p id="status">انسخ رسالتك ثم ألصقها في المحادثة.</p>
   <textarea id="out" rows="4" readonly aria-label="الرسالة الجاهزة"></textarea>
   <div class="row"><button type="button" id="copy">نسخ الرسالة</button><a class="btn main" id="send" target="_blank" rel="noopener">فتح المحادثة</a></div>
  </div>
 </form>
</section>
</div>
<nav></nav>
<dialog id="menu">
<form method="dialog"><button>إغلاق</button></form>
<details><summary>القائمة</summary><div><a class="btn" href="#home">الرئيسية</a><a class="btn" href="#services">الخدمات</a><a class="btn" href="#contact">تواصل</a></div></details>
<details><summary>الفئات</summary><div id="cats"></div></details>
<details><summary>الأدوات</summary><div><input id="topic" placeholder="موضوع منشورك" aria-label="موضوع منشورك"><button type="button" id="hook">اقترح سؤال البداية</button><p id="hookOut" class="answer" hidden></p><textarea id="cap" placeholder="ألصق نص المنشور لعدّ حروفه" aria-label="نص المنشور"></textarea><strong id="count">0</strong></div></details>
<details><summary>الأضواء</summary><div><button type="button" data-th="light">فاتح</button><button type="button" data-th="dark">داكن</button></div></details>
<details><summary>سطح المكتب</summary><div><button type="button" id="desk">تبديل عرض سطح المكتب</button></div></details>
<details><summary>اللغات</summary><div><button type="button" data-l="-1">العربية</button><button type="button" data-l="0">Français</button><button type="button" data-l="1">English</button></div></details>
<details id="acc"><summary>حسابي</summary><div><input id="user" placeholder="اسمك" aria-label="اسمك"><button type="button" id="login" class="main">حفظ اسمي</button><button type="button" id="logout">مسح اسمي</button><small>يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.</small></div></details>
</dialog>

<script>
/* ضع روابطك هنا. رقم واتساب بالصيغة الدولية بدون + */
const WHATSAPP="";
const LINKS={"انستغرام":"https://www.instagram.com/craft_and_click_arcana_amplify/","فيسبوك":"","تيكتوك":"","يوتيوب":"","X":""};
/* لإضافة منشور جديد: انسخ سطرًا وعدّله */
const POSTS=[
 ["تسويق","لماذا يمرّ الناس على منشورك دون توقف؟","المشكلة غالبًا ليست في التصميم بل في أول سطر.","ابدأ بسؤال يمسّ مشكلة حقيقية لجمهورك، ثم قدّم الحل."],
 ["تصميم","هل كثرة الألوان تجذب أكثر؟","العكس: كلما زادت الألوان ضاعت الرسالة.","اختر لونًا أساسيًا ولونًا للتنبيه، وكرّرهما في كل منشوراتك."],
 ["توعية","وصلك رابط يعدك بجائزة، ماذا تفعل؟","أخطر الروابط قد تأتي من حساب صديق مخترق.","لا تُدخل كلمة السر، تأكد من صاحب الحساب، وفعّل التحقق بخطوتين."]];
const SERVICES=[["تصميم المنشورات","منشورات وكاروسيل بهوية موحدة لعلامتك."],["صناعة الريلز","فيديو يبدأ بسؤال، ثم مفاجأة، ثم الحل."],["هوية علامتك","ألوان وخطوط وأسلوب يميّزك."],["محتوى صفحاتك","أفكار وخطة نشر لفيسبوك وانستغرام."]];
const $=s=>document.querySelector(s);
const el=(t,p={},...c)=>{const e=Object.assign(document.createElement(t),p);e.append(...c);return e};
let saved={};try{saved=JSON.parse(localStorage.cc||"{}")||{}}catch(e){}
let filter="الكل";
for(const [n,u] of Object.entries(LINKS)) if(u)$("#social").append(el("a",{className:"btn",href:u,target:"_blank",rel:"noopener",textContent:n}));
if(WHATSAPP)$("#social").append(el("a",{className:"btn",href:"https://wa.me/"+WHATSAPP,target:"_blank",rel:"noopener",textContent:"واتساب"}));

function toggle(key,label,onLabel){
 const b=el("button",{type:"button"});
 const paint=()=>{b.textContent=saved[key]?onLabel:label;b.setAttribute("aria-pressed",!!saved[key])};
 b.onclick=()=>{saved[key]=!saved[key];try{localStorage.cc=JSON.stringify(saved)}catch(e){}paint();draw()};
 paint();return b;
}
const cards=POSTS.map(([tag,q,twist,fix],i)=>{
 const ans=el("div",{className:"answer",hidden:true},el("strong",{textContent:twist}),el("p",{textContent:fix}));
 const show=el("button",{type:"button",className:"main",textContent:"اكشف المفاجأة"});
 show.onclick=()=>{ans.hidden=!ans.hidden;show.textContent=ans.hidden?"اكشف المفاجأة":"إخفاء"};
 const ask=el("button",{type:"button",textContent:"علّق"});
 ask.onclick=()=>{$("#msg").value="تعليق على «"+q+"»: ";location.hash="contact"};
 const c=el("article",{className:"card"},el("small",{textContent:tag}),el("h2",{textContent:q}),show,ans,el("div",{className:"row"},toggle("l"+i,"أعجبني","أعجبك"),toggle("s"+i,"حفظ","محفوظ"),ask));
 $("#feed").append(c);return {c,tag,i,text:q+twist+fix};
});
function draw(){
 let n=0;
 for(const p of cards){const ok=(filter=="الكل"||(filter=="المحفوظات"?saved["s"+p.i]:p.tag==filter))&&p.text.includes($("#q").value.trim());p.c.hidden=!ok;n+=ok}
 $("#none").hidden=n>0;
}
["الكل","تسويق","تصميم","توعية","المحفوظات"].forEach(f=>{
 const b=el("button",{textContent:f});b.setAttribute("aria-pressed",f==filter);
 b.onclick=()=>{filter=f;for(const x of $("#filters").children)x.setAttribute("aria-pressed",x==b);draw()};
 $("#filters").append(b);
});
$("#q").oninput=draw;
for(const [t,d] of SERVICES){
 const b=el("button",{className:"main",textContent:"اطلب الخدمة"});
 b.onclick=()=>{$("#type").value="طلب خدمة";$("#msg").value="أريد خدمة: "+t;location.hash="contact"};
 $("#services").append(el("article",{className:"card"},el("h2",{textContent:t}),el("p",{textContent:d}),b));
}
$("#form").onsubmit=e=>{
 e.preventDefault();
 const text=$("#type").value+" من "+$("#name").value+":\n"+$("#msg").value;
 $("#out").value=text;$("#ready").hidden=false;
 $("#send").href=WHATSAPP?"https://wa.me/"+WHATSAPP+"?text="+encodeURIComponent(text):"https://ig.me/m/craft_and_click_arcana_amplify";
};
$("#copy").onclick=async()=>{
 try{await navigator.clipboard.writeText($("#out").value);$("#status").textContent="تم النسخ. افتح المحادثة وألصق الرسالة."}
 catch(e){$("#out").select();$("#status").textContent="حدّدنا النص، انسخه يدويًا."}
};
const tabs={home:"الرئيسية",services:"الخدمات",contact:"تواصل"};
for(const k in tabs)$("nav").append(el("a",{className:"btn",href:"#"+k,textContent:tabs[k]}));
function route(){
 const h=tabs[location.hash.slice(1)]?location.hash.slice(1):"home";
 for(const k in tabs)$("#"+k).classList.toggle("on",k==h);
 for(const a of $("nav").children)a.hash=="#"+h?a.setAttribute("aria-current","page"):a.removeAttribute("aria-current");
 scrollTo(0,0);
}
onhashchange=()=>{$("#menu").close();route()};route();draw();
const keep=()=>{try{localStorage.cc=JSON.stringify(saved)}catch(e){}};
const D={"☰ القائمة":["☰ Menu","☰ Menu"],"تسجيل الدخول":["Connexion","Sign in"],"إغلاق":["Fermer","Close"],"القائمة":["Menu","Menu"],"الرئيسية":["Accueil","Home"],"الخدمات":["Services","Services"],"تواصل":["Contact","Contact"],"الفئات":["Catégories","Categories"],"الأدوات":["Outils","Tools"],"الأضواء":["Éclairage","Lights"],"فاتح":["Clair","Light"],"داكن":["Sombre","Dark"],"سطح المكتب":["Vue bureau","Desktop view"],"تبديل عرض سطح المكتب":["Changer de vue","Switch view"],"اللغات":["Langues","Languages"],"حسابي":["Mon profil","My profile"],"حفظ اسمي":["Enregistrer","Save my name"],"مسح اسمي":["Effacer","Clear my name"],"يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.":["Votre nom reste sur cet appareil, sans mot de passe.","Your name stays on this device, no password."],"اقترح سؤال البداية":["Proposer une accroche","Suggest a hook"],"نساعدك توصل لما تريد":["Nous vous aidons à atteindre vos objectifs","We help you get where you want"],"الكل":["Tout","All"],"تسويق":["Marketing","Marketing"],"تصميم":["Design","Design"],"توعية":["Sensibilisation","Awareness"],"المحفوظات":["Enregistrés","Saved"],"اكشف المفاجأة":["Voir la surprise","Reveal the twist"],"إخفاء":["Masquer","Hide"],"أعجبني":["J’aime","Like"],"أعجبك":["Aimé","Liked"],"حفظ":["Enregistrer","Save"],"محفوظ":["Enregistré","Saved"],"علّق":["Commenter","Comment"],"اطلب الخدمة":["Commander","Order"],"تصميم المنشورات":["Design de publications","Post design"],"صناعة الريلز":["Création de Reels","Reels production"],"هوية علامتك":["Identité de marque","Brand identity"],"محتوى صفحاتك":["Contenu de vos pages","Page content"],"أرسل استفسارك أو منشورك":["Envoyez votre message","Send your message"],"تجهيز الرسالة":["Préparer le message","Prepare message"],"استفسار":["Question","Question"],"طلب خدمة":["Demande de service","Service request"],"اقتراح منشور":["Idée de publication","Post idea"],"نسخ الرسالة":["Copier","Copy"],"فتح المحادثة":["Ouvrir la discussion","Open chat"]};
let lang=saved.lang??-1;
function tr(){
 const w=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT);let n;
 while(n=w.nextNode()){
  if(n.parentNode.closest("script"))continue;
  if(n.nodeValue!==n._t)n._o=n.nodeValue;
  n._t=D[n._o]?.[lang]??n._o;
  if(n.nodeValue!==n._t)n.nodeValue=n._t;
 }
 document.documentElement.dir=lang<0?"rtl":"ltr";
}
new MutationObserver(tr).observe(document.body,{subtree:true,childList:true,characterData:true});
document.querySelectorAll("[data-l]").forEach(b=>b.onclick=()=>{lang=saved.lang=+b.dataset.l;keep();tr()});
const theme=t=>{if(t)document.documentElement.dataset.theme=t};theme(saved.th);
document.querySelectorAll("[data-th]").forEach(b=>b.onclick=()=>{saved.th=b.dataset.th;keep();theme(saved.th)});
let desk=false;$("#desk").onclick=()=>{desk=!desk;$("meta[name=viewport]").content=desk?"width=1100":"width=device-width, initial-scale=1, viewport-fit=cover";$("#menu").close()};
[...$("#filters").children].forEach(f=>{const b=el("button",{type:"button",textContent:f.textContent});b.onclick=()=>{f.click();location.hash="home";$("#menu").close()};$("#cats").append(b)});
$("#open").onclick=()=>$("#menu").showModal();
$("#me").onclick=()=>{$("#menu").showModal();$("#acc").open=true};
const hello=()=>{$("#name").value=$("#user").value=saved.user||""};hello();
$("#login").onclick=()=>{saved.user=$("#user").value.trim();keep();hello();$("#menu").close()};
$("#logout").onclick=()=>{delete saved.user;keep();hello()};
$("#hook").onclick=()=>{const t=$("#topic").value.trim();$("#hookOut").hidden=!t;$("#hookOut").textContent="لماذا يتعب كثيرون في «"+t+"» دون نتيجة؟"};
$("#cap").oninput=()=>$("#count").textContent=$("#cap").value.length;
tr();
</script>
</body>
</html>
<!doctype html>
<html lang="ar" dir="rtl">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Craft and Click Arcana Amplify</title>
<meta name="claude:search" content="موقع عربي بأسلوب شبكة اجتماعية لعلامة Craft and Click Arcana Amplify. يعرض منشورات تثقيفية وخدمات تصميم وتسويق ونموذج استفسار.">
<link href="https://fonts.googleapis.com/css2?family=Reem+Kufi:wght@600&family=Tajawal:wght@400;700&display=swap" rel="stylesheet">
<style>
:root{color-scheme:light;--bg:#edf4f3;--card:#fff;--ink:#102f33;--mut:#527075;--a:#086a70;--on:#fff;--hi:#ff7a59;--line:#cfe0df}
@media(prefers-color-scheme:dark){:root:not([data-theme=light]){color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}}
:root[data-theme=dark]{color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}
:root{box-sizing:border-box;padding:env(safe-area-inset-top,0) 0 env(safe-area-inset-bottom,0)}
*{box-sizing:inherit;margin:0}
body{background:var(--bg);color:var(--ink);font:16px/1.7 Tajawal,Tahoma,sans-serif;padding-bottom:80px}
h1,h2,h3{font-family:"Reem Kufi",Tajawal,sans-serif;line-height:1.4}
.wrap{max-width:1000px;margin:auto;padding:14px;display:grid;gap:14px}
.card{background:var(--card);border:1px solid var(--line);border-radius:18px;padding:16px;display:grid;gap:10px}
.head{display:flex;gap:12px;align-items:center}
.logo{width:54px;height:54px;flex:none;border-radius:50%;background:var(--a);color:var(--on);display:grid;place-items:center;font:600 20px "Reem Kufi";border:3px solid var(--hi)}
button,.btn{font:700 15px Tajawal,sans-serif;min-height:44px;padding:8px 16px;border-radius:12px;border:1px solid var(--a);background:transparent;color:var(--a);cursor:pointer;text-decoration:none;display:inline-flex;align-items:center;justify-content:center}
.main,button[aria-pressed=true]{background:var(--a);color:var(--on)}
:focus-visible{outline:3px solid var(--hi)}
.row{display:flex;gap:8px;flex-wrap:wrap}
.row>*{flex:1}
nav{position:fixed;bottom:0;inset-inline:0;background:var(--card);border-top:1px solid var(--line);display:flex;gap:6px;padding:8px 8px calc(8px + env(safe-area-inset-bottom,0px));z-index:5}
nav a{flex:1;border:0}
nav a[aria-current]{background:var(--a);color:var(--on)}
.page{display:none;gap:14px;grid-template-columns:repeat(auto-fit,minmax(min(100%,300px),1fr));align-items:start}
.page.on{display:grid}
.wide{grid-column:1/-1}
input,textarea,select{font:inherit;width:100%;padding:10px;border-radius:12px;border:1px solid var(--line);background:var(--bg);color:var(--ink)}
.answer{background:var(--bg);border-inline-start:4px solid var(--hi);padding:10px;border-radius:8px}
small{color:var(--mut)}
[hidden]{display:none!important}
.top{display:flex;justify-content:space-between;gap:8px}
header.card{border-top:6px solid var(--hi)}
#filters button{border-radius:30px}
dialog{width:min(92vw,420px);max-height:90vh;margin:auto;padding:14px;border:1px solid var(--line);border-radius:18px;background:var(--card);color:var(--ink)}
dialog::backdrop{background:#0009}
details{border:1px solid var(--line);border-radius:12px;margin-top:8px}
summary{padding:11px 14px;font-weight:700;cursor:pointer}
details>div{display:grid;gap:8px;padding:0 12px 12px}
</style>
</head>
<body>
<div class="wrap">
<div class="top"><button type="button" id="open">☰ القائمة</button><button type="button" id="me">تسجيل الدخول</button></div>
<header class="card">
 <div class="head"><div class="logo">CC</div><div><h1 style="font-size:1.25rem" dir="ltr">Craft and Click Arcana Amplify</h1><p>نساعدك توصل لما تريد</p></div></div>
 <div class="row" id="social"></div>
</header>

<section class="page" id="home">
 <div class="wide row" id="filters"></div>
 <input class="wide" id="q" type="search" placeholder="ابحث في المنشورات" aria-label="ابحث في المنشورات">
 <div class="wide page on" id="feed"></div>
 <p class="wide" id="none" hidden>لا توجد منشورات مطابقة. جرّب كلمة أخرى أو اختر «الكل».</p>
</section>

<section class="page" id="services"></section>

<section class="page" id="contact">
 <form class="card wide" id="form">
  <h2>أرسل استفسارك أو منشورك</h2>
  <input id="name" required placeholder="اسمك" aria-label="اسمك">
  <select id="type" aria-label="نوع الرسالة"><option>استفسار</option><option>طلب خدمة</option><option>اقتراح منشور</option></select>
  <textarea id="msg" rows="4" required placeholder="اكتب رسالتك" aria-label="رسالتك"></textarea>
  <button class="main">تجهيز الرسالة</button>
  <div id="ready" class="answer" hidden>
   <p id="status">انسخ رسالتك ثم ألصقها في المحادثة.</p>
   <textarea id="out" rows="4" readonly aria-label="الرسالة الجاهزة"></textarea>
   <div class="row"><button type="button" id="copy">نسخ الرسالة</button><a class="btn main" id="send" target="_blank" rel="noopener">فتح المحادثة</a></div>
  </div>
 </form>
</section>
</div>
<nav></nav>
<dialog id="menu">
<form method="dialog"><button>إغلاق</button></form>
<details><summary>القائمة</summary><div><a class="btn" href="#home">الرئيسية</a><a class="btn" href="#services">الخدمات</a><a class="btn" href="#contact">تواصل</a></div></details>
<details><summary>الفئات</summary><div id="cats"></div></details>
<details><summary>الأدوات</summary><div><input id="topic" placeholder="موضوع منشورك" aria-label="موضوع منشورك"><button type="button" id="hook">اقترح سؤال البداية</button><p id="hookOut" class="answer" hidden></p><textarea id="cap" placeholder="ألصق نص المنشور لعدّ حروفه" aria-label="نص المنشور"></textarea><strong id="count">0</strong></div></details>
<details><summary>الأضواء</summary><div><button type="button" data-th="light">فاتح</button><button type="button" data-th="dark">داكن</button></div></details>
<details><summary>سطح المكتب</summary><div><button type="button" id="desk">تبديل عرض سطح المكتب</button></div></details>
<details><summary>اللغات</summary><div><button type="button" data-l="-1">العربية</button><button type="button" data-l="0">Français</button><button type="button" data-l="1">English</button></div></details>
<details id="acc"><summary>حسابي</summary><div><input id="user" placeholder="اسمك" aria-label="اسمك"><button type="button" id="login" class="main">حفظ اسمي</button><button type="button" id="logout">مسح اسمي</button><small>يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.</small></div></details>
</dialog>

<script>
/* ضع روابطك هنا. رقم واتساب بالصيغة الدولية بدون + */
const WHATSAPP="";
const LINKS={"انستغرام":"https://www.instagram.com/craft_and_click_arcana_amplify/","فيسبوك":"","تيكتوك":"","يوتيوب":"","X":""};
/* لإضافة منشور جديد: انسخ سطرًا وعدّله */
const POSTS=[
 ["تسويق","لماذا يمرّ الناس على منشورك دون توقف؟","المشكلة غالبًا ليست في التصميم بل في أول سطر.","ابدأ بسؤال يمسّ مشكلة حقيقية لجمهورك، ثم قدّم الحل."],
 ["تصميم","هل كثرة الألوان تجذب أكثر؟","العكس: كلما زادت الألوان ضاعت الرسالة.","اختر لونًا أساسيًا ولونًا للتنبيه، وكرّرهما في كل منشوراتك."],
 ["توعية","وصلك رابط يعدك بجائزة، ماذا تفعل؟","أخطر الروابط قد تأتي من حساب صديق مخترق.","لا تُدخل كلمة السر، تأكد من صاحب الحساب، وفعّل التحقق بخطوتين."]];
const SERVICES=[["تصميم المنشورات","منشورات وكاروسيل بهوية موحدة لعلامتك."],["صناعة الريلز","فيديو يبدأ بسؤال، ثم مفاجأة، ثم الحل."],["هوية علامتك","ألوان وخطوط وأسلوب يميّزك."],["محتوى صفحاتك","أفكار وخطة نشر لفيسبوك وانستغرام."]];
const $=s=>document.querySelector(s);
const el=(t,p={},...c)=>{const e=Object.assign(document.createElement(t),p);e.append(...c);return e};
let saved={};try{saved=JSON.parse(localStorage.cc||"{}")||{}}catch(e){}
let filter="الكل";
for(const [n,u] of Object.entries(LINKS)) if(u)$("#social").append(el("a",{className:"btn",href:u,target:"_blank",rel:"noopener",textContent:n}));
if(WHATSAPP)$("#social").append(el("a",{className:"btn",href:"https://wa.me/"+WHATSAPP,target:"_blank",rel:"noopener",textContent:"واتساب"}));

function toggle(key,label,onLabel){
 const b=el("button",{type:"button"});
 const paint=()=>{b.textContent=saved[key]?onLabel:label;b.setAttribute("aria-pressed",!!saved[key])};
 b.onclick=()=>{saved[key]=!saved[key];try{localStorage.cc=JSON.stringify(saved)}catch(e){}paint();draw()};
 paint();return b;
}
const cards=POSTS.map(([tag,q,twist,fix],i)=>{
 const ans=el("div",{className:"answer",hidden:true},el("strong",{textContent:twist}),el("p",{textContent:fix}));
 const show=el("button",{type:"button",className:"main",textContent:"اكشف المفاجأة"});
 show.onclick=()=>{ans.hidden=!ans.hidden;show.textContent=ans.hidden?"اكشف المفاجأة":"إخفاء"};
 const ask=el("button",{type:"button",textContent:"علّق"});
 ask.onclick=()=>{$("#msg").value="تعليق على «"+q+"»: ";location.hash="contact"};
 const c=el("article",{className:"card"},el("small",{textContent:tag}),el("h2",{textContent:q}),show,ans,el("div",{className:"row"},toggle("l"+i,"أعجبني","أعجبك"),toggle("s"+i,"حفظ","محفوظ"),ask));
 $("#feed").append(c);return {c,tag,i,text:q+twist+fix};
});
function draw(){
 let n=0;
 for(const p of cards){const ok=(filter=="الكل"||(filter=="المحفوظات"?saved["s"+p.i]:p.tag==filter))&&p.text.includes($("#q").value.trim());p.c.hidden=!ok;n+=ok}
 $("#none").hidden=n>0;
}
["الكل","تسويق","تصميم","توعية","المحفوظات"].forEach(f=>{
 const b=el("button",{textContent:f});b.setAttribute("aria-pressed",f==filter);
 b.onclick=()=>{filter=f;for(const x of $("#filters").children)x.setAttribute("aria-pressed",x==b);draw()};
 $("#filters").append(b);
});
$("#q").oninput=draw;
for(const [t,d] of SERVICES){
 const b=el("button",{className:"main",textContent:"اطلب الخدمة"});
 b.onclick=()=>{$("#type").value="طلب خدمة";$("#msg").value="أريد خدمة: "+t;location.hash="contact"};
 $("#services").append(el("article",{className:"card"},el("h2",{textContent:t}),el("p",{textContent:d}),b));
}
$("#form").onsubmit=e=>{
 e.preventDefault();
 const text=$("#type").value+" من "+$("#name").value+":\n"+$("#msg").value;
 $("#out").value=text;$("#ready").hidden=false;
 $("#send").href=WHATSAPP?"https://wa.me/"+WHATSAPP+"?text="+encodeURIComponent(text):"https://ig.me/m/craft_and_click_arcana_amplify";
};
$("#copy").onclick=async()=>{
 try{await navigator.clipboard.writeText($("#out").value);$("#status").textContent="تم النسخ. افتح المحادثة وألصق الرسالة."}
 catch(e){$("#out").select();$("#status").textContent="حدّدنا النص، انسخه يدويًا."}
};
const tabs={home:"الرئيسية",services:"الخدمات",contact:"تواصل"};
for(const k in tabs)$("nav").append(el("a",{className:"btn",href:"#"+k,textContent:tabs[k]}));
function route(){
 const h=tabs[location.hash.slice(1)]?location.hash.slice(1):"home";
 for(const k in tabs)$("#"+k).classList.toggle("on",k==h);
 for(const a of $("nav").children)a.hash=="#"+h?a.setAttribute("aria-current","page"):a.removeAttribute("aria-current");
 scrollTo(0,0);
}
onhashchange=()=>{$("#menu").close();route()};route();draw();
const keep=()=>{try{localStorage.cc=JSON.stringify(saved)}catch(e){}};
const D={"☰ القائمة":["☰ Menu","☰ Menu"],"تسجيل الدخول":["Connexion","Sign in"],"إغلاق":["Fermer","Close"],"القائمة":["Menu","Menu"],"الرئيسية":["Accueil","Home"],"الخدمات":["Services","Services"],"تواصل":["Contact","Contact"],"الفئات":["Catégories","Categories"],"الأدوات":["Outils","Tools"],"الأضواء":["Éclairage","Lights"],"فاتح":["Clair","Light"],"داكن":["Sombre","Dark"],"سطح المكتب":["Vue bureau","Desktop view"],"تبديل عرض سطح المكتب":["Changer de vue","Switch view"],"اللغات":["Langues","Languages"],"حسابي":["Mon profil","My profile"],"حفظ اسمي":["Enregistrer","Save my name"],"مسح اسمي":["Effacer","Clear my name"],"يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.":["Votre nom reste sur cet appareil, sans mot de passe.","Your name stays on this device, no password."],"اقترح سؤال البداية":["Proposer une accroche","Suggest a hook"],"نساعدك توصل لما تريد":["Nous vous aidons à atteindre vos objectifs","We help you get where you want"],"الكل":["Tout","All"],"تسويق":["Marketing","Marketing"],"تصميم":["Design","Design"],"توعية":["Sensibilisation","Awareness"],"المحفوظات":["Enregistrés","Saved"],"اكشف المفاجأة":["Voir la surprise","Reveal the twist"],"إخفاء":["Masquer","Hide"],"أعجبني":["J’aime","Like"],"أعجبك":["Aimé","Liked"],"حفظ":["Enregistrer","Save"],"محفوظ":["Enregistré","Saved"],"علّق":["Commenter","Comment"],"اطلب الخدمة":["Commander","Order"],"تصميم المنشورات":["Design de publications","Post design"],"صناعة الريلز":["Création de Reels","Reels production"],"هوية علامتك":["Identité de marque","Brand identity"],"محتوى صفحاتك":["Contenu de vos pages","Page content"],"أرسل استفسارك أو منشورك":["Envoyez votre message","Send your message"],"تجهيز الرسالة":["Préparer le message","Prepare message"],"استفسار":["Question","Question"],"طلب خدمة":["Demande de service","Service request"],"اقتراح منشور":["Idée de publication","Post idea"],"نسخ الرسالة":["Copier","Copy"],"فتح المحادثة":["Ouvrir la discussion","Open chat"]};
let lang=saved.lang??-1;
function tr(){
 const w=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT);let n;
 while(n=w.nextNode()){
  if(n.parentNode.closest("script"))continue;
  if(n.nodeValue!==n._t)n._o=n.nodeValue;
  n._t=D[n._o]?.[lang]??n._o;
  if(n.nodeValue!==n._t)n.nodeValue=n._t;
 }
 document.documentElement.dir=lang<0?"rtl":"ltr";
}
new MutationObserver(tr).observe(document.body,{subtree:true,childList:true,characterData:true});
document.querySelectorAll("[data-l]").forEach(b=>b.onclick=()=>{lang=saved.lang=+b.dataset.l;keep();tr()});
const theme=t=>{if(t)document.documentElement.dataset.theme=t};theme(saved.th);
document.querySelectorAll("[data-th]").forEach(b=>b.onclick=()=>{saved.th=b.dataset.th;keep();theme(saved.th)});
let desk=false;$("#desk").onclick=()=>{desk=!desk;$("meta[name=viewport]").content=desk?"width=1100":"width=device-width, initial-scale=1, viewport-fit=cover";$("#menu").close()};
[...$("#filters").children].forEach(f=>{const b=el("button",{type:"button",textContent:f.textContent});b.onclick=()=>{f.click();location.hash="home";$("#menu").close()};$("#cats").append(b)});
$("#open").onclick=()=>$("#menu").showModal();
$("#me").onclick=()=>{$("#menu").showModal();$("#acc").open=true};
const hello=()=>{$("#name").value=$("#user").value=saved.user||""};hello();
$("#login").onclick=()=>{saved.user=$("#user").value.trim();keep();hello();$("#menu").close()};
$("#logout").onclick=()=>{delete saved.user;keep();hello()};
$("#hook").onclick=()=>{const t=$("#topic").value.trim();$("#hookOut").hidden=!t;$("#hookOut").textContent="لماذا يتعب كثيرون في «"+t+"» دون نتيجة؟"};
$("#cap").oninput=()=>$("#count").textContent=$("#cap").value.length;
tr();
</script>
</body>
</html>
<!doctype html>
<html lang="ar" dir="rtl">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Craft and Click Arcana Amplify</title>
<meta name="claude:search" content="موقع عربي بأسلوب شبكة اجتماعية لعلامة Craft and Click Arcana Amplify. يعرض منشورات تثقيفية وخدمات تصميم وتسويق ونموذج استفسار.">
<link href="https://fonts.googleapis.com/css2?family=Reem+Kufi:wght@600&family=Tajawal:wght@400;700&display=swap" rel="stylesheet">
<style>
:root{color-scheme:light;--bg:#edf4f3;--card:#fff;--ink:#102f33;--mut:#527075;--a:#086a70;--on:#fff;--hi:#ff7a59;--line:#cfe0df}
@media(prefers-color-scheme:dark){:root:not([data-theme=light]){color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}}
:root[data-theme=dark]{color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}
:root{box-sizing:border-box;padding:env(safe-area-inset-top,0) 0 env(safe-area-inset-bottom,0)}
*{box-sizing:inherit;margin:0}
body{background:var(--bg);color:var(--ink);font:16px/1.7 Tajawal,Tahoma,sans-serif;padding-bottom:80px}
h1,h2,h3{font-family:"Reem Kufi",Tajawal,sans-serif;line-height:1.4}
.wrap{max-width:1000px;margin:auto;padding:14px;display:grid;gap:14px}
.card{background:var(--card);border:1px solid var(--line);border-radius:18px;padding:16px;display:grid;gap:10px}
.head{display:flex;gap:12px;align-items:center}
.logo{width:54px;height:54px;flex:none;border-radius:50%;background:var(--a);color:var(--on);display:grid;place-items:center;font:600 20px "Reem Kufi";border:3px solid var(--hi)}
button,.btn{font:700 15px Tajawal,sans-serif;min-height:44px;padding:8px 16px;border-radius:12px;border:1px solid var(--a);background:transparent;color:var(--a);cursor:pointer;text-decoration:none;display:inline-flex;align-items:center;justify-content:center}
.main,button[aria-pressed=true]{background:var(--a);color:var(--on)}
:focus-visible{outline:3px solid var(--hi)}
.row{display:flex;gap:8px;flex-wrap:wrap}
.row>*{flex:1}
nav{position:fixed;bottom:0;inset-inline:0;background:var(--card);border-top:1px solid var(--line);display:flex;gap:6px;padding:8px 8px calc(8px + env(safe-area-inset-bottom,0px));z-index:5}
nav a{flex:1;border:0}
nav a[aria-current]{background:var(--a);color:var(--on)}
.page{display:none;gap:14px;grid-template-columns:repeat(auto-fit,minmax(min(100%,300px),1fr));align-items:start}
.page.on{display:grid}
.wide{grid-column:1/-1}
input,textarea,select{font:inherit;width:100%;padding:10px;border-radius:12px;border:1px solid var(--line);background:var(--bg);color:var(--ink)}
.answer{background:var(--bg);border-inline-start:4px solid var(--hi);padding:10px;border-radius:8px}
small{color:var(--mut)}
[hidden]{display:none!important}
.top{display:flex;justify-content:space-between;gap:8px}
header.card{border-top:6px solid var(--hi)}
#filters button{border-radius:30px}
dialog{width:min(92vw,420px);max-height:90vh;margin:auto;padding:14px;border:1px solid var(--line);border-radius:18px;background:var(--card);color:var(--ink)}
dialog::backdrop{background:#0009}
details{border:1px solid var(--line);border-radius:12px;margin-top:8px}
summary{padding:11px 14px;font-weight:700;cursor:pointer}
details>div{display:grid;gap:8px;padding:0 12px 12px}
</style>
</head>
<body>
<div class="wrap">
<div class="top"><button type="button" id="open">☰ القائمة</button><button type="button" id="me">تسجيل الدخول</button></div>
<header class="card">
 <div class="head"><div class="logo">CC</div><div><h1 style="font-size:1.25rem" dir="ltr">Craft and Click Arcana Amplify</h1><p>نساعدك توصل لما تريد</p></div></div>
 <div class="row" id="social"></div>
</header>

<section class="page" id="home">
 <div class="wide row" id="filters"></div>
 <input class="wide" id="q" type="search" placeholder="ابحث في المنشورات" aria-label="ابحث في المنشورات">
 <div class="wide page on" id="feed"></div>
 <p class="wide" id="none" hidden>لا توجد منشورات مطابقة. جرّب كلمة أخرى أو اختر «الكل».</p>
</section>

<section class="page" id="services"></section>

<section class="page" id="contact">
 <form class="card wide" id="form">
  <h2>أرسل استفسارك أو منشورك</h2>
  <input id="name" required placeholder="اسمك" aria-label="اسمك">
  <select id="type" aria-label="نوع الرسالة"><option>استفسار</option><option>طلب خدمة</option><option>اقتراح منشور</option></select>
  <textarea id="msg" rows="4" required placeholder="اكتب رسالتك" aria-label="رسالتك"></textarea>
  <button class="main">تجهيز الرسالة</button>
  <div id="ready" class="answer" hidden>
   <p id="status">انسخ رسالتك ثم ألصقها في المحادثة.</p>
   <textarea id="out" rows="4" readonly aria-label="الرسالة الجاهزة"></textarea>
   <div class="row"><button type="button" id="copy">نسخ الرسالة</button><a class="btn main" id="send" target="_blank" rel="noopener">فتح المحادثة</a></div>
  </div>
 </form>
</section>
</div>
<nav></nav>
<dialog id="menu">
<form method="dialog"><button>إغلاق</button></form>
<details><summary>القائمة</summary><div><a class="btn" href="#home">الرئيسية</a><a class="btn" href="#services">الخدمات</a><a class="btn" href="#contact">تواصل</a></div></details>
<details><summary>الفئات</summary><div id="cats"></div></details>
<details><summary>الأدوات</summary><div><input id="topic" placeholder="موضوع منشورك" aria-label="موضوع منشورك"><button type="button" id="hook">اقترح سؤال البداية</button><p id="hookOut" class="answer" hidden></p><textarea id="cap" placeholder="ألصق نص المنشور لعدّ حروفه" aria-label="نص المنشور"></textarea><strong id="count">0</strong></div></details>
<details><summary>الأضواء</summary><div><button type="button" data-th="light">فاتح</button><button type="button" data-th="dark">داكن</button></div></details>
<details><summary>سطح المكتب</summary><div><button type="button" id="desk">تبديل عرض سطح المكتب</button></div></details>
<details><summary>اللغات</summary><div><button type="button" data-l="-1">العربية</button><button type="button" data-l="0">Français</button><button type="button" data-l="1">English</button></div></details>
<details id="acc"><summary>حسابي</summary><div><input id="user" placeholder="اسمك" aria-label="اسمك"><button type="button" id="login" class="main">حفظ اسمي</button><button type="button" id="logout">مسح اسمي</button><small>يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.</small></div></details>
</dialog>

<script>
/* ضع روابطك هنا. رقم واتساب بالصيغة الدولية بدون + */
const WHATSAPP="";
const LINKS={"انستغرام":"https://www.instagram.com/craft_and_click_arcana_amplify/","فيسبوك":"","تيكتوك":"","يوتيوب":"","X":""};
/* لإضافة منشور جديد: انسخ سطرًا وعدّله */
const POSTS=[
 ["تسويق","لماذا يمرّ الناس على منشورك دون توقف؟","المشكلة غالبًا ليست في التصميم بل في أول سطر.","ابدأ بسؤال يمسّ مشكلة حقيقية لجمهورك، ثم قدّم الحل."],
 ["تصميم","هل كثرة الألوان تجذب أكثر؟","العكس: كلما زادت الألوان ضاعت الرسالة.","اختر لونًا أساسيًا ولونًا للتنبيه، وكرّرهما في كل منشوراتك."],
 ["توعية","وصلك رابط يعدك بجائزة، ماذا تفعل؟","أخطر الروابط قد تأتي من حساب صديق مخترق.","لا تُدخل كلمة السر، تأكد من صاحب الحساب، وفعّل التحقق بخطوتين."]];
const SERVICES=[["تصميم المنشورات","منشورات وكاروسيل بهوية موحدة لعلامتك."],["صناعة الريلز","فيديو يبدأ بسؤال، ثم مفاجأة، ثم الحل."],["هوية علامتك","ألوان وخطوط وأسلوب يميّزك."],["محتوى صفحاتك","أفكار وخطة نشر لفيسبوك وانستغرام."]];
const $=s=>document.querySelector(s);
const el=(t,p={},...c)=>{const e=Object.assign(document.createElement(t),p);e.append(...c);return e};
let saved={};try{saved=JSON.parse(localStorage.cc||"{}")||{}}catch(e){}
let filter="الكل";
for(const [n,u] of Object.entries(LINKS)) if(u)$("#social").append(el("a",{className:"btn",href:u,target:"_blank",rel:"noopener",textContent:n}));
if(WHATSAPP)$("#social").append(el("a",{className:"btn",href:"https://wa.me/"+WHATSAPP,target:"_blank",rel:"noopener",textContent:"واتساب"}));

function toggle(key,label,onLabel){
 const b=el("button",{type:"button"});
 const paint=()=>{b.textContent=saved[key]?onLabel:label;b.setAttribute("aria-pressed",!!saved[key])};
 b.onclick=()=>{saved[key]=!saved[key];try{localStorage.cc=JSON.stringify(saved)}catch(e){}paint();draw()};
 paint();return b;
}
const cards=POSTS.map(([tag,q,twist,fix],i)=>{
 const ans=el("div",{className:"answer",hidden:true},el("strong",{textContent:twist}),el("p",{textContent:fix}));
 const show=el("button",{type:"button",className:"main",textContent:"اكشف المفاجأة"});
 show.onclick=()=>{ans.hidden=!ans.hidden;show.textContent=ans.hidden?"اكشف المفاجأة":"إخفاء"};
 const ask=el("button",{type:"button",textContent:"علّق"});
 ask.onclick=()=>{$("#msg").value="تعليق على «"+q+"»: ";location.hash="contact"};
 const c=el("article",{className:"card"},el("small",{textContent:tag}),el("h2",{textContent:q}),show,ans,el("div",{className:"row"},toggle("l"+i,"أعجبني","أعجبك"),toggle("s"+i,"حفظ","محفوظ"),ask));
 $("#feed").append(c);return {c,tag,i,text:q+twist+fix};
});
function draw(){
 let n=0;
 for(const p of cards){const ok=(filter=="الكل"||(filter=="المحفوظات"?saved["s"+p.i]:p.tag==filter))&&p.text.includes($("#q").value.trim());p.c.hidden=!ok;n+=ok}
 $("#none").hidden=n>0;
}
["الكل","تسويق","تصميم","توعية","المحفوظات"].forEach(f=>{
 const b=el("button",{textContent:f});b.setAttribute("aria-pressed",f==filter);
 b.onclick=()=>{filter=f;for(const x of $("#filters").children)x.setAttribute("aria-pressed",x==b);draw()};
 $("#filters").append(b);
});
$("#q").oninput=draw;
for(const [t,d] of SERVICES){
 const b=el("button",{className:"main",textContent:"اطلب الخدمة"});
 b.onclick=()=>{$("#type").value="طلب خدمة";$("#msg").value="أريد خدمة: "+t;location.hash="contact"};
 $("#services").append(el("article",{className:"card"},el("h2",{textContent:t}),el("p",{textContent:d}),b));
}
$("#form").onsubmit=e=>{
 e.preventDefault();
 const text=$("#type").value+" من "+$("#name").value+":\n"+$("#msg").value;
 $("#out").value=text;$("#ready").hidden=false;
 $("#send").href=WHATSAPP?"https://wa.me/"+WHATSAPP+"?text="+encodeURIComponent(text):"https://ig.me/m/craft_and_click_arcana_amplify";
};
$("#copy").onclick=async()=>{
 try{await navigator.clipboard.writeText($("#out").value);$("#status").textContent="تم النسخ. افتح المحادثة وألصق الرسالة."}
 catch(e){$("#out").select();$("#status").textContent="حدّدنا النص، انسخه يدويًا."}
};
const tabs={home:"الرئيسية",services:"الخدمات",contact:"تواصل"};
for(const k in tabs)$("nav").append(el("a",{className:"btn",href:"#"+k,textContent:tabs[k]}));
function route(){
 const h=tabs[location.hash.slice(1)]?location.hash.slice(1):"home";
 for(const k in tabs)$("#"+k).classList.toggle("on",k==h);
 for(const a of $("nav").children)a.hash=="#"+h?a.setAttribute("aria-current","page"):a.removeAttribute("aria-current");
 scrollTo(0,0);
}
onhashchange=()=>{$("#menu").close();route()};route();draw();
const keep=()=>{try{localStorage.cc=JSON.stringify(saved)}catch(e){}};
const D={"☰ القائمة":["☰ Menu","☰ Menu"],"تسجيل الدخول":["Connexion","Sign in"],"إغلاق":["Fermer","Close"],"القائمة":["Menu","Menu"],"الرئيسية":["Accueil","Home"],"الخدمات":["Services","Services"],"تواصل":["Contact","Contact"],"الفئات":["Catégories","Categories"],"الأدوات":["Outils","Tools"],"الأضواء":["Éclairage","Lights"],"فاتح":["Clair","Light"],"داكن":["Sombre","Dark"],"سطح المكتب":["Vue bureau","Desktop view"],"تبديل عرض سطح المكتب":["Changer de vue","Switch view"],"اللغات":["Langues","Languages"],"حسابي":["Mon profil","My profile"],"حفظ اسمي":["Enregistrer","Save my name"],"مسح اسمي":["Effacer","Clear my name"],"يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.":["Votre nom reste sur cet appareil, sans mot de passe.","Your name stays on this device, no password."],"اقترح سؤال البداية":["Proposer une accroche","Suggest a hook"],"نساعدك توصل لما تريد":["Nous vous aidons à atteindre vos objectifs","We help you get where you want"],"الكل":["Tout","All"],"تسويق":["Marketing","Marketing"],"تصميم":["Design","Design"],"توعية":["Sensibilisation","Awareness"],"المحفوظات":["Enregistrés","Saved"],"اكشف المفاجأة":["Voir la surprise","Reveal the twist"],"إخفاء":["Masquer","Hide"],"أعجبني":["J’aime","Like"],"أعجبك":["Aimé","Liked"],"حفظ":["Enregistrer","Save"],"محفوظ":["Enregistré","Saved"],"علّق":["Commenter","Comment"],"اطلب الخدمة":["Commander","Order"],"تصميم المنشورات":["Design de publications","Post design"],"صناعة الريلز":["Création de Reels","Reels production"],"هوية علامتك":["Identité de marque","Brand identity"],"محتوى صفحاتك":["Contenu de vos pages","Page content"],"أرسل استفسارك أو منشورك":["Envoyez votre message","Send your message"],"تجهيز الرسالة":["Préparer le message","Prepare message"],"استفسار":["Question","Question"],"طلب خدمة":["Demande de service","Service request"],"اقتراح منشور":["Idée de publication","Post idea"],"نسخ الرسالة":["Copier","Copy"],"فتح المحادثة":["Ouvrir la discussion","Open chat"]};
let lang=saved.lang??-1;
function tr(){
 const w=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT);let n;
 while(n=w.nextNode()){
  if(n.parentNode.closest("script"))continue;
  if(n.nodeValue!==n._t)n._o=n.nodeValue;
  n._t=D[n._o]?.[lang]??n._o;
  if(n.nodeValue!==n._t)n.nodeValue=n._t;
 }
 document.documentElement.dir=lang<0?"rtl":"ltr";
}
new MutationObserver(tr).observe(document.body,{subtree:true,childList:true,characterData:true});
document.querySelectorAll("[data-l]").forEach(b=>b.onclick=()=>{lang=saved.lang=+b.dataset.l;keep();tr()});
const theme=t=>{if(t)document.documentElement.dataset.theme=t};theme(saved.th);
document.querySelectorAll("[data-th]").forEach(b=>b.onclick=()=>{saved.th=b.dataset.th;keep();theme(saved.th)});
let desk=false;$("#desk").onclick=()=>{desk=!desk;$("meta[name=viewport]").content=desk?"width=1100":"width=device-width, initial-scale=1, viewport-fit=cover";$("#menu").close()};
[...$("#filters").children].forEach(f=>{const b=el("button",{type:"button",textContent:f.textContent});b.onclick=()=>{f.click();location.hash="home";$("#menu").close()};$("#cats").append(b)});
$("#open").onclick=()=>$("#menu").showModal();
$("#me").onclick=()=>{$("#menu").showModal();$("#acc").open=true};
const hello=()=>{$("#name").value=$("#user").value=saved.user||""};hello();
$("#login").onclick=()=>{saved.user=$("#user").value.trim();keep();hello();$("#menu").close()};
$("#logout").onclick=()=>{delete saved.user;keep();hello()};
$("#hook").onclick=()=>{const t=$("#topic").value.trim();$("#hookOut").hidden=!t;$("#hookOut").textContent="لماذا يتعب كثيرون في «"+t+"» دون نتيجة؟"};
$("#cap").oninput=()=>$("#count").textContent=$("#cap").value.length;
tr();
</script>
</body>
</html>
<!doctype html>
<html lang="ar" dir="rtl">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Craft and Click Arcana Amplify</title>
<meta name="claude:search" content="موقع عربي بأسلوب شبكة اجتماعية لعلامة Craft and Click Arcana Amplify. يعرض منشورات تثقيفية وخدمات تصميم وتسويق ونموذج استفسار.">
<link href="https://fonts.googleapis.com/css2?family=Reem+Kufi:wght@600&family=Tajawal:wght@400;700&display=swap" rel="stylesheet">
<style>
:root{color-scheme:light;--bg:#edf4f3;--card:#fff;--ink:#102f33;--mut:#527075;--a:#086a70;--on:#fff;--hi:#ff7a59;--line:#cfe0df}
@media(prefers-color-scheme:dark){:root:not([data-theme=light]){color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}}
:root[data-theme=dark]{color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}
:root{box-sizing:border-box;padding:env(safe-area-inset-top,0) 0 env(safe-area-inset-bottom,0)}
*{box-sizing:inherit;margin:0}
body{background:var(--bg);color:var(--ink);font:16px/1.7 Tajawal,Tahoma,sans-serif;padding-bottom:80px}
h1,h2,h3{font-family:"Reem Kufi",Tajawal,sans-serif;line-height:1.4}
.wrap{max-width:1000px;margin:auto;padding:14px;display:grid;gap:14px}
.card{background:var(--card);border:1px solid var(--line);border-radius:18px;padding:16px;display:grid;gap:10px}
.head{display:flex;gap:12px;align-items:center}
.logo{width:54px;height:54px;flex:none;border-radius:50%;background:var(--a);color:var(--on);display:grid;place-items:center;font:600 20px "Reem Kufi";border:3px solid var(--hi)}
button,.btn{font:700 15px Tajawal,sans-serif;min-height:44px;padding:8px 16px;border-radius:12px;border:1px solid var(--a);background:transparent;color:var(--a);cursor:pointer;text-decoration:none;display:inline-flex;align-items:center;justify-content:center}
.main,button[aria-pressed=true]{background:var(--a);color:var(--on)}
:focus-visible{outline:3px solid var(--hi)}
.row{display:flex;gap:8px;flex-wrap:wrap}
.row>*{flex:1}
nav{position:fixed;bottom:0;inset-inline:0;background:var(--card);border-top:1px solid var(--line);display:flex;gap:6px;padding:8px 8px calc(8px + env(safe-area-inset-bottom,0px));z-index:5}
nav a{flex:1;border:0}
nav a[aria-current]{background:var(--a);color:var(--on)}
.page{display:none;gap:14px;grid-template-columns:repeat(auto-fit,minmax(min(100%,300px),1fr));align-items:start}
.page.on{display:grid}
.wide{grid-column:1/-1}
input,textarea,select{font:inherit;width:100%;padding:10px;border-radius:12px;border:1px solid var(--line);background:var(--bg);color:var(--ink)}
.answer{background:var(--bg);border-inline-start:4px solid var(--hi);padding:10px;border-radius:8px}
small{color:var(--mut)}
[hidden]{display:none!important}
.top{display:flex;justify-content:space-between;gap:8px}
header.card{border-top:6px solid var(--hi)}
#filters button{border-radius:30px}
dialog{width:min(92vw,420px);max-height:90vh;margin:auto;padding:14px;border:1px solid var(--line);border-radius:18px;background:var(--card);color:var(--ink)}
dialog::backdrop{background:#0009}
details{border:1px solid var(--line);border-radius:12px;margin-top:8px}
summary{padding:11px 14px;font-weight:700;cursor:pointer}
details>div{display:grid;gap:8px;padding:0 12px 12px}
</style>
</head>
<body>
<div class="wrap">
<div class="top"><button type="button" id="open">☰ القائمة</button><button type="button" id="me">تسجيل الدخول</button></div>
<header class="card">
 <div class="head"><div class="logo">CC</div><div><h1 style="font-size:1.25rem" dir="ltr">Craft and Click Arcana Amplify</h1><p>نساعدك توصل لما تريد</p></div></div>
 <div class="row" id="social"></div>
</header>

<section class="page" id="home">
 <div class="wide row" id="filters"></div>
 <input class="wide" id="q" type="search" placeholder="ابحث في المنشورات" aria-label="ابحث في المنشورات">
 <div class="wide page on" id="feed"></div>
 <p class="wide" id="none" hidden>لا توجد منشورات مطابقة. جرّب كلمة أخرى أو اختر «الكل».</p>
</section>

<section class="page" id="services"></section>

<section class="page" id="contact">
 <form class="card wide" id="form">
  <h2>أرسل استفسارك أو منشورك</h2>
  <input id="name" required placeholder="اسمك" aria-label="اسمك">
  <select id="type" aria-label="نوع الرسالة"><option>استفسار</option><option>طلب خدمة</option><option>اقتراح منشور</option></select>
  <textarea id="msg" rows="4" required placeholder="اكتب رسالتك" aria-label="رسالتك"></textarea>
  <button class="main">تجهيز الرسالة</button>
  <div id="ready" class="answer" hidden>
   <p id="status">انسخ رسالتك ثم ألصقها في المحادثة.</p>
   <textarea id="out" rows="4" readonly aria-label="الرسالة الجاهزة"></textarea>
   <div class="row"><button type="button" id="copy">نسخ الرسالة</button><a class="btn main" id="send" target="_blank" rel="noopener">فتح المحادثة</a></div>
  </div>
 </form>
</section>
</div>
<nav></nav>
<dialog id="menu">
<form method="dialog"><button>إغلاق</button></form>
<details><summary>القائمة</summary><div><a class="btn" href="#home">الرئيسية</a><a class="btn" href="#services">الخدمات</a><a class="btn" href="#contact">تواصل</a></div></details>
<details><summary>الفئات</summary><div id="cats"></div></details>
<details><summary>الأدوات</summary><div><input id="topic" placeholder="موضوع منشورك" aria-label="موضوع منشورك"><button type="button" id="hook">اقترح سؤال البداية</button><p id="hookOut" class="answer" hidden></p><textarea id="cap" placeholder="ألصق نص المنشور لعدّ حروفه" aria-label="نص المنشور"></textarea><strong id="count">0</strong></div></details>
<details><summary>الأضواء</summary><div><button type="button" data-th="light">فاتح</button><button type="button" data-th="dark">داكن</button></div></details>
<details><summary>سطح المكتب</summary><div><button type="button" id="desk">تبديل عرض سطح المكتب</button></div></details>
<details><summary>اللغات</summary><div><button type="button" data-l="-1">العربية</button><button type="button" data-l="0">Français</button><button type="button" data-l="1">English</button></div></details>
<details id="acc"><summary>حسابي</summary><div><input id="user" placeholder="اسمك" aria-label="اسمك"><button type="button" id="login" class="main">حفظ اسمي</button><button type="button" id="logout">مسح اسمي</button><small>يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.</small></div></details>
</dialog>

<script>
/* ضع روابطك هنا. رقم واتساب بالصيغة الدولية بدون + */
const WHATSAPP="";
const LINKS={"انستغرام":"https://www.instagram.com/craft_and_click_arcana_amplify/","فيسبوك":"","تيكتوك":"","يوتيوب":"","X":""};
/* لإضافة منشور جديد: انسخ سطرًا وعدّله */
const POSTS=[
 ["تسويق","لماذا يمرّ الناس على منشورك دون توقف؟","المشكلة غالبًا ليست في التصميم بل في أول سطر.","ابدأ بسؤال يمسّ مشكلة حقيقية لجمهورك، ثم قدّم الحل."],
 ["تصميم","هل كثرة الألوان تجذب أكثر؟","العكس: كلما زادت الألوان ضاعت الرسالة.","اختر لونًا أساسيًا ولونًا للتنبيه، وكرّرهما في كل منشوراتك."],
 ["توعية","وصلك رابط يعدك بجائزة، ماذا تفعل؟","أخطر الروابط قد تأتي من حساب صديق مخترق.","لا تُدخل كلمة السر، تأكد من صاحب الحساب، وفعّل التحقق بخطوتين."]];
const SERVICES=[["تصميم المنشورات","منشورات وكاروسيل بهوية موحدة لعلامتك."],["صناعة الريلز","فيديو يبدأ بسؤال، ثم مفاجأة، ثم الحل."],["هوية علامتك","ألوان وخطوط وأسلوب يميّزك."],["محتوى صفحاتك","أفكار وخطة نشر لفيسبوك وانستغرام."]];
const $=s=>document.querySelector(s);
const el=(t,p={},...c)=>{const e=Object.assign(document.createElement(t),p);e.append(...c);return e};
let saved={};try{saved=JSON.parse(localStorage.cc||"{}")||{}}catch(e){}
let filter="الكل";
for(const [n,u] of Object.entries(LINKS)) if(u)$("#social").append(el("a",{className:"btn",href:u,target:"_blank",rel:"noopener",textContent:n}));
if(WHATSAPP)$("#social").append(el("a",{className:"btn",href:"https://wa.me/"+WHATSAPP,target:"_blank",rel:"noopener",textContent:"واتساب"}));

function toggle(key,label,onLabel){
 const b=el("button",{type:"button"});
 const paint=()=>{b.textContent=saved[key]?onLabel:label;b.setAttribute("aria-pressed",!!saved[key])};
 b.onclick=()=>{saved[key]=!saved[key];try{localStorage.cc=JSON.stringify(saved)}catch(e){}paint();draw()};
 paint();return b;
}
const cards=POSTS.map(([tag,q,twist,fix],i)=>{
 const ans=el("div",{className:"answer",hidden:true},el("strong",{textContent:twist}),el("p",{textContent:fix}));
 const show=el("button",{type:"button",className:"main",textContent:"اكشف المفاجأة"});
 show.onclick=()=>{ans.hidden=!ans.hidden;show.textContent=ans.hidden?"اكشف المفاجأة":"إخفاء"};
 const ask=el("button",{type:"button",textContent:"علّق"});
 ask.onclick=()=>{$("#msg").value="تعليق على «"+q+"»: ";location.hash="contact"};
 const c=el("article",{className:"card"},el("small",{textContent:tag}),el("h2",{textContent:q}),show,ans,el("div",{className:"row"},toggle("l"+i,"أعجبني","أعجبك"),toggle("s"+i,"حفظ","محفوظ"),ask));
 $("#feed").append(c);return {c,tag,i,text:q+twist+fix};
});
function draw(){
 let n=0;
 for(const p of cards){const ok=(filter=="الكل"||(filter=="المحفوظات"?saved["s"+p.i]:p.tag==filter))&&p.text.includes($("#q").value.trim());p.c.hidden=!ok;n+=ok}
 $("#none").hidden=n>0;
}
["الكل","تسويق","تصميم","توعية","المحفوظات"].forEach(f=>{
 const b=el("button",{textContent:f});b.setAttribute("aria-pressed",f==filter);
 b.onclick=()=>{filter=f;for(const x of $("#filters").children)x.setAttribute("aria-pressed",x==b);draw()};
 $("#filters").append(b);
});
$("#q").oninput=draw;
for(const [t,d] of SERVICES){
 const b=el("button",{className:"main",textContent:"اطلب الخدمة"});
 b.onclick=()=>{$("#type").value="طلب خدمة";$("#msg").value="أريد خدمة: "+t;location.hash="contact"};
 $("#services").append(el("article",{className:"card"},el("h2",{textContent:t}),el("p",{textContent:d}),b));
}
$("#form").onsubmit=e=>{
 e.preventDefault();
 const text=$("#type").value+" من "+$("#name").value+":\n"+$("#msg").value;
 $("#out").value=text;$("#ready").hidden=false;
 $("#send").href=WHATSAPP?"https://wa.me/"+WHATSAPP+"?text="+encodeURIComponent(text):"https://ig.me/m/craft_and_click_arcana_amplify";
};
$("#copy").onclick=async()=>{
 try{await navigator.clipboard.writeText($("#out").value);$("#status").textContent="تم النسخ. افتح المحادثة وألصق الرسالة."}
 catch(e){$("#out").select();$("#status").textContent="حدّدنا النص، انسخه يدويًا."}
};
const tabs={home:"الرئيسية",services:"الخدمات",contact:"تواصل"};
for(const k in tabs)$("nav").append(el("a",{className:"btn",href:"#"+k,textContent:tabs[k]}));
function route(){
 const h=tabs[location.hash.slice(1)]?location.hash.slice(1):"home";
 for(const k in tabs)$("#"+k).classList.toggle("on",k==h);
 for(const a of $("nav").children)a.hash=="#"+h?a.setAttribute("aria-current","page"):a.removeAttribute("aria-current");
 scrollTo(0,0);
}
onhashchange=()=>{$("#menu").close();route()};route();draw();
const keep=()=>{try{localStorage.cc=JSON.stringify(saved)}catch(e){}};
const D={"☰ القائمة":["☰ Menu","☰ Menu"],"تسجيل الدخول":["Connexion","Sign in"],"إغلاق":["Fermer","Close"],"القائمة":["Menu","Menu"],"الرئيسية":["Accueil","Home"],"الخدمات":["Services","Services"],"تواصل":["Contact","Contact"],"الفئات":["Catégories","Categories"],"الأدوات":["Outils","Tools"],"الأضواء":["Éclairage","Lights"],"فاتح":["Clair","Light"],"داكن":["Sombre","Dark"],"سطح المكتب":["Vue bureau","Desktop view"],"تبديل عرض سطح المكتب":["Changer de vue","Switch view"],"اللغات":["Langues","Languages"],"حسابي":["Mon profil","My profile"],"حفظ اسمي":["Enregistrer","Save my name"],"مسح اسمي":["Effacer","Clear my name"],"يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.":["Votre nom reste sur cet appareil, sans mot de passe.","Your name stays on this device, no password."],"اقترح سؤال البداية":["Proposer une accroche","Suggest a hook"],"نساعدك توصل لما تريد":["Nous vous aidons à atteindre vos objectifs","We help you get where you want"],"الكل":["Tout","All"],"تسويق":["Marketing","Marketing"],"تصميم":["Design","Design"],"توعية":["Sensibilisation","Awareness"],"المحفوظات":["Enregistrés","Saved"],"اكشف المفاجأة":["Voir la surprise","Reveal the twist"],"إخفاء":["Masquer","Hide"],"أعجبني":["J’aime","Like"],"أعجبك":["Aimé","Liked"],"حفظ":["Enregistrer","Save"],"محفوظ":["Enregistré","Saved"],"علّق":["Commenter","Comment"],"اطلب الخدمة":["Commander","Order"],"تصميم المنشورات":["Design de publications","Post design"],"صناعة الريلز":["Création de Reels","Reels production"],"هوية علامتك":["Identité de marque","Brand identity"],"محتوى صفحاتك":["Contenu de vos pages","Page content"],"أرسل استفسارك أو منشورك":["Envoyez votre message","Send your message"],"تجهيز الرسالة":["Préparer le message","Prepare message"],"استفسار":["Question","Question"],"طلب خدمة":["Demande de service","Service request"],"اقتراح منشور":["Idée de publication","Post idea"],"نسخ الرسالة":["Copier","Copy"],"فتح المحادثة":["Ouvrir la discussion","Open chat"]};
let lang=saved.lang??-1;
function tr(){
 const w=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT);let n;
 while(n=w.nextNode()){
  if(n.parentNode.closest("script"))continue;
  if(n.nodeValue!==n._t)n._o=n.nodeValue;
  n._t=D[n._o]?.[lang]??n._o;
  if(n.nodeValue!==n._t)n.nodeValue=n._t;
 }
 document.documentElement.dir=lang<0?"rtl":"ltr";
}
new MutationObserver(tr).observe(document.body,{subtree:true,childList:true,characterData:true});
document.querySelectorAll("[data-l]").forEach(b=>b.onclick=()=>{lang=saved.lang=+b.dataset.l;keep();tr()});
const theme=t=>{if(t)document.documentElement.dataset.theme=t};theme(saved.th);
document.querySelectorAll("[data-th]").forEach(b=>b.onclick=()=>{saved.th=b.dataset.th;keep();theme(saved.th)});
let desk=false;$("#desk").onclick=()=>{desk=!desk;$("meta[name=viewport]").content=desk?"width=1100":"width=device-width, initial-scale=1, viewport-fit=cover";$("#menu").close()};
[...$("#filters").children].forEach(f=>{const b=el("button",{type:"button",textContent:f.textContent});b.onclick=()=>{f.click();location.hash="home";$("#menu").close()};$("#cats").append(b)});
$("#open").onclick=()=>$("#menu").showModal();
$("#me").onclick=()=>{$("#menu").showModal();$("#acc").open=true};
const hello=()=>{$("#name").value=$("#user").value=saved.user||""};hello();
$("#login").onclick=()=>{saved.user=$("#user").value.trim();keep();hello();$("#menu").close()};
$("#logout").onclick=()=>{delete saved.user;keep();hello()};
$("#hook").onclick=()=>{const t=$("#topic").value.trim();$("#hookOut").hidden=!t;$("#hookOut").textContent="لماذا يتعب كثيرون في «"+t+"» دون نتيجة؟"};
$("#cap").oninput=()=>$("#count").textContent=$("#cap").value.length;
tr();
</script>
</body>
</html>
<!doctype html>
<html lang="ar" dir="rtl">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Craft and Click Arcana Amplify</title>
<meta name="claude:search" content="موقع عربي بأسلوب شبكة اجتماعية لعلامة Craft and Click Arcana Amplify. يعرض منشورات تثقيفية وخدمات تصميم وتسويق ونموذج استفسار.">
<link href="https://fonts.googleapis.com/css2?family=Reem+Kufi:wght@600&family=Tajawal:wght@400;700&display=swap" rel="stylesheet">
<style>
:root{color-scheme:light;--bg:#edf4f3;--card:#fff;--ink:#102f33;--mut:#527075;--a:#086a70;--on:#fff;--hi:#ff7a59;--line:#cfe0df}
@media(prefers-color-scheme:dark){:root:not([data-theme=light]){color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}}
:root[data-theme=dark]{color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}
:root{box-sizing:border-box;padding:env(safe-area-inset-top,0) 0 env(safe-area-inset-bottom,0)}
*{box-sizing:inherit;margin:0}
body{background:var(--bg);color:var(--ink);font:16px/1.7 Tajawal,Tahoma,sans-serif;padding-bottom:80px}
h1,h2,h3{font-family:"Reem Kufi",Tajawal,sans-serif;line-height:1.4}
.wrap{max-width:1000px;margin:auto;padding:14px;display:grid;gap:14px}
.card{background:var(--card);border:1px solid var(--line);border-radius:18px;padding:16px;display:grid;gap:10px}
.head{display:flex;gap:12px;align-items:center}
.logo{width:54px;height:54px;flex:none;border-radius:50%;background:var(--a);color:var(--on);display:grid;place-items:center;font:600 20px "Reem Kufi";border:3px solid var(--hi)}
button,.btn{font:700 15px Tajawal,sans-serif;min-height:44px;padding:8px 16px;border-radius:12px;border:1px solid var(--a);background:transparent;color:var(--a);cursor:pointer;text-decoration:none;display:inline-flex;align-items:center;justify-content:center}
.main,button[aria-pressed=true]{background:var(--a);color:var(--on)}
:focus-visible{outline:3px solid var(--hi)}
.row{display:flex;gap:8px;flex-wrap:wrap}
.row>*{flex:1}
nav{position:fixed;bottom:0;inset-inline:0;background:var(--card);border-top:1px solid var(--line);display:flex;gap:6px;padding:8px 8px calc(8px + env(safe-area-inset-bottom,0px));z-index:5}
nav a{flex:1;border:0}
nav a[aria-current]{background:var(--a);color:var(--on)}
.page{display:none;gap:14px;grid-template-columns:repeat(auto-fit,minmax(min(100%,300px),1fr));align-items:start}
.page.on{display:grid}
.wide{grid-column:1/-1}
input,textarea,select{font:inherit;width:100%;padding:10px;border-radius:12px;border:1px solid var(--line);background:var(--bg);color:var(--ink)}
.answer{background:var(--bg);border-inline-start:4px solid var(--hi);padding:10px;border-radius:8px}
small{color:var(--mut)}
[hidden]{display:none!important}
.top{display:flex;justify-content:space-between;gap:8px}
header.card{border-top:6px solid var(--hi)}
#filters button{border-radius:30px}
dialog{width:min(92vw,420px);max-height:90vh;margin:auto;padding:14px;border:1px solid var(--line);border-radius:18px;background:var(--card);color:var(--ink)}
dialog::backdrop{background:#0009}
details{border:1px solid var(--line);border-radius:12px;margin-top:8px}
summary{padding:11px 14px;font-weight:700;cursor:pointer}
details>div{display:grid;gap:8px;padding:0 12px 12px}
</style>
</head>
<body>
<div class="wrap">
<div class="top"><button type="button" id="open">☰ القائمة</button><button type="button" id="me">تسجيل الدخول</button></div>
<header class="card">
 <div class="head"><div class="logo">CC</div><div><h1 style="font-size:1.25rem" dir="ltr">Craft and Click Arcana Amplify</h1><p>نساعدك توصل لما تريد</p></div></div>
 <div class="row" id="social"></div>
</header>

<section class="page" id="home">
 <div class="wide row" id="filters"></div>
 <input class="wide" id="q" type="search" placeholder="ابحث في المنشورات" aria-label="ابحث في المنشورات">
 <div class="wide page on" id="feed"></div>
 <p class="wide" id="none" hidden>لا توجد منشورات مطابقة. جرّب كلمة أخرى أو اختر «الكل».</p>
</section>

<section class="page" id="services"></section>

<section class="page" id="contact">
 <form class="card wide" id="form">
  <h2>أرسل استفسارك أو منشورك</h2>
  <input id="name" required placeholder="اسمك" aria-label="اسمك">
  <select id="type" aria-label="نوع الرسالة"><option>استفسار</option><option>طلب خدمة</option><option>اقتراح منشور</option></select>
  <textarea id="msg" rows="4" required placeholder="اكتب رسالتك" aria-label="رسالتك"></textarea>
  <button class="main">تجهيز الرسالة</button>
  <div id="ready" class="answer" hidden>
   <p id="status">انسخ رسالتك ثم ألصقها في المحادثة.</p>
   <textarea id="out" rows="4" readonly aria-label="الرسالة الجاهزة"></textarea>
   <div class="row"><button type="button" id="copy">نسخ الرسالة</button><a class="btn main" id="send" target="_blank" rel="noopener">فتح المحادثة</a></div>
  </div>
 </form>
</section>
</div>
<nav></nav>
<dialog id="menu">
<form method="dialog"><button>إغلاق</button></form>
<details><summary>القائمة</summary><div><a class="btn" href="#home">الرئيسية</a><a class="btn" href="#services">الخدمات</a><a class="btn" href="#contact">تواصل</a></div></details>
<details><summary>الفئات</summary><div id="cats"></div></details>
<details><summary>الأدوات</summary><div><input id="topic" placeholder="موضوع منشورك" aria-label="موضوع منشورك"><button type="button" id="hook">اقترح سؤال البداية</button><p id="hookOut" class="answer" hidden></p><textarea id="cap" placeholder="ألصق نص المنشور لعدّ حروفه" aria-label="نص المنشور"></textarea><strong id="count">0</strong></div></details>
<details><summary>الأضواء</summary><div><button type="button" data-th="light">فاتح</button><button type="button" data-th="dark">داكن</button></div></details>
<details><summary>سطح المكتب</summary><div><button type="button" id="desk">تبديل عرض سطح المكتب</button></div></details>
<details><summary>اللغات</summary><div><button type="button" data-l="-1">العربية</button><button type="button" data-l="0">Français</button><button type="button" data-l="1">English</button></div></details>
<details id="acc"><summary>حسابي</summary><div><input id="user" placeholder="اسمك" aria-label="اسمك"><button type="button" id="login" class="main">حفظ اسمي</button><button type="button" id="logout">مسح اسمي</button><small>يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.</small></div></details>
</dialog>

<script>
/* ضع روابطك هنا. رقم واتساب بالصيغة الدولية بدون + */
const WHATSAPP="";
const LINKS={"انستغرام":"https://www.instagram.com/craft_and_click_arcana_amplify/","فيسبوك":"","تيكتوك":"","يوتيوب":"","X":""};
/* لإضافة منشور جديد: انسخ سطرًا وعدّله */
const POSTS=[
 ["تسويق","لماذا يمرّ الناس على منشورك دون توقف؟","المشكلة غالبًا ليست في التصميم بل في أول سطر.","ابدأ بسؤال يمسّ مشكلة حقيقية لجمهورك، ثم قدّم الحل."],
 ["تصميم","هل كثرة الألوان تجذب أكثر؟","العكس: كلما زادت الألوان ضاعت الرسالة.","اختر لونًا أساسيًا ولونًا للتنبيه، وكرّرهما في كل منشوراتك."],
 ["توعية","وصلك رابط يعدك بجائزة، ماذا تفعل؟","أخطر الروابط قد تأتي من حساب صديق مخترق.","لا تُدخل كلمة السر، تأكد من صاحب الحساب، وفعّل التحقق بخطوتين."]];
const SERVICES=[["تصميم المنشورات","منشورات وكاروسيل بهوية موحدة لعلامتك."],["صناعة الريلز","فيديو يبدأ بسؤال، ثم مفاجأة، ثم الحل."],["هوية علامتك","ألوان وخطوط وأسلوب يميّزك."],["محتوى صفحاتك","أفكار وخطة نشر لفيسبوك وانستغرام."]];
const $=s=>document.querySelector(s);
const el=(t,p={},...c)=>{const e=Object.assign(document.createElement(t),p);e.append(...c);return e};
let saved={};try{saved=JSON.parse(localStorage.cc||"{}")||{}}catch(e){}
let filter="الكل";
for(const [n,u] of Object.entries(LINKS)) if(u)$("#social").append(el("a",{className:"btn",href:u,target:"_blank",rel:"noopener",textContent:n}));
if(WHATSAPP)$("#social").append(el("a",{className:"btn",href:"https://wa.me/"+WHATSAPP,target:"_blank",rel:"noopener",textContent:"واتساب"}));

function toggle(key,label,onLabel){
 const b=el("button",{type:"button"});
 const paint=()=>{b.textContent=saved[key]?onLabel:label;b.setAttribute("aria-pressed",!!saved[key])};
 b.onclick=()=>{saved[key]=!saved[key];try{localStorage.cc=JSON.stringify(saved)}catch(e){}paint();draw()};
 paint();return b;
}
const cards=POSTS.map(([tag,q,twist,fix],i)=>{
 const ans=el("div",{className:"answer",hidden:true},el("strong",{textContent:twist}),el("p",{textContent:fix}));
 const show=el("button",{type:"button",className:"main",textContent:"اكشف المفاجأة"});
 show.onclick=()=>{ans.hidden=!ans.hidden;show.textContent=ans.hidden?"اكشف المفاجأة":"إخفاء"};
 const ask=el("button",{type:"button",textContent:"علّق"});
 ask.onclick=()=>{$("#msg").value="تعليق على «"+q+"»: ";location.hash="contact"};
 const c=el("article",{className:"card"},el("small",{textContent:tag}),el("h2",{textContent:q}),show,ans,el("div",{className:"row"},toggle("l"+i,"أعجبني","أعجبك"),toggle("s"+i,"حفظ","محفوظ"),ask));
 $("#feed").append(c);return {c,tag,i,text:q+twist+fix};
});
function draw(){
 let n=0;
 for(const p of cards){const ok=(filter=="الكل"||(filter=="المحفوظات"?saved["s"+p.i]:p.tag==filter))&&p.text.includes($("#q").value.trim());p.c.hidden=!ok;n+=ok}
 $("#none").hidden=n>0;
}
["الكل","تسويق","تصميم","توعية","المحفوظات"].forEach(f=>{
 const b=el("button",{textContent:f});b.setAttribute("aria-pressed",f==filter);
 b.onclick=()=>{filter=f;for(const x of $("#filters").children)x.setAttribute("aria-pressed",x==b);draw()};
 $("#filters").append(b);
});
$("#q").oninput=draw;
for(const [t,d] of SERVICES){
 const b=el("button",{className:"main",textContent:"اطلب الخدمة"});
 b.onclick=()=>{$("#type").value="طلب خدمة";$("#msg").value="أريد خدمة: "+t;location.hash="contact"};
 $("#services").append(el("article",{className:"card"},el("h2",{textContent:t}),el("p",{textContent:d}),b));
}
$("#form").onsubmit=e=>{
 e.preventDefault();
 const text=$("#type").value+" من "+$("#name").value+":\n"+$("#msg").value;
 $("#out").value=text;$("#ready").hidden=false;
 $("#send").href=WHATSAPP?"https://wa.me/"+WHATSAPP+"?text="+encodeURIComponent(text):"https://ig.me/m/craft_and_click_arcana_amplify";
};
$("#copy").onclick=async()=>{
 try{await navigator.clipboard.writeText($("#out").value);$("#status").textContent="تم النسخ. افتح المحادثة وألصق الرسالة."}
 catch(e){$("#out").select();$("#status").textContent="حدّدنا النص، انسخه يدويًا."}
};
const tabs={home:"الرئيسية",services:"الخدمات",contact:"تواصل"};
for(const k in tabs)$("nav").append(el("a",{className:"btn",href:"#"+k,textContent:tabs[k]}));
function route(){
 const h=tabs[location.hash.slice(1)]?location.hash.slice(1):"home";
 for(const k in tabs)$("#"+k).classList.toggle("on",k==h);
 for(const a of $("nav").children)a.hash=="#"+h?a.setAttribute("aria-current","page"):a.removeAttribute("aria-current");
 scrollTo(0,0);
}
onhashchange=()=>{$("#menu").close();route()};route();draw();
const keep=()=>{try{localStorage.cc=JSON.stringify(saved)}catch(e){}};
const D={"☰ القائمة":["☰ Menu","☰ Menu"],"تسجيل الدخول":["Connexion","Sign in"],"إغلاق":["Fermer","Close"],"القائمة":["Menu","Menu"],"الرئيسية":["Accueil","Home"],"الخدمات":["Services","Services"],"تواصل":["Contact","Contact"],"الفئات":["Catégories","Categories"],"الأدوات":["Outils","Tools"],"الأضواء":["Éclairage","Lights"],"فاتح":["Clair","Light"],"داكن":["Sombre","Dark"],"سطح المكتب":["Vue bureau","Desktop view"],"تبديل عرض سطح المكتب":["Changer de vue","Switch view"],"اللغات":["Langues","Languages"],"حسابي":["Mon profil","My profile"],"حفظ اسمي":["Enregistrer","Save my name"],"مسح اسمي":["Effacer","Clear my name"],"يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.":["Votre nom reste sur cet appareil, sans mot de passe.","Your name stays on this device, no password."],"اقترح سؤال البداية":["Proposer une accroche","Suggest a hook"],"نساعدك توصل لما تريد":["Nous vous aidons à atteindre vos objectifs","We help you get where you want"],"الكل":["Tout","All"],"تسويق":["Marketing","Marketing"],"تصميم":["Design","Design"],"توعية":["Sensibilisation","Awareness"],"المحفوظات":["Enregistrés","Saved"],"اكشف المفاجأة":["Voir la surprise","Reveal the twist"],"إخفاء":["Masquer","Hide"],"أعجبني":["J’aime","Like"],"أعجبك":["Aimé","Liked"],"حفظ":["Enregistrer","Save"],"محفوظ":["Enregistré","Saved"],"علّق":["Commenter","Comment"],"اطلب الخدمة":["Commander","Order"],"تصميم المنشورات":["Design de publications","Post design"],"صناعة الريلز":["Création de Reels","Reels production"],"هوية علامتك":["Identité de marque","Brand identity"],"محتوى صفحاتك":["Contenu de vos pages","Page content"],"أرسل استفسارك أو منشورك":["Envoyez votre message","Send your message"],"تجهيز الرسالة":["Préparer le message","Prepare message"],"استفسار":["Question","Question"],"طلب خدمة":["Demande de service","Service request"],"اقتراح منشور":["Idée de publication","Post idea"],"نسخ الرسالة":["Copier","Copy"],"فتح المحادثة":["Ouvrir la discussion","Open chat"]};
let lang=saved.lang??-1;
function tr(){
 const w=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT);let n;
 while(n=w.nextNode()){
  if(n.parentNode.closest("script"))continue;
  if(n.nodeValue!==n._t)n._o=n.nodeValue;
  n._t=D[n._o]?.[lang]??n._o;
  if(n.nodeValue!==n._t)n.nodeValue=n._t;
 }
 document.documentElement.dir=lang<0?"rtl":"ltr";
}
new MutationObserver(tr).observe(document.body,{subtree:true,childList:true,characterData:true});
document.querySelectorAll("[data-l]").forEach(b=>b.onclick=()=>{lang=saved.lang=+b.dataset.l;keep();tr()});
const theme=t=>{if(t)document.documentElement.dataset.theme=t};theme(saved.th);
document.querySelectorAll("[data-th]").forEach(b=>b.onclick=()=>{saved.th=b.dataset.th;keep();theme(saved.th)});
let desk=false;$("#desk").onclick=()=>{desk=!desk;$("meta[name=viewport]").content=desk?"width=1100":"width=device-width, initial-scale=1, viewport-fit=cover";$("#menu").close()};
[...$("#filters").children].forEach(f=>{const b=el("button",{type:"button",textContent:f.textContent});b.onclick=()=>{f.click();location.hash="home";$("#menu").close()};$("#cats").append(b)});
$("#open").onclick=()=>$("#menu").showModal();
$("#me").onclick=()=>{$("#menu").showModal();$("#acc").open=true};
const hello=()=>{$("#name").value=$("#user").value=saved.user||""};hello();
$("#login").onclick=()=>{saved.user=$("#user").value.trim();keep();hello();$("#menu").close()};
$("#logout").onclick=()=>{delete saved.user;keep();hello()};
$("#hook").onclick=()=>{const t=$("#topic").value.trim();$("#hookOut").hidden=!t;$("#hookOut").textContent="لماذا يتعب كثيرون في «"+t+"» دون نتيجة؟"};
$("#cap").oninput=()=>$("#count").textContent=$("#cap").value.length;
tr();
</script>
</body>
</html>
<!doctype html>
<html lang="ar" dir="rtl">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Craft and Click Arcana Amplify</title>
<meta name="claude:search" content="موقع عربي بأسلوب شبكة اجتماعية لعلامة Craft and Click Arcana Amplify. يعرض منشورات تثقيفية وخدمات تصميم وتسويق ونموذج استفسار.">
<link href="https://fonts.googleapis.com/css2?family=Reem+Kufi:wght@600&family=Tajawal:wght@400;700&display=swap" rel="stylesheet">
<style>
:root{color-scheme:light;--bg:#edf4f3;--card:#fff;--ink:#102f33;--mut:#527075;--a:#086a70;--on:#fff;--hi:#ff7a59;--line:#cfe0df}
@media(prefers-color-scheme:dark){:root:not([data-theme=light]){color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}}
:root[data-theme=dark]{color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}
:root{box-sizing:border-box;padding:env(safe-area-inset-top,0) 0 env(safe-area-inset-bottom,0)}
*{box-sizing:inherit;margin:0}
body{background:var(--bg);color:var(--ink);font:16px/1.7 Tajawal,Tahoma,sans-serif;padding-bottom:80px}
h1,h2,h3{font-family:"Reem Kufi",Tajawal,sans-serif;line-height:1.4}
.wrap{max-width:1000px;margin:auto;padding:14px;display:grid;gap:14px}
.card{background:var(--card);border:1px solid var(--line);border-radius:18px;padding:16px;display:grid;gap:10px}
.head{display:flex;gap:12px;align-items:center}
.logo{width:54px;height:54px;flex:none;border-radius:50%;background:var(--a);color:var(--on);display:grid;place-items:center;font:600 20px "Reem Kufi";border:3px solid var(--hi)}
button,.btn{font:700 15px Tajawal,sans-serif;min-height:44px;padding:8px 16px;border-radius:12px;border:1px solid var(--a);background:transparent;color:var(--a);cursor:pointer;text-decoration:none;display:inline-flex;align-items:center;justify-content:center}
.main,button[aria-pressed=true]{background:var(--a);color:var(--on)}
:focus-visible{outline:3px solid var(--hi)}
.row{display:flex;gap:8px;flex-wrap:wrap}
.row>*{flex:1}
nav{position:fixed;bottom:0;inset-inline:0;background:var(--card);border-top:1px solid var(--line);display:flex;gap:6px;padding:8px 8px calc(8px + env(safe-area-inset-bottom,0px));z-index:5}
nav a{flex:1;border:0}
nav a[aria-current]{background:var(--a);color:var(--on)}
.page{display:none;gap:14px;grid-template-columns:repeat(auto-fit,minmax(min(100%,300px),1fr));align-items:start}
.page.on{display:grid}
.wide{grid-column:1/-1}
input,textarea,select{font:inherit;width:100%;padding:10px;border-radius:12px;border:1px solid var(--line);background:var(--bg);color:var(--ink)}
.answer{background:var(--bg);border-inline-start:4px solid var(--hi);padding:10px;border-radius:8px}
small{color:var(--mut)}
[hidden]{display:none!important}
.top{display:flex;justify-content:space-between;gap:8px}
header.card{border-top:6px solid var(--hi)}
#filters button{border-radius:30px}
dialog{width:min(92vw,420px);max-height:90vh;margin:auto;padding:14px;border:1px solid var(--line);border-radius:18px;background:var(--card);color:var(--ink)}
dialog::backdrop{background:#0009}
details{border:1px solid var(--line);border-radius:12px;margin-top:8px}
summary{padding:11px 14px;font-weight:700;cursor:pointer}
details>div{display:grid;gap:8px;padding:0 12px 12px}
</style>
</head>
<body>
<div class="wrap">
<div class="top"><button type="button" id="open">☰ القائمة</button><button type="button" id="me">تسجيل الدخول</button></div>
<header class="card">
 <div class="head"><div class="logo">CC</div><div><h1 style="font-size:1.25rem" dir="ltr">Craft and Click Arcana Amplify</h1><p>نساعدك توصل لما تريد</p></div></div>
 <div class="row" id="social"></div>
</header>

<section class="page" id="home">
 <div class="wide row" id="filters"></div>
 <input class="wide" id="q" type="search" placeholder="ابحث في المنشورات" aria-label="ابحث في المنشورات">
 <div class="wide page on" id="feed"></div>
 <p class="wide" id="none" hidden>لا توجد منشورات مطابقة. جرّب كلمة أخرى أو اختر «الكل».</p>
</section>

<section class="page" id="services"></section>

<section class="page" id="contact">
 <form class="card wide" id="form">
  <h2>أرسل استفسارك أو منشورك</h2>
  <input id="name" required placeholder="اسمك" aria-label="اسمك">
  <select id="type" aria-label="نوع الرسالة"><option>استفسار</option><option>طلب خدمة</option><option>اقتراح منشور</option></select>
  <textarea id="msg" rows="4" required placeholder="اكتب رسالتك" aria-label="رسالتك"></textarea>
  <button class="main">تجهيز الرسالة</button>
  <div id="ready" class="answer" hidden>
   <p id="status">انسخ رسالتك ثم ألصقها في المحادثة.</p>
   <textarea id="out" rows="4" readonly aria-label="الرسالة الجاهزة"></textarea>
   <div class="row"><button type="button" id="copy">نسخ الرسالة</button><a class="btn main" id="send" target="_blank" rel="noopener">فتح المحادثة</a></div>
  </div>
 </form>
</section>
</div>
<nav></nav>
<dialog id="menu">
<form method="dialog"><button>إغلاق</button></form>
<details><summary>القائمة</summary><div><a class="btn" href="#home">الرئيسية</a><a class="btn" href="#services">الخدمات</a><a class="btn" href="#contact">تواصل</a></div></details>
<details><summary>الفئات</summary><div id="cats"></div></details>
<details><summary>الأدوات</summary><div><input id="topic" placeholder="موضوع منشورك" aria-label="موضوع منشورك"><button type="button" id="hook">اقترح سؤال البداية</button><p id="hookOut" class="answer" hidden></p><textarea id="cap" placeholder="ألصق نص المنشور لعدّ حروفه" aria-label="نص المنشور"></textarea><strong id="count">0</strong></div></details>
<details><summary>الأضواء</summary><div><button type="button" data-th="light">فاتح</button><button type="button" data-th="dark">داكن</button></div></details>
<details><summary>سطح المكتب</summary><div><button type="button" id="desk">تبديل عرض سطح المكتب</button></div></details>
<details><summary>اللغات</summary><div><button type="button" data-l="-1">العربية</button><button type="button" data-l="0">Français</button><button type="button" data-l="1">English</button></div></details>
<details id="acc"><summary>حسابي</summary><div><input id="user" placeholder="اسمك" aria-label="اسمك"><button type="button" id="login" class="main">حفظ اسمي</button><button type="button" id="logout">مسح اسمي</button><small>يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.</small></div></details>
</dialog>

<script>
/* ضع روابطك هنا. رقم واتساب بالصيغة الدولية بدون + */
const WHATSAPP="";
const LINKS={"انستغرام":"https://www.instagram.com/craft_and_click_arcana_amplify/","فيسبوك":"","تيكتوك":"","يوتيوب":"","X":""};
/* لإضافة منشور جديد: انسخ سطرًا وعدّله */
const POSTS=[
 ["تسويق","لماذا يمرّ الناس على منشورك دون توقف؟","المشكلة غالبًا ليست في التصميم بل في أول سطر.","ابدأ بسؤال يمسّ مشكلة حقيقية لجمهورك، ثم قدّم الحل."],
 ["تصميم","هل كثرة الألوان تجذب أكثر؟","العكس: كلما زادت الألوان ضاعت الرسالة.","اختر لونًا أساسيًا ولونًا للتنبيه، وكرّرهما في كل منشوراتك."],
 ["توعية","وصلك رابط يعدك بجائزة، ماذا تفعل؟","أخطر الروابط قد تأتي من حساب صديق مخترق.","لا تُدخل كلمة السر، تأكد من صاحب الحساب، وفعّل التحقق بخطوتين."]];
const SERVICES=[["تصميم المنشورات","منشورات وكاروسيل بهوية موحدة لعلامتك."],["صناعة الريلز","فيديو يبدأ بسؤال، ثم مفاجأة، ثم الحل."],["هوية علامتك","ألوان وخطوط وأسلوب يميّزك."],["محتوى صفحاتك","أفكار وخطة نشر لفيسبوك وانستغرام."]];
const $=s=>document.querySelector(s);
const el=(t,p={},...c)=>{const e=Object.assign(document.createElement(t),p);e.append(...c);return e};
let saved={};try{saved=JSON.parse(localStorage.cc||"{}")||{}}catch(e){}
let filter="الكل";
for(const [n,u] of Object.entries(LINKS)) if(u)$("#social").append(el("a",{className:"btn",href:u,target:"_blank",rel:"noopener",textContent:n}));
if(WHATSAPP)$("#social").append(el("a",{className:"btn",href:"https://wa.me/"+WHATSAPP,target:"_blank",rel:"noopener",textContent:"واتساب"}));

function toggle(key,label,onLabel){
 const b=el("button",{type:"button"});
 const paint=()=>{b.textContent=saved[key]?onLabel:label;b.setAttribute("aria-pressed",!!saved[key])};
 b.onclick=()=>{saved[key]=!saved[key];try{localStorage.cc=JSON.stringify(saved)}catch(e){}paint();draw()};
 paint();return b;
}
const cards=POSTS.map(([tag,q,twist,fix],i)=>{
 const ans=el("div",{className:"answer",hidden:true},el("strong",{textContent:twist}),el("p",{textContent:fix}));
 const show=el("button",{type:"button",className:"main",textContent:"اكشف المفاجأة"});
 show.onclick=()=>{ans.hidden=!ans.hidden;show.textContent=ans.hidden?"اكشف المفاجأة":"إخفاء"};
 const ask=el("button",{type:"button",textContent:"علّق"});
 ask.onclick=()=>{$("#msg").value="تعليق على «"+q+"»: ";location.hash="contact"};
 const c=el("article",{className:"card"},el("small",{textContent:tag}),el("h2",{textContent:q}),show,ans,el("div",{className:"row"},toggle("l"+i,"أعجبني","أعجبك"),toggle("s"+i,"حفظ","محفوظ"),ask));
 $("#feed").append(c);return {c,tag,i,text:q+twist+fix};
});
function draw(){
 let n=0;
 for(const p of cards){const ok=(filter=="الكل"||(filter=="المحفوظات"?saved["s"+p.i]:p.tag==filter))&&p.text.includes($("#q").value.trim());p.c.hidden=!ok;n+=ok}
 $("#none").hidden=n>0;
}
["الكل","تسويق","تصميم","توعية","المحفوظات"].forEach(f=>{
 const b=el("button",{textContent:f});b.setAttribute("aria-pressed",f==filter);
 b.onclick=()=>{filter=f;for(const x of $("#filters").children)x.setAttribute("aria-pressed",x==b);draw()};
 $("#filters").append(b);
});
$("#q").oninput=draw;
for(const [t,d] of SERVICES){
 const b=el("button",{className:"main",textContent:"اطلب الخدمة"});
 b.onclick=()=>{$("#type").value="طلب خدمة";$("#msg").value="أريد خدمة: "+t;location.hash="contact"};
 $("#services").append(el("article",{className:"card"},el("h2",{textContent:t}),el("p",{textContent:d}),b));
}
$("#form").onsubmit=e=>{
 e.preventDefault();
 const text=$("#type").value+" من "+$("#name").value+":\n"+$("#msg").value;
 $("#out").value=text;$("#ready").hidden=false;
 $("#send").href=WHATSAPP?"https://wa.me/"+WHATSAPP+"?text="+encodeURIComponent(text):"https://ig.me/m/craft_and_click_arcana_amplify";
};
$("#copy").onclick=async()=>{
 try{await navigator.clipboard.writeText($("#out").value);$("#status").textContent="تم النسخ. افتح المحادثة وألصق الرسالة."}
 catch(e){$("#out").select();$("#status").textContent="حدّدنا النص، انسخه يدويًا."}
};
const tabs={home:"الرئيسية",services:"الخدمات",contact:"تواصل"};
for(const k in tabs)$("nav").append(el("a",{className:"btn",href:"#"+k,textContent:tabs[k]}));
function route(){
 const h=tabs[location.hash.slice(1)]?location.hash.slice(1):"home";
 for(const k in tabs)$("#"+k).classList.toggle("on",k==h);
 for(const a of $("nav").children)a.hash=="#"+h?a.setAttribute("aria-current","page"):a.removeAttribute("aria-current");
 scrollTo(0,0);
}
onhashchange=()=>{$("#menu").close();route()};route();draw();
const keep=()=>{try{localStorage.cc=JSON.stringify(saved)}catch(e){}};
const D={"☰ القائمة":["☰ Menu","☰ Menu"],"تسجيل الدخول":["Connexion","Sign in"],"إغلاق":["Fermer","Close"],"القائمة":["Menu","Menu"],"الرئيسية":["Accueil","Home"],"الخدمات":["Services","Services"],"تواصل":["Contact","Contact"],"الفئات":["Catégories","Categories"],"الأدوات":["Outils","Tools"],"الأضواء":["Éclairage","Lights"],"فاتح":["Clair","Light"],"داكن":["Sombre","Dark"],"سطح المكتب":["Vue bureau","Desktop view"],"تبديل عرض سطح المكتب":["Changer de vue","Switch view"],"اللغات":["Langues","Languages"],"حسابي":["Mon profil","My profile"],"حفظ اسمي":["Enregistrer","Save my name"],"مسح اسمي":["Effacer","Clear my name"],"يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.":["Votre nom reste sur cet appareil, sans mot de passe.","Your name stays on this device, no password."],"اقترح سؤال البداية":["Proposer une accroche","Suggest a hook"],"نساعدك توصل لما تريد":["Nous vous aidons à atteindre vos objectifs","We help you get where you want"],"الكل":["Tout","All"],"تسويق":["Marketing","Marketing"],"تصميم":["Design","Design"],"توعية":["Sensibilisation","Awareness"],"المحفوظات":["Enregistrés","Saved"],"اكشف المفاجأة":["Voir la surprise","Reveal the twist"],"إخفاء":["Masquer","Hide"],"أعجبني":["J’aime","Like"],"أعجبك":["Aimé","Liked"],"حفظ":["Enregistrer","Save"],"محفوظ":["Enregistré","Saved"],"علّق":["Commenter","Comment"],"اطلب الخدمة":["Commander","Order"],"تصميم المنشورات":["Design de publications","Post design"],"صناعة الريلز":["Création de Reels","Reels production"],"هوية علامتك":["Identité de marque","Brand identity"],"محتوى صفحاتك":["Contenu de vos pages","Page content"],"أرسل استفسارك أو منشورك":["Envoyez votre message","Send your message"],"تجهيز الرسالة":["Préparer le message","Prepare message"],"استفسار":["Question","Question"],"طلب خدمة":["Demande de service","Service request"],"اقتراح منشور":["Idée de publication","Post idea"],"نسخ الرسالة":["Copier","Copy"],"فتح المحادثة":["Ouvrir la discussion","Open chat"]};
let lang=saved.lang??-1;
function tr(){
 const w=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT);let n;
 while(n=w.nextNode()){
  if(n.parentNode.closest("script"))continue;
  if(n.nodeValue!==n._t)n._o=n.nodeValue;
  n._t=D[n._o]?.[lang]??n._o;
  if(n.nodeValue!==n._t)n.nodeValue=n._t;
 }
 document.documentElement.dir=lang<0?"rtl":"ltr";
}
new MutationObserver(tr).observe(document.body,{subtree:true,childList:true,characterData:true});
document.querySelectorAll("[data-l]").forEach(b=>b.onclick=()=>{lang=saved.lang=+b.dataset.l;keep();tr()});
const theme=t=>{if(t)document.documentElement.dataset.theme=t};theme(saved.th);
document.querySelectorAll("[data-th]").forEach(b=>b.onclick=()=>{saved.th=b.dataset.th;keep();theme(saved.th)});
let desk=false;$("#desk").onclick=()=>{desk=!desk;$("meta[name=viewport]").content=desk?"width=1100":"width=device-width, initial-scale=1, viewport-fit=cover";$("#menu").close()};
[...$("#filters").children].forEach(f=>{const b=el("button",{type:"button",textContent:f.textContent});b.onclick=()=>{f.click();location.hash="home";$("#menu").close()};$("#cats").append(b)});
$("#open").onclick=()=>$("#menu").showModal();
$("#me").onclick=()=>{$("#menu").showModal();$("#acc").open=true};
const hello=()=>{$("#name").value=$("#user").value=saved.user||""};hello();
$("#login").onclick=()=>{saved.user=$("#user").value.trim();keep();hello();$("#menu").close()};
$("#logout").onclick=()=>{delete saved.user;keep();hello()};
$("#hook").onclick=()=>{const t=$("#topic").value.trim();$("#hookOut").hidden=!t;$("#hookOut").textContent="لماذا يتعب كثيرون في «"+t+"» دون نتيجة؟"};
$("#cap").oninput=()=>$("#count").textContent=$("#cap").value.length;
tr();
</script>
</body>
</html>
<!doctype html>
<html lang="ar" dir="rtl">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Craft and Click Arcana Amplify</title>
<meta name="claude:search" content="موقع عربي بأسلوب شبكة اجتماعية لعلامة Craft and Click Arcana Amplify. يعرض منشورات تثقيفية وخدمات تصميم وتسويق ونموذج استفسار.">
<link href="https://fonts.googleapis.com/css2?family=Reem+Kufi:wght@600&family=Tajawal:wght@400;700&display=swap" rel="stylesheet">
<style>
:root{color-scheme:light;--bg:#edf4f3;--card:#fff;--ink:#102f33;--mut:#527075;--a:#086a70;--on:#fff;--hi:#ff7a59;--line:#cfe0df}
@media(prefers-color-scheme:dark){:root:not([data-theme=light]){color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}}
:root[data-theme=dark]{color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}
:root{box-sizing:border-box;padding:env(safe-area-inset-top,0) 0 env(safe-area-inset-bottom,0)}
*{box-sizing:inherit;margin:0}
body{background:var(--bg);color:var(--ink);font:16px/1.7 Tajawal,Tahoma,sans-serif;padding-bottom:80px}
h1,h2,h3{font-family:"Reem Kufi",Tajawal,sans-serif;line-height:1.4}
.wrap{max-width:1000px;margin:auto;padding:14px;display:grid;gap:14px}
.card{background:var(--card);border:1px solid var(--line);border-radius:18px;padding:16px;display:grid;gap:10px}
.head{display:flex;gap:12px;align-items:center}
.logo{width:54px;height:54px;flex:none;border-radius:50%;background:var(--a);color:var(--on);display:grid;place-items:center;font:600 20px "Reem Kufi";border:3px solid var(--hi)}
button,.btn{font:700 15px Tajawal,sans-serif;min-height:44px;padding:8px 16px;border-radius:12px;border:1px solid var(--a);background:transparent;color:var(--a);cursor:pointer;text-decoration:none;display:inline-flex;align-items:center;justify-content:center}
.main,button[aria-pressed=true]{background:var(--a);color:var(--on)}
:focus-visible{outline:3px solid var(--hi)}
.row{display:flex;gap:8px;flex-wrap:wrap}
.row>*{flex:1}
nav{position:fixed;bottom:0;inset-inline:0;background:var(--card);border-top:1px solid var(--line);display:flex;gap:6px;padding:8px 8px calc(8px + env(safe-area-inset-bottom,0px));z-index:5}
nav a{flex:1;border:0}
nav a[aria-current]{background:var(--a);color:var(--on)}
.page{display:none;gap:14px;grid-template-columns:repeat(auto-fit,minmax(min(100%,300px),1fr));align-items:start}
.page.on{display:grid}
.wide{grid-column:1/-1}
input,textarea,select{font:inherit;width:100%;padding:10px;border-radius:12px;border:1px solid var(--line);background:var(--bg);color:var(--ink)}
.answer{background:var(--bg);border-inline-start:4px solid var(--hi);padding:10px;border-radius:8px}
small{color:var(--mut)}
[hidden]{display:none!important}
.top{display:flex;justify-content:space-between;gap:8px}
header.card{border-top:6px solid var(--hi)}
#filters button{border-radius:30px}
dialog{width:min(92vw,420px);max-height:90vh;margin:auto;padding:14px;border:1px solid var(--line);border-radius:18px;background:var(--card);color:var(--ink)}
dialog::backdrop{background:#0009}
details{border:1px solid var(--line);border-radius:12px;margin-top:8px}
summary{padding:11px 14px;font-weight:700;cursor:pointer}
details>div{display:grid;gap:8px;padding:0 12px 12px}
</style>
</head>
<body>
<div class="wrap">
<div class="top"><button type="button" id="open">☰ القائمة</button><button type="button" id="me">تسجيل الدخول</button></div>
<header class="card">
 <div class="head"><div class="logo">CC</div><div><h1 style="font-size:1.25rem" dir="ltr">Craft and Click Arcana Amplify</h1><p>نساعدك توصل لما تريد</p></div></div>
 <div class="row" id="social"></div>
</header>

<section class="page" id="home">
 <div class="wide row" id="filters"></div>
 <input class="wide" id="q" type="search" placeholder="ابحث في المنشورات" aria-label="ابحث في المنشورات">
 <div class="wide page on" id="feed"></div>
 <p class="wide" id="none" hidden>لا توجد منشورات مطابقة. جرّب كلمة أخرى أو اختر «الكل».</p>
</section>

<section class="page" id="services"></section>

<section class="page" id="contact">
 <form class="card wide" id="form">
  <h2>أرسل استفسارك أو منشورك</h2>
  <input id="name" required placeholder="اسمك" aria-label="اسمك">
  <select id="type" aria-label="نوع الرسالة"><option>استفسار</option><option>طلب خدمة</option><option>اقتراح منشور</option></select>
  <textarea id="msg" rows="4" required placeholder="اكتب رسالتك" aria-label="رسالتك"></textarea>
  <button class="main">تجهيز الرسالة</button>
  <div id="ready" class="answer" hidden>
   <p id="status">انسخ رسالتك ثم ألصقها في المحادثة.</p>
   <textarea id="out" rows="4" readonly aria-label="الرسالة الجاهزة"></textarea>
   <div class="row"><button type="button" id="copy">نسخ الرسالة</button><a class="btn main" id="send" target="_blank" rel="noopener">فتح المحادثة</a></div>
  </div>
 </form>
</section>
</div>
<nav></nav>
<dialog id="menu">
<form method="dialog"><button>إغلاق</button></form>
<details><summary>القائمة</summary><div><a class="btn" href="#home">الرئيسية</a><a class="btn" href="#services">الخدمات</a><a class="btn" href="#contact">تواصل</a></div></details>
<details><summary>الفئات</summary><div id="cats"></div></details>
<details><summary>الأدوات</summary><div><input id="topic" placeholder="موضوع منشورك" aria-label="موضوع منشورك"><button type="button" id="hook">اقترح سؤال البداية</button><p id="hookOut" class="answer" hidden></p><textarea id="cap" placeholder="ألصق نص المنشور لعدّ حروفه" aria-label="نص المنشور"></textarea><strong id="count">0</strong></div></details>
<details><summary>الأضواء</summary><div><button type="button" data-th="light">فاتح</button><button type="button" data-th="dark">داكن</button></div></details>
<details><summary>سطح المكتب</summary><div><button type="button" id="desk">تبديل عرض سطح المكتب</button></div></details>
<details><summary>اللغات</summary><div><button type="button" data-l="-1">العربية</button><button type="button" data-l="0">Français</button><button type="button" data-l="1">English</button></div></details>
<details id="acc"><summary>حسابي</summary><div><input id="user" placeholder="اسمك" aria-label="اسمك"><button type="button" id="login" class="main">حفظ اسمي</button><button type="button" id="logout">مسح اسمي</button><small>يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.</small></div></details>
</dialog>

<script>
/* ضع روابطك هنا. رقم واتساب بالصيغة الدولية بدون + */
const WHATSAPP="";
const LINKS={"انستغرام":"https://www.instagram.com/craft_and_click_arcana_amplify/","فيسبوك":"","تيكتوك":"","يوتيوب":"","X":""};
/* لإضافة منشور جديد: انسخ سطرًا وعدّله */
const POSTS=[
 ["تسويق","لماذا يمرّ الناس على منشورك دون توقف؟","المشكلة غالبًا ليست في التصميم بل في أول سطر.","ابدأ بسؤال يمسّ مشكلة حقيقية لجمهورك، ثم قدّم الحل."],
 ["تصميم","هل كثرة الألوان تجذب أكثر؟","العكس: كلما زادت الألوان ضاعت الرسالة.","اختر لونًا أساسيًا ولونًا للتنبيه، وكرّرهما في كل منشوراتك."],
 ["توعية","وصلك رابط يعدك بجائزة، ماذا تفعل؟","أخطر الروابط قد تأتي من حساب صديق مخترق.","لا تُدخل كلمة السر، تأكد من صاحب الحساب، وفعّل التحقق بخطوتين."]];
const SERVICES=[["تصميم المنشورات","منشورات وكاروسيل بهوية موحدة لعلامتك."],["صناعة الريلز","فيديو يبدأ بسؤال، ثم مفاجأة، ثم الحل."],["هوية علامتك","ألوان وخطوط وأسلوب يميّزك."],["محتوى صفحاتك","أفكار وخطة نشر لفيسبوك وانستغرام."]];
const $=s=>document.querySelector(s);
const el=(t,p={},...c)=>{const e=Object.assign(document.createElement(t),p);e.append(...c);return e};
let saved={};try{saved=JSON.parse(localStorage.cc||"{}")||{}}catch(e){}
let filter="الكل";
for(const [n,u] of Object.entries(LINKS)) if(u)$("#social").append(el("a",{className:"btn",href:u,target:"_blank",rel:"noopener",textContent:n}));
if(WHATSAPP)$("#social").append(el("a",{className:"btn",href:"https://wa.me/"+WHATSAPP,target:"_blank",rel:"noopener",textContent:"واتساب"}));

function toggle(key,label,onLabel){
 const b=el("button",{type:"button"});
 const paint=()=>{b.textContent=saved[key]?onLabel:label;b.setAttribute("aria-pressed",!!saved[key])};
 b.onclick=()=>{saved[key]=!saved[key];try{localStorage.cc=JSON.stringify(saved)}catch(e){}paint();draw()};
 paint();return b;
}
const cards=POSTS.map(([tag,q,twist,fix],i)=>{
 const ans=el("div",{className:"answer",hidden:true},el("strong",{textContent:twist}),el("p",{textContent:fix}));
 const show=el("button",{type:"button",className:"main",textContent:"اكشف المفاجأة"});
 show.onclick=()=>{ans.hidden=!ans.hidden;show.textContent=ans.hidden?"اكشف المفاجأة":"إخفاء"};
 const ask=el("button",{type:"button",textContent:"علّق"});
 ask.onclick=()=>{$("#msg").value="تعليق على «"+q+"»: ";location.hash="contact"};
 const c=el("article",{className:"card"},el("small",{textContent:tag}),el("h2",{textContent:q}),show,ans,el("div",{className:"row"},toggle("l"+i,"أعجبني","أعجبك"),toggle("s"+i,"حفظ","محفوظ"),ask));
 $("#feed").append(c);return {c,tag,i,text:q+twist+fix};
});
function draw(){
 let n=0;
 for(const p of cards){const ok=(filter=="الكل"||(filter=="المحفوظات"?saved["s"+p.i]:p.tag==filter))&&p.text.includes($("#q").value.trim());p.c.hidden=!ok;n+=ok}
 $("#none").hidden=n>0;
}
["الكل","تسويق","تصميم","توعية","المحفوظات"].forEach(f=>{
 const b=el("button",{textContent:f});b.setAttribute("aria-pressed",f==filter);
 b.onclick=()=>{filter=f;for(const x of $("#filters").children)x.setAttribute("aria-pressed",x==b);draw()};
 $("#filters").append(b);
});
$("#q").oninput=draw;
for(const [t,d] of SERVICES){
 const b=el("button",{className:"main",textContent:"اطلب الخدمة"});
 b.onclick=()=>{$("#type").value="طلب خدمة";$("#msg").value="أريد خدمة: "+t;location.hash="contact"};
 $("#services").append(el("article",{className:"card"},el("h2",{textContent:t}),el("p",{textContent:d}),b));
}
$("#form").onsubmit=e=>{
 e.preventDefault();
 const text=$("#type").value+" من "+$("#name").value+":\n"+$("#msg").value;
 $("#out").value=text;$("#ready").hidden=false;
 $("#send").href=WHATSAPP?"https://wa.me/"+WHATSAPP+"?text="+encodeURIComponent(text):"https://ig.me/m/craft_and_click_arcana_amplify";
};
$("#copy").onclick=async()=>{
 try{await navigator.clipboard.writeText($("#out").value);$("#status").textContent="تم النسخ. افتح المحادثة وألصق الرسالة."}
 catch(e){$("#out").select();$("#status").textContent="حدّدنا النص، انسخه يدويًا."}
};
const tabs={home:"الرئيسية",services:"الخدمات",contact:"تواصل"};
for(const k in tabs)$("nav").append(el("a",{className:"btn",href:"#"+k,textContent:tabs[k]}));
function route(){
 const h=tabs[location.hash.slice(1)]?location.hash.slice(1):"home";
 for(const k in tabs)$("#"+k).classList.toggle("on",k==h);
 for(const a of $("nav").children)a.hash=="#"+h?a.setAttribute("aria-current","page"):a.removeAttribute("aria-current");
 scrollTo(0,0);
}
onhashchange=()=>{$("#menu").close();route()};route();draw();
const keep=()=>{try{localStorage.cc=JSON.stringify(saved)}catch(e){}};
const D={"☰ القائمة":["☰ Menu","☰ Menu"],"تسجيل الدخول":["Connexion","Sign in"],"إغلاق":["Fermer","Close"],"القائمة":["Menu","Menu"],"الرئيسية":["Accueil","Home"],"الخدمات":["Services","Services"],"تواصل":["Contact","Contact"],"الفئات":["Catégories","Categories"],"الأدوات":["Outils","Tools"],"الأضواء":["Éclairage","Lights"],"فاتح":["Clair","Light"],"داكن":["Sombre","Dark"],"سطح المكتب":["Vue bureau","Desktop view"],"تبديل عرض سطح المكتب":["Changer de vue","Switch view"],"اللغات":["Langues","Languages"],"حسابي":["Mon profil","My profile"],"حفظ اسمي":["Enregistrer","Save my name"],"مسح اسمي":["Effacer","Clear my name"],"يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.":["Votre nom reste sur cet appareil, sans mot de passe.","Your name stays on this device, no password."],"اقترح سؤال البداية":["Proposer une accroche","Suggest a hook"],"نساعدك توصل لما تريد":["Nous vous aidons à atteindre vos objectifs","We help you get where you want"],"الكل":["Tout","All"],"تسويق":["Marketing","Marketing"],"تصميم":["Design","Design"],"توعية":["Sensibilisation","Awareness"],"المحفوظات":["Enregistrés","Saved"],"اكشف المفاجأة":["Voir la surprise","Reveal the twist"],"إخفاء":["Masquer","Hide"],"أعجبني":["J’aime","Like"],"أعجبك":["Aimé","Liked"],"حفظ":["Enregistrer","Save"],"محفوظ":["Enregistré","Saved"],"علّق":["Commenter","Comment"],"اطلب الخدمة":["Commander","Order"],"تصميم المنشورات":["Design de publications","Post design"],"صناعة الريلز":["Création de Reels","Reels production"],"هوية علامتك":["Identité de marque","Brand identity"],"محتوى صفحاتك":["Contenu de vos pages","Page content"],"أرسل استفسارك أو منشورك":["Envoyez votre message","Send your message"],"تجهيز الرسالة":["Préparer le message","Prepare message"],"استفسار":["Question","Question"],"طلب خدمة":["Demande de service","Service request"],"اقتراح منشور":["Idée de publication","Post idea"],"نسخ الرسالة":["Copier","Copy"],"فتح المحادثة":["Ouvrir la discussion","Open chat"]};
let lang=saved.lang??-1;
function tr(){
 const w=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT);let n;
 while(n=w.nextNode()){
  if(n.parentNode.closest("script"))continue;
  if(n.nodeValue!==n._t)n._o=n.nodeValue;
  n._t=D[n._o]?.[lang]??n._o;
  if(n.nodeValue!==n._t)n.nodeValue=n._t;
 }
 document.documentElement.dir=lang<0?"rtl":"ltr";
}
new MutationObserver(tr).observe(document.body,{subtree:true,childList:true,characterData:true});
document.querySelectorAll("[data-l]").forEach(b=>b.onclick=()=>{lang=saved.lang=+b.dataset.l;keep();tr()});
const theme=t=>{if(t)document.documentElement.dataset.theme=t};theme(saved.th);
document.querySelectorAll("[data-th]").forEach(b=>b.onclick=()=>{saved.th=b.dataset.th;keep();theme(saved.th)});
let desk=false;$("#desk").onclick=()=>{desk=!desk;$("meta[name=viewport]").content=desk?"width=1100":"width=device-width, initial-scale=1, viewport-fit=cover";$("#menu").close()};
[...$("#filters").children].forEach(f=>{const b=el("button",{type:"button",textContent:f.textContent});b.onclick=()=>{f.click();location.hash="home";$("#menu").close()};$("#cats").append(b)});
$("#open").onclick=()=>$("#menu").showModal();
$("#me").onclick=()=>{$("#menu").showModal();$("#acc").open=true};
const hello=()=>{$("#name").value=$("#user").value=saved.user||""};hello();
$("#login").onclick=()=>{saved.user=$("#user").value.trim();keep();hello();$("#menu").close()};
$("#logout").onclick=()=>{delete saved.user;keep();hello()};
$("#hook").onclick=()=>{const t=$("#topic").value.trim();$("#hookOut").hidden=!t;$("#hookOut").textContent="لماذا يتعب كثيرون في «"+t+"» دون نتيجة؟"};
$("#cap").oninput=()=>$("#count").textContent=$("#cap").value.length;
tr();
</script>
</body>
</html>
<!doctype html>
<html lang="ar" dir="rtl">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Craft and Click Arcana Amplify</title>
<meta name="claude:search" content="موقع عربي بأسلوب شبكة اجتماعية لعلامة Craft and Click Arcana Amplify. يعرض منشورات تثقيفية وخدمات تصميم وتسويق ونموذج استفسار.">
<link href="https://fonts.googleapis.com/css2?family=Reem+Kufi:wght@600&family=Tajawal:wght@400;700&display=swap" rel="stylesheet">
<style>
:root{color-scheme:light;--bg:#edf4f3;--card:#fff;--ink:#102f33;--mut:#527075;--a:#086a70;--on:#fff;--hi:#ff7a59;--line:#cfe0df}
@media(prefers-color-scheme:dark){:root:not([data-theme=light]){color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}}
:root[data-theme=dark]{color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}
:root{box-sizing:border-box;padding:env(safe-area-inset-top,0) 0 env(safe-area-inset-bottom,0)}
*{box-sizing:inherit;margin:0}
body{background:var(--bg);color:var(--ink);font:16px/1.7 Tajawal,Tahoma,sans-serif;padding-bottom:80px}
h1,h2,h3{font-family:"Reem Kufi",Tajawal,sans-serif;line-height:1.4}
.wrap{max-width:1000px;margin:auto;padding:14px;display:grid;gap:14px}
.card{background:var(--card);border:1px solid var(--line);border-radius:18px;padding:16px;display:grid;gap:10px}
.head{display:flex;gap:12px;align-items:center}
.logo{width:54px;height:54px;flex:none;border-radius:50%;background:var(--a);color:var(--on);display:grid;place-items:center;font:600 20px "Reem Kufi";border:3px solid var(--hi)}
button,.btn{font:700 15px Tajawal,sans-serif;min-height:44px;padding:8px 16px;border-radius:12px;border:1px solid var(--a);background:transparent;color:var(--a);cursor:pointer;text-decoration:none;display:inline-flex;align-items:center;justify-content:center}
.main,button[aria-pressed=true]{background:var(--a);color:var(--on)}
:focus-visible{outline:3px solid var(--hi)}
.row{display:flex;gap:8px;flex-wrap:wrap}
.row>*{flex:1}
nav{position:fixed;bottom:0;inset-inline:0;background:var(--card);border-top:1px solid var(--line);display:flex;gap:6px;padding:8px 8px calc(8px + env(safe-area-inset-bottom,0px));z-index:5}
nav a{flex:1;border:0}
nav a[aria-current]{background:var(--a);color:var(--on)}
.page{display:none;gap:14px;grid-template-columns:repeat(auto-fit,minmax(min(100%,300px),1fr));align-items:start}
.page.on{display:grid}
.wide{grid-column:1/-1}
input,textarea,select{font:inherit;width:100%;padding:10px;border-radius:12px;border:1px solid var(--line);background:var(--bg);color:var(--ink)}
.answer{background:var(--bg);border-inline-start:4px solid var(--hi);padding:10px;border-radius:8px}
small{color:var(--mut)}
[hidden]{display:none!important}
.top{display:flex;justify-content:space-between;gap:8px}
header.card{border-top:6px solid var(--hi)}
#filters button{border-radius:30px}
dialog{width:min(92vw,420px);max-height:90vh;margin:auto;padding:14px;border:1px solid var(--line);border-radius:18px;background:var(--card);color:var(--ink)}
dialog::backdrop{background:#0009}
details{border:1px solid var(--line);border-radius:12px;margin-top:8px}
summary{padding:11px 14px;font-weight:700;cursor:pointer}
details>div{display:grid;gap:8px;padding:0 12px 12px}
</style>
</head>
<body>
<div class="wrap">
<div class="top"><button type="button" id="open">☰ القائمة</button><button type="button" id="me">تسجيل الدخول</button></div>
<header class="card">
 <div class="head"><div class="logo">CC</div><div><h1 style="font-size:1.25rem" dir="ltr">Craft and Click Arcana Amplify</h1><p>نساعدك توصل لما تريد</p></div></div>
 <div class="row" id="social"></div>
</header>

<section class="page" id="home">
 <div class="wide row" id="filters"></div>
 <input class="wide" id="q" type="search" placeholder="ابحث في المنشورات" aria-label="ابحث في المنشورات">
 <div class="wide page on" id="feed"></div>
 <p class="wide" id="none" hidden>لا توجد منشورات مطابقة. جرّب كلمة أخرى أو اختر «الكل».</p>
</section>

<section class="page" id="services"></section>

<section class="page" id="contact">
 <form class="card wide" id="form">
  <h2>أرسل استفسارك أو منشورك</h2>
  <input id="name" required placeholder="اسمك" aria-label="اسمك">
  <select id="type" aria-label="نوع الرسالة"><option>استفسار</option><option>طلب خدمة</option><option>اقتراح منشور</option></select>
  <textarea id="msg" rows="4" required placeholder="اكتب رسالتك" aria-label="رسالتك"></textarea>
  <button class="main">تجهيز الرسالة</button>
  <div id="ready" class="answer" hidden>
   <p id="status">انسخ رسالتك ثم ألصقها في المحادثة.</p>
   <textarea id="out" rows="4" readonly aria-label="الرسالة الجاهزة"></textarea>
   <div class="row"><button type="button" id="copy">نسخ الرسالة</button><a class="btn main" id="send" target="_blank" rel="noopener">فتح المحادثة</a></div>
  </div>
 </form>
</section>
</div>
<nav></nav>
<dialog id="menu">
<form method="dialog"><button>إغلاق</button></form>
<details><summary>القائمة</summary><div><a class="btn" href="#home">الرئيسية</a><a class="btn" href="#services">الخدمات</a><a class="btn" href="#contact">تواصل</a></div></details>
<details><summary>الفئات</summary><div id="cats"></div></details>
<details><summary>الأدوات</summary><div><input id="topic" placeholder="موضوع منشورك" aria-label="موضوع منشورك"><button type="button" id="hook">اقترح سؤال البداية</button><p id="hookOut" class="answer" hidden></p><textarea id="cap" placeholder="ألصق نص المنشور لعدّ حروفه" aria-label="نص المنشور"></textarea><strong id="count">0</strong></div></details>
<details><summary>الأضواء</summary><div><button type="button" data-th="light">فاتح</button><button type="button" data-th="dark">داكن</button></div></details>
<details><summary>سطح المكتب</summary><div><button type="button" id="desk">تبديل عرض سطح المكتب</button></div></details>
<details><summary>اللغات</summary><div><button type="button" data-l="-1">العربية</button><button type="button" data-l="0">Français</button><button type="button" data-l="1">English</button></div></details>
<details id="acc"><summary>حسابي</summary><div><input id="user" placeholder="اسمك" aria-label="اسمك"><button type="button" id="login" class="main">حفظ اسمي</button><button type="button" id="logout">مسح اسمي</button><small>يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.</small></div></details>
</dialog>

<script>
/* ضع روابطك هنا. رقم واتساب بالصيغة الدولية بدون + */
const WHATSAPP="";
const LINKS={"انستغرام":"https://www.instagram.com/craft_and_click_arcana_amplify/","فيسبوك":"","تيكتوك":"","يوتيوب":"","X":""};
/* لإضافة منشور جديد: انسخ سطرًا وعدّله */
const POSTS=[
 ["تسويق","لماذا يمرّ الناس على منشورك دون توقف؟","المشكلة غالبًا ليست في التصميم بل في أول سطر.","ابدأ بسؤال يمسّ مشكلة حقيقية لجمهورك، ثم قدّم الحل."],
 ["تصميم","هل كثرة الألوان تجذب أكثر؟","العكس: كلما زادت الألوان ضاعت الرسالة.","اختر لونًا أساسيًا ولونًا للتنبيه، وكرّرهما في كل منشوراتك."],
 ["توعية","وصلك رابط يعدك بجائزة، ماذا تفعل؟","أخطر الروابط قد تأتي من حساب صديق مخترق.","لا تُدخل كلمة السر، تأكد من صاحب الحساب، وفعّل التحقق بخطوتين."]];
const SERVICES=[["تصميم المنشورات","منشورات وكاروسيل بهوية موحدة لعلامتك."],["صناعة الريلز","فيديو يبدأ بسؤال، ثم مفاجأة، ثم الحل."],["هوية علامتك","ألوان وخطوط وأسلوب يميّزك."],["محتوى صفحاتك","أفكار وخطة نشر لفيسبوك وانستغرام."]];
const $=s=>document.querySelector(s);
const el=(t,p={},...c)=>{const e=Object.assign(document.createElement(t),p);e.append(...c);return e};
let saved={};try{saved=JSON.parse(localStorage.cc||"{}")||{}}catch(e){}
let filter="الكل";
for(const [n,u] of Object.entries(LINKS)) if(u)$("#social").append(el("a",{className:"btn",href:u,target:"_blank",rel:"noopener",textContent:n}));
if(WHATSAPP)$("#social").append(el("a",{className:"btn",href:"https://wa.me/"+WHATSAPP,target:"_blank",rel:"noopener",textContent:"واتساب"}));

function toggle(key,label,onLabel){
 const b=el("button",{type:"button"});
 const paint=()=>{b.textContent=saved[key]?onLabel:label;b.setAttribute("aria-pressed",!!saved[key])};
 b.onclick=()=>{saved[key]=!saved[key];try{localStorage.cc=JSON.stringify(saved)}catch(e){}paint();draw()};
 paint();return b;
}
const cards=POSTS.map(([tag,q,twist,fix],i)=>{
 const ans=el("div",{className:"answer",hidden:true},el("strong",{textContent:twist}),el("p",{textContent:fix}));
 const show=el("button",{type:"button",className:"main",textContent:"اكشف المفاجأة"});
 show.onclick=()=>{ans.hidden=!ans.hidden;show.textContent=ans.hidden?"اكشف المفاجأة":"إخفاء"};
 const ask=el("button",{type:"button",textContent:"علّق"});
 ask.onclick=()=>{$("#msg").value="تعليق على «"+q+"»: ";location.hash="contact"};
 const c=el("article",{className:"card"},el("small",{textContent:tag}),el("h2",{textContent:q}),show,ans,el("div",{className:"row"},toggle("l"+i,"أعجبني","أعجبك"),toggle("s"+i,"حفظ","محفوظ"),ask));
 $("#feed").append(c);return {c,tag,i,text:q+twist+fix};
});
function draw(){
 let n=0;
 for(const p of cards){const ok=(filter=="الكل"||(filter=="المحفوظات"?saved["s"+p.i]:p.tag==filter))&&p.text.includes($("#q").value.trim());p.c.hidden=!ok;n+=ok}
 $("#none").hidden=n>0;
}
["الكل","تسويق","تصميم","توعية","المحفوظات"].forEach(f=>{
 const b=el("button",{textContent:f});b.setAttribute("aria-pressed",f==filter);
 b.onclick=()=>{filter=f;for(const x of $("#filters").children)x.setAttribute("aria-pressed",x==b);draw()};
 $("#filters").append(b);
});
$("#q").oninput=draw;
for(const [t,d] of SERVICES){
 const b=el("button",{className:"main",textContent:"اطلب الخدمة"});
 b.onclick=()=>{$("#type").value="طلب خدمة";$("#msg").value="أريد خدمة: "+t;location.hash="contact"};
 $("#services").append(el("article",{className:"card"},el("h2",{textContent:t}),el("p",{textContent:d}),b));
}
$("#form").onsubmit=e=>{
 e.preventDefault();
 const text=$("#type").value+" من "+$("#name").value+":\n"+$("#msg").value;
 $("#out").value=text;$("#ready").hidden=false;
 $("#send").href=WHATSAPP?"https://wa.me/"+WHATSAPP+"?text="+encodeURIComponent(text):"https://ig.me/m/craft_and_click_arcana_amplify";
};
$("#copy").onclick=async()=>{
 try{await navigator.clipboard.writeText($("#out").value);$("#status").textContent="تم النسخ. افتح المحادثة وألصق الرسالة."}
 catch(e){$("#out").select();$("#status").textContent="حدّدنا النص، انسخه يدويًا."}
};
const tabs={home:"الرئيسية",services:"الخدمات",contact:"تواصل"};
for(const k in tabs)$("nav").append(el("a",{className:"btn",href:"#"+k,textContent:tabs[k]}));
function route(){
 const h=tabs[location.hash.slice(1)]?location.hash.slice(1):"home";
 for(const k in tabs)$("#"+k).classList.toggle("on",k==h);
 for(const a of $("nav").children)a.hash=="#"+h?a.setAttribute("aria-current","page"):a.removeAttribute("aria-current");
 scrollTo(0,0);
}
onhashchange=()=>{$("#menu").close();route()};route();draw();
const keep=()=>{try{localStorage.cc=JSON.stringify(saved)}catch(e){}};
const D={"☰ القائمة":["☰ Menu","☰ Menu"],"تسجيل الدخول":["Connexion","Sign in"],"إغلاق":["Fermer","Close"],"القائمة":["Menu","Menu"],"الرئيسية":["Accueil","Home"],"الخدمات":["Services","Services"],"تواصل":["Contact","Contact"],"الفئات":["Catégories","Categories"],"الأدوات":["Outils","Tools"],"الأضواء":["Éclairage","Lights"],"فاتح":["Clair","Light"],"داكن":["Sombre","Dark"],"سطح المكتب":["Vue bureau","Desktop view"],"تبديل عرض سطح المكتب":["Changer de vue","Switch view"],"اللغات":["Langues","Languages"],"حسابي":["Mon profil","My profile"],"حفظ اسمي":["Enregistrer","Save my name"],"مسح اسمي":["Effacer","Clear my name"],"يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.":["Votre nom reste sur cet appareil, sans mot de passe.","Your name stays on this device, no password."],"اقترح سؤال البداية":["Proposer une accroche","Suggest a hook"],"نساعدك توصل لما تريد":["Nous vous aidons à atteindre vos objectifs","We help you get where you want"],"الكل":["Tout","All"],"تسويق":["Marketing","Marketing"],"تصميم":["Design","Design"],"توعية":["Sensibilisation","Awareness"],"المحفوظات":["Enregistrés","Saved"],"اكشف المفاجأة":["Voir la surprise","Reveal the twist"],"إخفاء":["Masquer","Hide"],"أعجبني":["J’aime","Like"],"أعجبك":["Aimé","Liked"],"حفظ":["Enregistrer","Save"],"محفوظ":["Enregistré","Saved"],"علّق":["Commenter","Comment"],"اطلب الخدمة":["Commander","Order"],"تصميم المنشورات":["Design de publications","Post design"],"صناعة الريلز":["Création de Reels","Reels production"],"هوية علامتك":["Identité de marque","Brand identity"],"محتوى صفحاتك":["Contenu de vos pages","Page content"],"أرسل استفسارك أو منشورك":["Envoyez votre message","Send your message"],"تجهيز الرسالة":["Préparer le message","Prepare message"],"استفسار":["Question","Question"],"طلب خدمة":["Demande de service","Service request"],"اقتراح منشور":["Idée de publication","Post idea"],"نسخ الرسالة":["Copier","Copy"],"فتح المحادثة":["Ouvrir la discussion","Open chat"]};
let lang=saved.lang??-1;
function tr(){
 const w=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT);let n;
 while(n=w.nextNode()){
  if(n.parentNode.closest("script"))continue;
  if(n.nodeValue!==n._t)n._o=n.nodeValue;
  n._t=D[n._o]?.[lang]??n._o;
  if(n.nodeValue!==n._t)n.nodeValue=n._t;
 }
 document.documentElement.dir=lang<0?"rtl":"ltr";
}
new MutationObserver(tr).observe(document.body,{subtree:true,childList:true,characterData:true});
document.querySelectorAll("[data-l]").forEach(b=>b.onclick=()=>{lang=saved.lang=+b.dataset.l;keep();tr()});
const theme=t=>{if(t)document.documentElement.dataset.theme=t};theme(saved.th);
document.querySelectorAll("[data-th]").forEach(b=>b.onclick=()=>{saved.th=b.dataset.th;keep();theme(saved.th)});
let desk=false;$("#desk").onclick=()=>{desk=!desk;$("meta[name=viewport]").content=desk?"width=1100":"width=device-width, initial-scale=1, viewport-fit=cover";$("#menu").close()};
[...$("#filters").children].forEach(f=>{const b=el("button",{type:"button",textContent:f.textContent});b.onclick=()=>{f.click();location.hash="home";$("#menu").close()};$("#cats").append(b)});
$("#open").onclick=()=>$("#menu").showModal();
$("#me").onclick=()=>{$("#menu").showModal();$("#acc").open=true};
const hello=()=>{$("#name").value=$("#user").value=saved.user||""};hello();
$("#login").onclick=()=>{saved.user=$("#user").value.trim();keep();hello();$("#menu").close()};
$("#logout").onclick=()=>{delete saved.user;keep();hello()};
$("#hook").onclick=()=>{const t=$("#topic").value.trim();$("#hookOut").hidden=!t;$("#hookOut").textContent="لماذا يتعب كثيرون في «"+t+"» دون نتيجة؟"};
$("#cap").oninput=()=>$("#count").textContent=$("#cap").value.length;
tr();
</script>
</body>
</html>
<!doctype html>
<html lang="ar" dir="rtl">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Craft and Click Arcana Amplify</title>
<meta name="claude:search" content="موقع عربي بأسلوب شبكة اجتماعية لعلامة Craft and Click Arcana Amplify. يعرض منشورات تثقيفية وخدمات تصميم وتسويق ونموذج استفسار.">
<link href="https://fonts.googleapis.com/css2?family=Reem+Kufi:wght@600&family=Tajawal:wght@400;700&display=swap" rel="stylesheet">
<style>
:root{color-scheme:light;--bg:#edf4f3;--card:#fff;--ink:#102f33;--mut:#527075;--a:#086a70;--on:#fff;--hi:#ff7a59;--line:#cfe0df}
@media(prefers-color-scheme:dark){:root:not([data-theme=light]){color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}}
:root[data-theme=dark]{color-scheme:dark;--bg:#08191c;--card:#10272b;--ink:#e9f7f6;--mut:#9bbcbc;--a:#59d0c9;--on:#052023;--line:#24454a}
:root{box-sizing:border-box;padding:env(safe-area-inset-top,0) 0 env(safe-area-inset-bottom,0)}
*{box-sizing:inherit;margin:0}
body{background:var(--bg);color:var(--ink);font:16px/1.7 Tajawal,Tahoma,sans-serif;padding-bottom:80px}
h1,h2,h3{font-family:"Reem Kufi",Tajawal,sans-serif;line-height:1.4}
.wrap{max-width:1000px;margin:auto;padding:14px;display:grid;gap:14px}
.card{background:var(--card);border:1px solid var(--line);border-radius:18px;padding:16px;display:grid;gap:10px}
.head{display:flex;gap:12px;align-items:center}
.logo{width:54px;height:54px;flex:none;border-radius:50%;background:var(--a);color:var(--on);display:grid;place-items:center;font:600 20px "Reem Kufi";border:3px solid var(--hi)}
button,.btn{font:700 15px Tajawal,sans-serif;min-height:44px;padding:8px 16px;border-radius:12px;border:1px solid var(--a);background:transparent;color:var(--a);cursor:pointer;text-decoration:none;display:inline-flex;align-items:center;justify-content:center}
.main,button[aria-pressed=true]{background:var(--a);color:var(--on)}
:focus-visible{outline:3px solid var(--hi)}
.row{display:flex;gap:8px;flex-wrap:wrap}
.row>*{flex:1}
nav{position:fixed;bottom:0;inset-inline:0;background:var(--card);border-top:1px solid var(--line);display:flex;gap:6px;padding:8px 8px calc(8px + env(safe-area-inset-bottom,0px));z-index:5}
nav a{flex:1;border:0}
nav a[aria-current]{background:var(--a);color:var(--on)}
.page{display:none;gap:14px;grid-template-columns:repeat(auto-fit,minmax(min(100%,300px),1fr));align-items:start}
.page.on{display:grid}
.wide{grid-column:1/-1}
input,textarea,select{font:inherit;width:100%;padding:10px;border-radius:12px;border:1px solid var(--line);background:var(--bg);color:var(--ink)}
.answer{background:var(--bg);border-inline-start:4px solid var(--hi);padding:10px;border-radius:8px}
small{color:var(--mut)}
[hidden]{display:none!important}
.top{display:flex;justify-content:space-between;gap:8px}
header.card{border-top:6px solid var(--hi)}
#filters button{border-radius:30px}
dialog{width:min(92vw,420px);max-height:90vh;margin:auto;padding:14px;border:1px solid var(--line);border-radius:18px;background:var(--card);color:var(--ink)}
dialog::backdrop{background:#0009}
details{border:1px solid var(--line);border-radius:12px;margin-top:8px}
summary{padding:11px 14px;font-weight:700;cursor:pointer}
details>div{display:grid;gap:8px;padding:0 12px 12px}
</style>
</head>
<body>
<div class="wrap">
<div class="top"><button type="button" id="open">☰ القائمة</button><button type="button" id="me">تسجيل الدخول</button></div>
<header class="card">
 <div class="head"><div class="logo">CC</div><div><h1 style="font-size:1.25rem" dir="ltr">Craft and Click Arcana Amplify</h1><p>نساعدك توصل لما تريد</p></div></div>
 <div class="row" id="social"></div>
</header>

<section class="page" id="home">
 <div class="wide row" id="filters"></div>
 <input class="wide" id="q" type="search" placeholder="ابحث في المنشورات" aria-label="ابحث في المنشورات">
 <div class="wide page on" id="feed"></div>
 <p class="wide" id="none" hidden>لا توجد منشورات مطابقة. جرّب كلمة أخرى أو اختر «الكل».</p>
</section>

<section class="page" id="services"></section>

<section class="page" id="contact">
 <form class="card wide" id="form">
  <h2>أرسل استفسارك أو منشورك</h2>
  <input id="name" required placeholder="اسمك" aria-label="اسمك">
  <select id="type" aria-label="نوع الرسالة"><option>استفسار</option><option>طلب خدمة</option><option>اقتراح منشور</option></select>
  <textarea id="msg" rows="4" required placeholder="اكتب رسالتك" aria-label="رسالتك"></textarea>
  <button class="main">تجهيز الرسالة</button>
  <div id="ready" class="answer" hidden>
   <p id="status">انسخ رسالتك ثم ألصقها في المحادثة.</p>
   <textarea id="out" rows="4" readonly aria-label="الرسالة الجاهزة"></textarea>
   <div class="row"><button type="button" id="copy">نسخ الرسالة</button><a class="btn main" id="send" target="_blank" rel="noopener">فتح المحادثة</a></div>
  </div>
 </form>
</section>
</div>
<nav></nav>
<dialog id="menu">
<form method="dialog"><button>إغلاق</button></form>
<details><summary>القائمة</summary><div><a class="btn" href="#home">الرئيسية</a><a class="btn" href="#services">الخدمات</a><a class="btn" href="#contact">تواصل</a></div></details>
<details><summary>الفئات</summary><div id="cats"></div></details>
<details><summary>الأدوات</summary><div><input id="topic" placeholder="موضوع منشورك" aria-label="موضوع منشورك"><button type="button" id="hook">اقترح سؤال البداية</button><p id="hookOut" class="answer" hidden></p><textarea id="cap" placeholder="ألصق نص المنشور لعدّ حروفه" aria-label="نص المنشور"></textarea><strong id="count">0</strong></div></details>
<details><summary>الأضواء</summary><div><button type="button" data-th="light">فاتح</button><button type="button" data-th="dark">داكن</button></div></details>
<details><summary>سطح المكتب</summary><div><button type="button" id="desk">تبديل عرض سطح المكتب</button></div></details>
<details><summary>اللغات</summary><div><button type="button" data-l="-1">العربية</button><button type="button" data-l="0">Français</button><button type="button" data-l="1">English</button></div></details>
<details id="acc"><summary>حسابي</summary><div><input id="user" placeholder="اسمك" aria-label="اسمك"><button type="button" id="login" class="main">حفظ اسمي</button><button type="button" id="logout">مسح اسمي</button><small>يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.</small></div></details>
</dialog>

<script>
/* ضع روابطك هنا. رقم واتساب بالصيغة الدولية بدون + */
const WHATSAPP="";
const LINKS={"انستغرام":"https://www.instagram.com/craft_and_click_arcana_amplify/","فيسبوك":"","تيكتوك":"","يوتيوب":"","X":""};
/* لإضافة منشور جديد: انسخ سطرًا وعدّله */
const POSTS=[
 ["تسويق","لماذا يمرّ الناس على منشورك دون توقف؟","المشكلة غالبًا ليست في التصميم بل في أول سطر.","ابدأ بسؤال يمسّ مشكلة حقيقية لجمهورك، ثم قدّم الحل."],
 ["تصميم","هل كثرة الألوان تجذب أكثر؟","العكس: كلما زادت الألوان ضاعت الرسالة.","اختر لونًا أساسيًا ولونًا للتنبيه، وكرّرهما في كل منشوراتك."],
 ["توعية","وصلك رابط يعدك بجائزة، ماذا تفعل؟","أخطر الروابط قد تأتي من حساب صديق مخترق.","لا تُدخل كلمة السر، تأكد من صاحب الحساب، وفعّل التحقق بخطوتين."]];
const SERVICES=[["تصميم المنشورات","منشورات وكاروسيل بهوية موحدة لعلامتك."],["صناعة الريلز","فيديو يبدأ بسؤال، ثم مفاجأة، ثم الحل."],["هوية علامتك","ألوان وخطوط وأسلوب يميّزك."],["محتوى صفحاتك","أفكار وخطة نشر لفيسبوك وانستغرام."]];
const $=s=>document.querySelector(s);
const el=(t,p={},...c)=>{const e=Object.assign(document.createElement(t),p);e.append(...c);return e};
let saved={};try{saved=JSON.parse(localStorage.cc||"{}")||{}}catch(e){}
let filter="الكل";
for(const [n,u] of Object.entries(LINKS)) if(u)$("#social").append(el("a",{className:"btn",href:u,target:"_blank",rel:"noopener",textContent:n}));
if(WHATSAPP)$("#social").append(el("a",{className:"btn",href:"https://wa.me/"+WHATSAPP,target:"_blank",rel:"noopener",textContent:"واتساب"}));

function toggle(key,label,onLabel){
 const b=el("button",{type:"button"});
 const paint=()=>{b.textContent=saved[key]?onLabel:label;b.setAttribute("aria-pressed",!!saved[key])};
 b.onclick=()=>{saved[key]=!saved[key];try{localStorage.cc=JSON.stringify(saved)}catch(e){}paint();draw()};
 paint();return b;
}
const cards=POSTS.map(([tag,q,twist,fix],i)=>{
 const ans=el("div",{className:"answer",hidden:true},el("strong",{textContent:twist}),el("p",{textContent:fix}));
 const show=el("button",{type:"button",className:"main",textContent:"اكشف المفاجأة"});
 show.onclick=()=>{ans.hidden=!ans.hidden;show.textContent=ans.hidden?"اكشف المفاجأة":"إخفاء"};
 const ask=el("button",{type:"button",textContent:"علّق"});
 ask.onclick=()=>{$("#msg").value="تعليق على «"+q+"»: ";location.hash="contact"};
 const c=el("article",{className:"card"},el("small",{textContent:tag}),el("h2",{textContent:q}),show,ans,el("div",{className:"row"},toggle("l"+i,"أعجبني","أعجبك"),toggle("s"+i,"حفظ","محفوظ"),ask));
 $("#feed").append(c);return {c,tag,i,text:q+twist+fix};
});
function draw(){
 let n=0;
 for(const p of cards){const ok=(filter=="الكل"||(filter=="المحفوظات"?saved["s"+p.i]:p.tag==filter))&&p.text.includes($("#q").value.trim());p.c.hidden=!ok;n+=ok}
 $("#none").hidden=n>0;
}
["الكل","تسويق","تصميم","توعية","المحفوظات"].forEach(f=>{
 const b=el("button",{textContent:f});b.setAttribute("aria-pressed",f==filter);
 b.onclick=()=>{filter=f;for(const x of $("#filters").children)x.setAttribute("aria-pressed",x==b);draw()};
 $("#filters").append(b);
});
$("#q").oninput=draw;
for(const [t,d] of SERVICES){
 const b=el("button",{className:"main",textContent:"اطلب الخدمة"});
 b.onclick=()=>{$("#type").value="طلب خدمة";$("#msg").value="أريد خدمة: "+t;location.hash="contact"};
 $("#services").append(el("article",{className:"card"},el("h2",{textContent:t}),el("p",{textContent:d}),b));
}
$("#form").onsubmit=e=>{
 e.preventDefault();
 const text=$("#type").value+" من "+$("#name").value+":\n"+$("#msg").value;
 $("#out").value=text;$("#ready").hidden=false;
 $("#send").href=WHATSAPP?"https://wa.me/"+WHATSAPP+"?text="+encodeURIComponent(text):"https://ig.me/m/craft_and_click_arcana_amplify";
};
$("#copy").onclick=async()=>{
 try{await navigator.clipboard.writeText($("#out").value);$("#status").textContent="تم النسخ. افتح المحادثة وألصق الرسالة."}
 catch(e){$("#out").select();$("#status").textContent="حدّدنا النص، انسخه يدويًا."}
};
const tabs={home:"الرئيسية",services:"الخدمات",contact:"تواصل"};
for(const k in tabs)$("nav").append(el("a",{className:"btn",href:"#"+k,textContent:tabs[k]}));
function route(){
 const h=tabs[location.hash.slice(1)]?location.hash.slice(1):"home";
 for(const k in tabs)$("#"+k).classList.toggle("on",k==h);
 for(const a of $("nav").children)a.hash=="#"+h?a.setAttribute("aria-current","page"):a.removeAttribute("aria-current");
 scrollTo(0,0);
}
onhashchange=()=>{$("#menu").close();route()};route();draw();
const keep=()=>{try{localStorage.cc=JSON.stringify(saved)}catch(e){}};
const D={"☰ القائمة":["☰ Menu","☰ Menu"],"تسجيل الدخول":["Connexion","Sign in"],"إغلاق":["Fermer","Close"],"القائمة":["Menu","Menu"],"الرئيسية":["Accueil","Home"],"الخدمات":["Services","Services"],"تواصل":["Contact","Contact"],"الفئات":["Catégories","Categories"],"الأدوات":["Outils","Tools"],"الأضواء":["Éclairage","Lights"],"فاتح":["Clair","Light"],"داكن":["Sombre","Dark"],"سطح المكتب":["Vue bureau","Desktop view"],"تبديل عرض سطح المكتب":["Changer de vue","Switch view"],"اللغات":["Langues","Languages"],"حسابي":["Mon profil","My profile"],"حفظ اسمي":["Enregistrer","Save my name"],"مسح اسمي":["Effacer","Clear my name"],"يُحفظ اسمك على هذا الجهاز فقط، دون كلمة سر.":["Votre nom reste sur cet appareil, sans mot de passe.","Your name stays on this device, no password."],"اقترح سؤال البداية":["Proposer une accroche","Suggest a hook"],"نساعدك توصل لما تريد":["Nous vous aidons à atteindre vos objectifs","We help you get where you want"],"الكل":["Tout","All"],"تسويق":["Marketing","Marketing"],"تصميم":["Design","Design"],"توعية":["Sensibilisation","Awareness"],"المحفوظات":["Enregistrés","Saved"],"اكشف المفاجأة":["Voir la surprise","Reveal the twist"],"إخفاء":["Masquer","Hide"],"أعجبني":["J’aime","Like"],"أعجبك":["Aimé","Liked"],"حفظ":["Enregistrer","Save"],"محفوظ":["Enregistré","Saved"],"علّق":["Commenter","Comment"],"اطلب الخدمة":["Commander","Order"],"تصميم المنشورات":["Design de publications","Post design"],"صناعة الريلز":["Création de Reels","Reels production"],"هوية علامتك":["Identité de marque","Brand identity"],"محتوى صفحاتك":["Contenu de vos pages","Page content"],"أرسل استفسارك أو منشورك":["Envoyez votre message","Send your message"],"تجهيز الرسالة":["Préparer le message","Prepare message"],"استفسار":["Question","Question"],"طلب خدمة":["Demande de service","Service request"],"اقتراح منشور":["Idée de publication","Post idea"],"نسخ الرسالة":["Copier","Copy"],"فتح المحادثة":["Ouvrir la discussion","Open chat"]};
let lang=saved.lang??-1;
function tr(){
 const w=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT);let n;
 while(n=w.nextNode()){
  if(n.parentNode.closest("script"))continue;
  if(n.nodeValue!==n._t)n._o=n.nodeValue;
  n._t=D[n._o]?.[lang]??n._o;
  if(n.nodeValue!==n._t)n.nodeValue=n._t;
 }
 document.documentElement.dir=lang<0?"rtl":"ltr";
}
new MutationObserver(tr).observe(document.body,{subtree:true,childList:true,characterData:true});
document.querySelectorAll("[data-l]").forEach(b=>b.onclick=()=>{lang=saved.lang=+b.dataset.l;keep();tr()});
const theme=t=>{if(t)document.documentElement.dataset.theme=t};theme(saved.th);
document.querySelectorAll("[data-th]").forEach(b=>b.onclick=()=>{saved.th=b.dataset.th;keep();theme(saved.th)});
let desk=false;$("#desk").onclick=()=>{desk=!desk;$("meta[name=viewport]").content=desk?"width=1100":"width=device-width, initial-scale=1, viewport-fit=cover";$("#menu").close()};
[...$("#filters").children].forEach(f=>{const b=el("button",{type:"button",textContent:f.textContent});b.onclick=()=>{f.click();location.hash="home";$("#menu").close()};$("#cats").append(b)});
$("#open").onclick=()=>$("#menu").showModal();
$("#me").onclick=()=>{$("#menu").showModal();$("#acc").open=true};
const hello=()=>{$("#name").value=$("#user").value=saved.user||""};hello();
$("#login").onclick=()=>{saved.user=$("#user").value.trim();keep();hello();$("#menu").close()};
$("#logout").onclick=()=>{delete saved.user;keep();hello()};
$("#hook").onclick=()=>{const t=$("#topic").value.trim();$("#hookOut").hidden=!t;$("#hookOut").textContent="لماذا يتعب كثيرون في «"+t+"» دون نتيجة؟"};
$("#cap").oninput=()=>$("#count").textContent=$("#cap").value.length;
tr();
</script>
</body>
</html>

