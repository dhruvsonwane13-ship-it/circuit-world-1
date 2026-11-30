# Website files are embedded here, so only .tf files are needed.

resource "aws_s3_object" "index_html" {
  bucket       = aws_s3_bucket.site.id
  key          = "index.html"
  content_type = "text/html"
  content      = <<EOT
<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Circuit World – Everything you need, delivered</title>
<link rel="icon" href="data:image/svg+xml,<svg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 100 100%22><text y=%22.9em%22 font-size=%2290%22>⚡</text></svg>">
<link href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:wght@400;600;800&family=Nunito:wght@400;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="style.css"></head>
<body>
<header class="top"><a class="logo" href="#/">⚡ Circuit<b>World</b></a>
<form id="sf" class="search"><input id="q" placeholder="Search phones, laptops, atta, Arduino…" aria-label="Search"><button>Search</button></form>
<nav><a href="#/orders">📦 Orders</a><a href="#/cart">🛒 Cart <span id="cc">0</span></a><a id="acct" href="#/login">👤 Login</a></nav></header>
<main id="app"></main>
<footer>© Circuit World · Demo store – payments are simulated · Made with ⚡</footer>
<div id="toast"></div>
<script src="app.js"></script></body></html>

EOT
}

resource "aws_s3_object" "style_css" {
  bucket       = aws_s3_bucket.site.id
  key          = "style.css"
  content_type = "text/css"
  content      = <<EOT
:root{--ink:#1d1340;--pink:#ff3d81;--violet:#7b2ff7;--cyan:#00c2d1;--yel:#ffc400;--green:#22c55e;--bg:#f2f0ff}
*{box-sizing:border-box}body{margin:0;font-family:Nunito,sans-serif;background:var(--bg);color:var(--ink)}
h1,h2,h3,.logo,.price{font-family:'Bricolage Grotesque',sans-serif}a{color:inherit;text-decoration:none}
.top{position:sticky;top:0;z-index:9;display:flex;gap:14px;align-items:center;flex-wrap:wrap;padding:10px 4vw;background:linear-gradient(90deg,var(--violet),var(--pink),var(--yel));color:#fff}
.logo{font-size:1.6rem;font-weight:600}.logo b{font-weight:800;color:var(--ink)}
.search{flex:1;min-width:220px;display:flex}.search input{flex:1;padding:11px 14px;border:0;border-radius:10px 0 0 10px;font:inherit}
.search button{border:0;background:var(--ink);color:#fff;padding:0 18px;border-radius:0 10px 10px 0;font-weight:700;cursor:pointer}
nav{display:flex;gap:16px;font-weight:700}nav span{background:var(--ink);border-radius:20px;padding:0 7px}
main{max-width:1200px;margin:auto;padding:20px 4vw;min-height:70vh}
.hero{border-radius:24px;padding:40px;color:#fff;background:linear-gradient(120deg,var(--violet),var(--pink) 60%,var(--yel));position:relative;overflow:hidden}
.hero h1{font-size:clamp(2rem,5vw,3.6rem);margin:0 0 8px;font-weight:800}.hero p{font-size:1.15rem;max-width:520px}
.hero:after{content:"⚡";position:absolute;right:4%;top:0;font-size:12rem;opacity:.25}
.btn{display:inline-block;border:0;border-radius:12px;padding:12px 22px;font:700 1rem Nunito;cursor:pointer;background:var(--ink);color:#fff}
.btn.pk{background:var(--pink)}.btn.gr{background:var(--green)}.btn.ghost{background:#fff;color:var(--ink);border:2px solid var(--ink)}
.cats{display:grid;grid-template-columns:repeat(auto-fill,minmax(130px,1fr));gap:12px;margin:22px 0}
.cat{border-radius:18px;padding:18px 8px;text-align:center;color:#fff;font-weight:800;font-family:'Bricolage Grotesque'}.cat i{display:block;font-style:normal;font-size:2.2rem}
h2{margin:28px 0 12px}.grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(210px,1fr));gap:16px}
.card{background:#fff;border-radius:18px;overflow:hidden;box-shadow:0 4px 0 rgba(29,19,64,.12);display:flex;flex-direction:column}
.card .im{font-size:4rem;text-align:center;padding:22px 0}.card .bd{padding:12px 14px;display:flex;flex-direction:column;gap:6px;flex:1}
.card h3{font-size:1rem;margin:0}.tag{font-size:.75rem;font-weight:700;color:#fff;border-radius:8px;padding:2px 8px;align-self:flex-start}
.price{font-size:1.3rem;font-weight:800}.mrp{text-decoration:line-through;opacity:.5;margin:0 6px}.off{color:var(--green);font-weight:800}
.card .btn{margin-top:auto;padding:9px}
.panel{background:#fff;border-radius:18px;padding:22px;margin:12px 0}
.row{display:flex;gap:14px;align-items:center;justify-content:space-between;flex-wrap:wrap;padding:10px 0;border-bottom:1px dashed #d8d3f5}
form.f{display:grid;gap:12px;max-width:460px}form.f input,form.f select,form.f textarea{padding:11px;border:2px solid #d8d3f5;border-radius:10px;font:inherit}
.chips{display:flex;gap:8px;flex-wrap:wrap}.chip{padding:6px 14px;border-radius:20px;background:#fff;font-weight:700;border:2px solid var(--violet)}.chip.on{background:var(--violet);color:#fff}
.steps{display:flex;gap:6px;margin-top:8px}.steps div{flex:1;text-align:center;padding:6px;border-radius:8px;background:#eee;font-size:.8rem;font-weight:700}.steps .ok{background:var(--green);color:#fff}
.pay{display:flex;gap:10px;flex-wrap:wrap}.pay label{border:2px solid #d8d3f5;border-radius:12px;padding:10px 14px;cursor:pointer;font-weight:700}
.big{display:grid;grid-template-columns:1fr 1fr;gap:30px}.big .im{font-size:9rem;text-align:center;border-radius:24px;padding:30px}
@media(max-width:700px){.big{grid-template-columns:1fr}.hero{padding:24px}}
footer{text-align:center;padding:24px;opacity:.7}#toast{position:fixed;bottom:20px;left:50%;transform:translateX(-50%) translateY(100px);background:var(--ink);color:#fff;padding:12px 22px;border-radius:12px;transition:.3s}#toast.on{transform:translateX(-50%)}
:focus-visible{outline:3px solid var(--yel)}@media(prefers-reduced-motion:reduce){*{transition:none!important}}

EOT
}

resource "aws_s3_object" "app_js" {
  bucket       = aws_s3_bucket.site.id
  key          = "app.js"
  content_type = "application/javascript"
  content      = <<EOT
const CATS={Mobiles:['📱','#ff3d81'],Laptops:['💻','#7b2ff7'],Electronics:['🔌','#00a8b5'],Fashion:['👕','#f97316'],Home:['🛋️','#8b5cf6'],Groceries:['🛒','#16a34a'],Fruits:['🍎','#ef4444'],Toys:['🧸','#eab308']};
const P=[
['Mobiles','📱','Nova X5 5G 128GB',17999,21999],['Mobiles','📱','Pixel-Lite 8/256GB',29999,34999],['Mobiles','📱','Spark Go 4G',7499,8999],['Mobiles','🎧','BassPods Wireless Earbuds',1299,2999],['Mobiles','⌚','FitBand Smart Watch',1999,4499],['Mobiles','🔋','20000mAh Power Bank',1199,1999],
['Laptops','💻','AeroBook 14 i5 16GB',54990,64990],['Laptops','💻','StudyMate 15 Ryzen 5',38990,45990],['Laptops','🖥️','Gaming Rig RTX Laptop',89990,104990],['Laptops','⌨️','RGB Mechanical Keyboard',1999,3299],['Laptops','🖱️','Wireless Mouse',499,999],['Laptops','🖥️','24" Full HD Monitor',8499,11999],
['Electronics','🔌','Arduino Uno R3 Kit',799,1299],['Electronics','🔧','Raspberry Pi 4 (4GB)',4999,5999],['Electronics','💡','Smart WiFi LED Bulb 9W',499,899],['Electronics','📺','43" 4K Smart TV',24999,36999],['Electronics','🔊','Bluetooth Speaker 20W',1799,2999],['Electronics','📷','Action Camera 4K',3999,6999],
['Fashion','👕','Cotton Round-Neck T-Shirt',349,799],['Fashion','👖','Slim Fit Denim Jeans',999,2199],['Fashion','👟','Running Shoes',1499,3299],['Fashion','👜','Everyday Backpack 30L',799,1599],['Fashion','🕶️','UV Sunglasses',599,1499],['Fashion','🥻','Festive Silk Saree',2499,4999],
['Home','🛏️','Memory Foam Pillow',599,1299],['Home','🍳','Non-stick Cookware Set',1799,3499],['Home','🪑','Ergonomic Office Chair',5999,9999],['Home','🌀','Table Fan 400mm',1599,2499],['Home','🧹','Robot Vacuum Cleaner',11999,17999],['Home','🫖','Electric Kettle 1.5L',699,1299],
['Groceries','🌾','Aashirvaad Atta 5kg',249,289],['Groceries','🍚','Basmati Rice 5kg',549,699],['Groceries','🛢️','Sunflower Oil 1L',139,175],['Groceries','🥛','Full Cream Milk 1L',68,70],['Groceries','🧂','Tata Salt 1kg',28,30],['Groceries','🫘','Toor Dal 1kg',165,199],['Groceries','🍵','Tea Powder 500g',239,290],['Groceries','🧈','Butter 500g',275,285],['Groceries','🍪','Biscuits Family Pack',45,60],['Groceries','🧼','Detergent Powder 2kg',229,320],
['Fruits','🍎','Fresh Apples 1kg',159,199],['Fruits','🍌','Bananas 1 dozen',59,70],['Fruits','🥭','Alphonso Mango 1kg',349,450],['Fruits','🍅','Tomatoes 1kg',39,50],['Fruits','🥔','Potatoes 1kg',32,40],['Fruits','🧅','Onions 1kg',35,45],['Fruits','🥦','Fresh Broccoli 500g',69,90],
['Toys','🧸','Giant Teddy Bear',699,1299],['Toys','🧩','1000-piece Jigsaw Puzzle',449,799],['Toys','🚗','RC Racing Car',1199,2199],['Toys','🧱','Building Blocks 500pcs',899,1499]
].map(([c,e,n,p,m],i)=>({id:i+1,c,e,n,p,m}));
const $=s=>document.querySelector(s),ls=(k,d)=>{try{return JSON.parse(localStorage.getItem(k))??d}catch{return d}},sv=(k,v)=>localStorage.setItem(k,JSON.stringify(v));
const inr=n=>'₹'+n.toLocaleString('en-IN'),me=()=>ls('cw_me',null),off=p=>Math.round(100*(p.m-p.p)/p.m);
let cart=ls('cw_cart',{});
function toast(t){const e=$('#toast');e.textContent=t;e.className='on';setTimeout(()=>e.className='',1800)}
function saveCart(){sv('cw_cart',cart);$('#cc').textContent=Object.values(cart).reduce((a,b)=>a+b,0)}
function add(id){cart[id]=(cart[id]||0)+1;saveCart();toast('Added to cart ✔')}
function card(p){return `<div class="card"><a href="#/p/$${p.id}" class="im" style="background:$${CATS[p.c][1]}22">$${p.e}</a><div class="bd"><span class="tag" style="background:$${CATS[p.c][1]}">$${p.c}</span><h3>$${p.n}</h3><div><span class="price">$${inr(p.p)}</span><span class="mrp">$${inr(p.m)}</span><span class="off">$${off(p)}% off</span></div><button class="btn pk" onclick="add($${p.id})">Add to cart</button></div></div>`}
const grid=l=>l.length?`<div class="grid">$${l.map(card).join('')}</div>`:'<p>No products found. Try another word like “rice” or “phone”.</p>';
const catTiles=()=>`<div class="cats">$${Object.entries(CATS).map(([k,[e,c]])=>`<a class="cat" href="#/c/$${k}" style="background:$${c}"><i>$${e}</i>$${k}</a>`).join('')}</div>`;
const V={
home:()=>`<div class="hero"><h1>Everything you need.<br>One colourful world.</h1><p>Phones, laptops, gadgets, fashion, groceries and fresh fruits – delivered fast.</p><a class="btn" href="#/c/Groceries">Shop groceries</a> <a class="btn ghost" href="#/c/Mobiles">Shop phones</a></div>$${catTiles()}<h2>🔥 Top deals</h2>$${grid([...P].sort((a,b)=>off(b)-off(a)).slice(0,8))}<h2>🛒 Daily groceries</h2>$${grid(P.filter(p=>p.c=='Groceries').slice(0,4))}<h2>🍎 Fresh fruits & veggies</h2>$${grid(P.filter(p=>p.c=='Fruits').slice(0,4))}`,
cat:n=>`<h2>$${CATS[n]?CATS[n][0]:''} $${n}</h2>$${catTiles()}$${grid(P.filter(p=>p.c==n))}`,
search:q=>{q=decodeURIComponent(q).toLowerCase();return `<h2>Results for “$${q}”</h2>$${grid(P.filter(p=>(p.n+p.c).toLowerCase().includes(q)))}`},
prod:id=>{const p=P.find(x=>x.id==id);if(!p)return '<p>Product not found.</p>';return `<div class="big"><div class="im" style="background:$${CATS[p.c][1]}33">$${p.e}</div><div><span class="tag" style="background:$${CATS[p.c][1]}">$${p.c}</span><h1>$${p.n}</h1><p><span class="price" style="font-size:2rem">$${inr(p.p)}</span><span class="mrp">$${inr(p.m)}</span><span class="off">$${off(p)}% off</span></p><p>Free delivery · 7-day returns · Genuine product guarantee.</p><button class="btn pk" onclick="add($${p.id})">Add to cart</button> <a class="btn" href="#/cart" onclick="add($${p.id})">Buy now</a></div></div><h2>You may also like</h2>$${grid(P.filter(x=>x.c==p.c&&x.id!=p.id).slice(0,4))}`},
cart:()=>{const it=Object.entries(cart).map(([i,q])=>[P.find(p=>p.id==i),q]);if(!it.length)return '<div class="panel"><h2>Your cart is empty</h2><a class="btn" href="#/">Start shopping</a></div>';const t=it.reduce((a,[p,q])=>a+p.p*q,0);
return `<h2>🛒 Your cart</h2><div class="panel">$${it.map(([p,q])=>`<div class="row"><span>$${p.e} $${p.n}</span><span>$${inr(p.p)} × <button class="btn ghost" onclick="chg($${p.id},-1)">−</button> $${q} <button class="btn ghost" onclick="chg($${p.id},1)">+</button></span><b>$${inr(p.p*q)}</b></div>`).join('')}<h2>Total: $${inr(t)}</h2><a class="btn gr" href="#/checkout">Proceed to checkout</a></div>`},
login:()=>`<div class="panel"><h2>Welcome to Circuit World</h2><form class="f" id="lf"><input name="name" placeholder="Full name (for sign up)"><input name="email" type="email" placeholder="Email" required><input name="pw" type="password" placeholder="Password (min 6)" minlength="6" required><button class="btn gr" name="act" value="in">Login</button><button class="btn ghost" name="act" value="up">Create account</button></form></div>`,
checkout:()=>{if(!me())return go('/login',1);const t=Object.entries(cart).reduce((a,[i,q])=>a+P.find(p=>p.id==i).p*q,0);if(!t)return go('/cart',1);const u=me();
return `<h2>Checkout</h2><div class="panel"><form class="f" id="cf"><textarea name="addr" placeholder="Delivery address" required>$${u.addr||''}</textarea><div class="pay"><label><input type="radio" name="pm" value="UPI" checked> UPI</label><label><input type="radio" name="pm" value="Card"> Card</label><label><input type="radio" name="pm" value="COD"> Cash on delivery</label></div><input name="upi" placeholder="UPI ID e.g. name@upi"><input name="card" placeholder="Card number (demo – any 16 digits)" style="display:none"><h2>Pay $${inr(t)}</h2><button class="btn gr">Place order & pay</button></form></div>`},
orders:()=>{if(!me())return go('/login',1);const o=ls('cw_orders_'+me().email,[]);if(!o.length)return '<div class="panel"><h2>No orders yet</h2></div>';const S=['Placed','Packed','Shipped','Delivered'];
return `<h2>📦 My orders</h2>$${o.map(x=>{const s=Math.min(3,Math.floor((Date.now()-x.t)/60000));return `<div class="panel"><b>Order #$${x.id}</b> · $${new Date(x.t).toLocaleString()} · $${x.pm} · <b>$${inr(x.total)}</b><br>$${x.items.join(', ')}<div class="steps">$${S.map((n,i)=>`<div class="$${i<=s?'ok':''}">$${n}</div>`).join('')}</div></div>`}).join('')}`},
profile:()=>{const u=me();if(!u)return go('/login',1);return `<div class="panel"><h2>👤 My profile</h2><form class="f" id="pf"><input name="name" value="$${u.name||''}" placeholder="Name"><input value="$${u.email}" disabled><input name="phone" value="$${u.phone||''}" placeholder="Phone"><textarea name="addr" placeholder="Address">$${u.addr||''}</textarea><button class="btn gr">Save profile</button><button type="button" class="btn ghost" onclick="logout()">Logout</button></form></div>`}};
function chg(id,d){cart[id]=(cart[id]||0)+d;if(cart[id]<=0)delete cart[id];saveCart();route()}
function go(h,r){location.hash='#'+h;return ''}
function logout(){localStorage.removeItem('cw_me');toast('Logged out');go('/');route()}
function route(){const [,a,b]=(location.hash.slice(1)||'/').split('/');const m=me();$('#acct').textContent=m?'👤 '+(m.name||m.email.split('@')[0]):'👤 Login';$('#acct').href=m?'#/profile':'#/login';
let h;if(a=='c')h=V.cat(decodeURIComponent(b));else if(a=='search')h=V.search(b||'');else if(a=='p')h=V.prod(b);else h=(V[a]||V.home)();$('#app').innerHTML=h;scrollTo(0,0);bind()}
function bind(){const lf=$('#lf');if(lf)lf.onsubmit=e=>{e.preventDefault();const d=new FormData(lf),act=e.submitter.value,U=ls('cw_users',{}),em=d.get('email').toLowerCase();
if(act=='up'){if(U[em])return toast('Account exists – please login');U[em]={name:d.get('name'),email:em,pw:btoa(d.get('pw'))};sv('cw_users',U)}
if(!U[em]||U[em].pw!=btoa(d.get('pw')))return toast('Wrong email or password');sv('cw_me',U[em]);toast('Welcome '+(U[em].name||em));go('/');};
const pf=$('#pf');if(pf)pf.onsubmit=e=>{e.preventDefault();const d=Object.fromEntries(new FormData(pf)),U=ls('cw_users',{}),u={...me(),...d};U[u.email]=u;sv('cw_users',U);sv('cw_me',u);toast('Profile saved ✔');route()};
const cf=$('#cf');if(cf){cf.pm.forEach?0:0;cf.onchange=()=>{const v=cf.pm.value;cf.upi.style.display=v=='UPI'?'':'none';cf.card.style.display=v=='Card'?'':'none'};
cf.onsubmit=e=>{e.preventDefault();const d=Object.fromEntries(new FormData(cf));if(d.pm=='UPI'&&!/^[\w.\-]+@[\w]+$/.test(d.upi||''))return toast('Enter a valid UPI ID');if(d.pm=='Card'&&!/^\d{16}$/.test((d.card||'').replace(/\s/g,'')))return toast('Enter a 16-digit card number');
const b=cf.querySelector('button');b.textContent='Processing payment…';b.disabled=true;setTimeout(()=>{const it=Object.entries(cart).map(([i,q])=>[P.find(p=>p.id==i),q]),k='cw_orders_'+me().email,o=ls(k,[]);
o.unshift({id:'CW'+Date.now().toString().slice(-7),t:Date.now(),pm:d.pm,total:it.reduce((a,[p,q])=>a+p.p*q,0),items:it.map(([p,q])=>p.n+' ×'+q)});sv(k,o);cart={};saveCart();toast('Payment successful 🎉');go('/orders')},1500)}}}
$('#sf').onsubmit=e=>{e.preventDefault();go('/search/'+encodeURIComponent($('#q').value.trim()))};
addEventListener('hashchange',route);saveCart();route();

EOT
}
