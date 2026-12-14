#!/usr/bin/env bash
set -euo pipefail
mkdir -p dist
cp lamfinity.jpg lamfinity.mp4 dist/
cp index.html annies-de-beaute-logo.png dist/
# Optional media file supplied separately. Existing deployments work without it.
if [ -f beauty-media.js ]; then
  cp beauty-media.js dist/
  sed 's|</body>|<script defer src="beauty-media.js"></script></body>|' index.html > dist/index.html
fi
mkdir -p dist/assets/assata
for asset in assets/assata/*.jpg assets/assata/*.avif; do
  if [ -f "$asset" ]; then cp "$asset" dist/assets/assata/; fi
done
if [ -f assets/apricity.mp3 ]; then cp assets/apricity.mp3 dist/assets/; fi
node <<'ANNIE_SITE'
const fs=require('fs'),file='dist/index.html';
let html=fs.readFileSync(file,'utf8');
const prices={
  "Cleansing Milk": "398.00",
  "Icelandic Mineral Soothing Essence": "750.00",
  "24h Perfection Moisturizing Cream": "298.00",
  "Sun Protection Cream": "198.00",
  "Aminolite Gel Cleanser": "438.00",
  "Hydrating Mask": "228.00",
  "Phyto-Placenta Serum": "198.00",
  "Aqua Boosting Essence": "498.00",
  "Bourbon Geranium Essential Oil": "398.00",
  "Bright Light Stem Cell Lipomask": "498.00",
  "Cellular Renewal Mask": "498.00",
  "Crystal Cell Hydra Plumping Ampoule": "598.00",
  "Hydro 5HA Quartz Ampoule": "698.00",
  "Hydro Cellular Cream Mask": "498.00",
  "Lavender Pure Essential Oil": "298.00",
  "Lemongrass Pure Essential Oil": "198.00",
  "Lily Stem Cell Ampoule": "798.00",
  "Luxe Mousse Cleanser": "398.00",
  "Luxe Soothing Stem Cell Lipomask": "498.00",
  "Multifocal Cellular Barrier": "698.00",
  "Peppermint Essential Oil": "198.00",
  "Radiance Absolute Filler Ampoule": "998.00",
  "Sigma Triple C+ Complex Ampoule": "798.00",
  "Skin Caviar Luxe Firming Ampoule": "998.00",
  "South Vintage Orange Essential Oil": "198.00",
  "Sun Screen Ultimate Youth Rose SPF50": "498.00",
  "Zinc Gluconate Ampoule": "598.00",
  "Hyaluronic Intensive Fluid": "398.00",
  "Barrier Repair Matrix": "278.00",
  "Balancing Essence": "198.00",
  "Phyto-Collagen Serum": "218.00",
  "Anti-Oxidant Serum": "208.00",
  "Cellular Blemish Cleanser": "538.00",
  "Purifying Acne Mask": "318.00",
  "Blemish Control Serum": "198.00",
  "Vitamin C Serum": "298.00",
  "Sea Mud Mask": "228.00",
  "Scar Serum": "208.00",
  "Hyaluronic Moisturizer": "298.00",
  "Rose Stem Cell Ampoule": "798.00",
  "Lightening Concentrate": "268.00",
  "Cell Eluminuz Eye Serum": "298.00",
  "Bio Mimic Serum": "228.00",
  "Spot-On Acne Treatment (SAT) Cream": "218.00",
  "Soothing Mineral Ampoule": "598.00",
  "Pore Minimizing Serum": "198.00",
  "Cellular Lightening Cream": "378.00",
  "Skin Comforting Cleanser": "708.00",
  "Oxidative Defense Booster": "218.00",
  "Cell Equilibrium Elixir": "588.00",
  "Assata Time Release Moisturizer 30ml": "398.00",
  "Luxe Multi Stem Cell Lifting Night Cream": "798.00",
  "Cellular Eye Moisturizer": "388.00",
  "Blue Lotus Stem Cell Ampoule": "698.00",
  "Anelia Bust Firming Cream": "368.00",
  "Advanced Bio Restorative Cream": "398.00"
};
const source='https://shop.assataskincare.com.my/collections/all-products';
const label=v=>'<div class="retail-price">RM'+v+'</div>';
let count=0;
html=html.replace(/<article class="assata-set pictured">[\s\S]*?<\/article>/g,card=>{
 const name=card.match(/<h3>(.*?)<\/h3>/)[1];
 if(!prices[name])return card;
 count++;
 let tag=label(prices[name]);
 if(name==='Barrier Repair Matrix')tag='<div class="retail-price"><a href="'+source+'/products/barrier-repair-matrix" target="_blank" rel="noopener">RM278.00 ↗</a> · <a href="'+source+'/products/barrier-repair-matrix-1" target="_blank" rel="noopener">RM1,800.00 ↗</a></div>';
 return card.replace('</h3>','</h3>'+tag).replace('%20and%20price','').replace(' and how much is it','').replace('价格是多少？','');
});
if(count!==56)throw Error('Check ASSATA catalogue: '+count);
html=html.replaceAll('Explore individual products. Confirm local availability and prices with Annie.','ASSATA online prices · 14 Dec 2026. Ask Annie about availability.').replaceAll('浏览单品，价格及库存请咨询 Annie。','ASSATA 官网价格 · 2026年12月14日。库存请咨询 Annie。')
.replace(/(<h3[^>]*>Blemish Control Serum<\/h3>)(?!<div class="retail-price")/,'$1'+label(prices['Blemish Control Serum']))
.replace(/(<h3[^>]*>Hyaluronic Moisturizer &amp; 24Hr Perfection Moisturizing Cream<\/h3>)/,'$1<div class="retail-price" data-en="RM298.00 each" data-zh="每款 RM298.00">RM298.00 each</div>');
html=html.replace(/<article[^>]*id="assata-(?:moisturizer|blemish)"[\s\S]*?<\/article>/g,c=>c.replaceAll('Price &amp; stock on enquiry','Ask Annie about stock').replaceAll('价格及库存请咨询','库存请咨询 Annie'))
.replace(/(<h3[^>]*>Cleanser Collection<\/h3>)/,'$1<div class="retail-price">Cleansing Milk · RM398.00<br>Aminolite Gel · RM438.00<br>Cellular Blemish · RM538.00</div>');
console.log('Verified '+count+' ASSATA price cards for production');
const enhance=`(()=>{
const track=document.getElementById('loungeTrack'),control=document.getElementById('musicToggle');
if(track&&control){
 const events=['click','keydown','touchend'];
 function stop(){events.forEach(e=>document.removeEventListener(e,start,true))}
 function start(e){if(e&&control.contains(e.target)){stop();return}
 if(track.paused)track.play().catch(()=>{});}
 track.addEventListener('play',stop,{once:true});
 events.forEach(e=>document.addEventListener(e,start,true));
 start();
}
const pics={'facial':'.assata-edit-img','hair':'.wax-photo','christmas':'.promo-poster','assata-trial':'.assata-hero-photo','oxy':'.package-image'};
for(const [id,selector] of Object.entries(pics)){
 const box=document.querySelector('#services .art-'+id),src=document.querySelector(selector);
 if(!box||!src)continue;
 const img=new Image();img.alt='';img.loading='lazy';img.decoding='async';
 img.src=src.src;
 if(id==='hair'){img.onerror=()=>{img.onerror=null;img.src=src.src};img.src='https://images.unsplash.com/photo-1540555700478-4be289fbecef?w=800&q=80'}
 box.className='ritual-photo ritual-'+id;box.replaceChildren(img);
}
})();`;
html=html.replace('</head>','<style>.retail-price{font:600 1.15rem/1.45 Georgia,serif;color:#68512f;margin:4px 0 16px;font-variant-numeric:tabular-nums}.retail-price a{text-decoration:underline;text-underline-offset:4px}.ritual-photo{width:100%;background:#f4ede1;overflow:hidden;height:clamp(190px,20vw,270px)}.ritual-photo img{display:block;width:100%;height:100%;object-fit:cover}.ritual-christmas img,.ritual-oxy img{object-fit:contain}</style></head>').replace('</body>','<script>'+enhance+'</script></body>');
html=html.replaceAll('annie-de-beaute.kimchiangstud.workers.dev','annies-de-beaute.kimchiangstud.workers.dev')
.replaceAll('DE BEAUTE','DE BEAUTÉ').replaceAll('De Beaute','De Beauté')
.replace(/<title>.*?<\/title>/,'<title>Annie’s De Beauté | Beauty &amp; Aesthetics in Kota Kinabalu</title>');
const upgrades="<style>\nh1,h2,.brand-title{font-family:'Bodoni 72','Iowan Old Style',Georgia,serif;text-wrap:balance}\n.assata-set[hidden]{display:none!important}\n.finder{display:flex;flex-wrap:wrap;gap:10px;align-items:center;margin:24px 0;padding:16px;background:#f0efe6;border-radius:12px}\n.finder input,.finder select,.finder button,#bookingForm input,#bookingForm select{min-height:46px;font-size:16px;min-width:0}\n.finder input,.finder select{border:1px solid #c5c8ba;background:white;padding:10px;border-radius:7px;color:#33463b;flex:1 1 190px}\n.finder input{flex-grow:3}.finder button,.more-info,.dates button{background:none;color:#415943;border:0;text-decoration:underline;text-underline-offset:4px;cursor:pointer;padding:10px}\n.more-info{margin-top:auto;font:inherit}.assata-set .btn{margin-top:0}\n#productView{margin:auto;width:min(92vw,460px);max-height:85dvh;overflow:auto;border:none;border-radius:16px;padding:24px;background:#fffdf8;color:#304236}\n#productView::backdrop{background:#15281db3}#productView img{width:100%;height:24vh;object-fit:contain}#productView h3{font:1.8rem Georgia;margin:12px 0}#productView button{float:right;font-size:24px;width:44px;height:44px;background:white;border:1px solid #ccc;border-radius:50%;cursor:pointer}\n.dates{display:flex;flex-wrap:wrap}.dates button{padding:8px 12px;min-height:44px}\n.ritual-photo{position:relative}.ritual-photo img{position:absolute;inset:0}\n@media(prefers-reduced-motion:no-preference){.assata-set,.ritual-photo img,.journey-tile{transition:transform .4s,box-shadow .4s}.assata-set:hover,.journey-tile:hover{transform:translateY(-3px);box-shadow:0 12px 32px #403a2114}.service:hover .ritual-photo img{transform:scale(1.04)}#productView[open]{animation:bloom .28s ease-out}@keyframes bloom{from{opacity:0;transform:translateY(12px)}}}\n@media(max-width:640px){.finder input{flex-basis:100%}.finder select{flex-basis:60%}.finder output{width:100%}.formgrid{grid-template-columns:minmax(0,1fr)!important}.field{min-width:0}input,textarea,select{font-size:16px!important;max-width:100%}#bookingResult{scroll-margin:100px;padding-bottom:60px}.assata-set{padding:16px}.ritual-photo{height:235px}body{padding-bottom:env(safe-area-inset-bottom)}}\n</style>\n<script>\n(()=>{\nconst q=s=>document.querySelector(s),grid=q('.assata-set-grid'),cards=[...grid.querySelectorAll('article')],t=(a,b)=>document.documentElement.lang.startsWith('zh')?b:a;\nconst types=[['All categories','全部类别'],['Cleansers','洁面',/cleans|cleansing/i],['Masks','面膜',/mask/i],['Ampoules','安瓶',/ampoule/i],['Sun care','防晒',/sun /i],['Essential oils','精油',/essential oil/i],['Serums & essences','精华',/serum|essence|fluid|elixir|booster|concentrate/i],['Creams & moisturizers','面霜与保湿',/.*/]];\ngrid.insertAdjacentHTML('beforebegin','<div class=\"finder\"><input type=\"search\" id=\"findProduct\"><select id=\"productType\"></select><button type=\"button\"></button><output aria-live=\"polite\"></output></div>');\ndocument.body.insertAdjacentHTML('beforeend','<dialog id=\"productView\" aria-labelledby=\"productName\"><button type=\"button\">×</button><img alt=\"\"><small></small><h3 id=\"productName\"></h3><div class=\"amount\"></div><p></p><a class=\"btn\" target=\"_blank\" rel=\"noopener\"></a></dialog>');\nconst field=q('#findProduct'),type=q('#productType'),view=q('#productView'),reset=q('.finder button');\nview.querySelector('button').onclick=()=>view.close();\nconst rows=cards.map(card=>{\nconst name=card.querySelector('h3').textContent,idx=types.findIndex(a=>a[2]?.test(name)),btn=document.createElement('button');\nbtn.type='button';btn.className='more-info';card.querySelector('.btn').before(btn);\nbtn.onclick=()=>{\nview.querySelector('img').src=card.querySelector('img').src;\nview.querySelector('small').textContent='ASSATA  /  '+t(...types[idx]);\nq('#productName').textContent=name;\nview.querySelector('.amount').replaceChildren(card.querySelector('.retail-price').cloneNode(true));\nview.querySelector('p').textContent=name==='Barrier Repair Matrix'?t('Two official listings share this name. Select a price to check the listing with ASSATA.','官网有两个同名商品。点击价格查看对应商品。'):t('Ask Annie about available sizes, stock and how this fits your routine.','向 Annie 了解规格、库存及如何搭配日常护理。');\nconst link=view.querySelector('.btn');link.textContent=t('Ask Annie on WhatsApp','通过 WhatsApp 咨询 Annie');link.href='https://wa.me/601126701663?text='+encodeURIComponent(t('Hi Annie, could you confirm sizes and availability for ASSATA '+name+'?','Annie 您好，请问 ASSATA '+name+' 有什么规格？有现货吗？'));\nview.querySelector('button').ariaLabel=t('Close','关闭');view.showModal();view.scrollTop=0};\nreturn {card,name,idx,btn}});\nfunction filter(){let n=0;for(const r of rows){const hay=[r.name,...types[r.idx].slice(0,2)].join(' ').toLowerCase();r.card.hidden=!!(+type.value&&+type.value!==r.idx)||!field.value.trim().toLowerCase().split(/\\s+/).every(w=>hay.includes(w));if(!r.card.hidden)n++}\nq('.finder output').textContent=n?t(n+(n===1?' product':' products'),n+' 款产品'):t('No matches. Try another name or clear filters.','没有符合的产品，请重置筛选。')}\nfield.oninput=type.onchange=filter;reset.onclick=()=>{field.value='';type.value='0';filter();field.focus()};\nconst date=q('#date');date.insertAdjacentHTML('afterend','<div class=\"dates\"><button type=\"button\"></button><button type=\"button\"></button></div>');\nconst days=[...document.querySelectorAll('.dates button')];days.forEach((b,i)=>b.onclick=()=>{refreshDateMin();const d=new Date(date.min+'T00:00:00Z');d.setUTCDate(d.getUTCDate()+i);date.value=d.toISOString().slice(0,10);date.dispatchEvent(new Event('input',{bubbles:true}));q('#time').focus()});\nq('#bookingForm').addEventListener('submit',()=>{if(!q('#bookingResult').hidden){q('#whatsapp').focus();q('#bookingResult').scrollIntoView({block:'center'})}});\nfunction language(){const selected=type.value||'0';type.replaceChildren(...types.map((a,i)=>new Option(t(...a),i)));type.value=selected;field.placeholder=field.ariaLabel=t('Search ASSATA products','搜索 ASSATA 产品');type.ariaLabel=t('Category','类别');reset.textContent=t('Reset','重置');rows.forEach(r=>{r.btn.textContent=t('View details','产品详情');r.btn.ariaLabel=r.btn.textContent+' '+r.name});days[0].textContent=t('Today','今天');days[1].textContent=t('Tomorrow','明天');filter()}\nlanguage();new MutationObserver(language).observe(document.documentElement,{attributes:true,attributeFilter:['lang']});\nfor(const [key,id] of Object.entries({facial:'1570172619644-dfd03ed5d881',oxy:'1512290923902-8a9f81dc236c',christmas:'1544161515-4ab6ce6db874'})){\n const img=q('.ritual-'+key+' img');if(!img)continue;const backup=img.src;img.onerror=()=>{img.onerror=null;img.src=backup};img.src='https://images.unsplash.com/photo-'+id+'?auto=format&fit=crop&w=900&q=82';img.style.objectFit='cover'}\n})();\n</script>";
html=html.replace('</body>',()=>upgrades+'</body>').replace('"@type":"BeautySalon",','"@type":"BeautySalon","areaServed":{"@type":"City","name":"Kota Kinabalu"},"hasOfferCatalog":{"@type":"OfferCatalog","name":"Facial care, waxing and aesthetics","url":"https://annies-de-beaute.kimchiangstud.workers.dev/#services"},');
fs.writeFileSync('dist/robots.txt','User-agent: *\nAllow: /\nSitemap: https://annies-de-beaute.kimchiangstud.workers.dev/sitemap.xml\n');
fs.writeFileSync('dist/sitemap.xml','<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9"><url><loc>https://annies-de-beaute.kimchiangstud.workers.dev/</loc></url></urlset>');
html=html.replace('</body>',()=>"<style>\n.brand-featured-photo{overflow:hidden;position:relative}.brand-featured-photo img{transition:opacity .5s}.brand-featured-photo .slide7{position:absolute;inset:0;width:100%;height:100%;object-fit:cover;opacity:0}\n.slideNav{display:flex;gap:10px;align-items:center;justify-content:flex-end;margin:10px 0;color:#495d49}\n.slideNav button,.bagrow button,.bagClose{border:1px solid #b6bda9;background:#fffdf8;color:#374839;border-radius:50%;width:44px;height:44px;cursor:pointer;font-size:20px}\n@media(prefers-reduced-motion:no-preference){.brand-hero-copy{animation:arrive .9s ease-out}.brand-featured-photo img{animation:drift 4s ease-out both}@keyframes arrive{from{opacity:0;transform:translateY(16px)}}@keyframes drift{from{transform:scale(1.045)}to{transform:scale(1)}}}\n@media(prefers-reduced-motion:reduce){.brand-featured-photo img{transition:none}}\n#bag7{margin:auto;width:min(94vw,540px);padding:22px;border:none;border-radius:18px;color:#314033;background:#fcfaf4;max-height:86dvh;overflow:auto}#bag7::backdrop{background:#142b22aa}#bag7 h2{font-size:2rem;margin:8px 0 20px}.bagClose{float:right}.bagrow{display:flex;align-items:center;gap:8px;border-top:1px solid #d6d6c9;padding:14px 0;flex-wrap:wrap}.bagrow strong{flex:1 1 145px}.bagrow small{display:block}.bagrow button{flex:none}.bag7total{display:block;font:1.6rem Georgia;margin:16px 0}.buy7{width:100%;margin:4px 0}.assata-set select{max-width:100%;padding:10px;font-size:16px}.pick7{display:flex;gap:12px;align-items:center;flex-wrap:wrap;background:#f5f2e9;padding:16px;margin:10px 0}.pick7 img{width:76px;height:84px;object-fit:contain}.pick7 span{flex:1 1 140px}.map7{width:100%;height:280px;border:0}.finder .basket7{background:#344e40;color:white;padding:10px 18px;text-decoration:none;border-radius:30px}.proof7{display:grid;grid-template-columns:1fr 1fr;gap:12px}.proof7 img{width:100%}\n</style>\n<script>\n(()=>{\nconst q=s=>document.querySelector(s),el=(tag,txt,cls)=>{const o=document.createElement(tag);o.textContent=txt||'';if(cls)o.className=cls;return o},t=(a,b)=>document.documentElement.lang.startsWith('zh')?b:a;\nfunction button(txt,fn,cls){const b=el('button',txt,cls);b.type='button';b.onclick=fn;return b}\nconst money=n=>'RM'+n.toLocaleString('en-MY',{minimumFractionDigits:2,maximumFractionDigits:2});\nconst activity=(event,i)=>{if(navigator.doNotTrack==='1'||navigator.globalPrivacyControl)return;fetch('/activity?event='+event+(i==null?'':'&item='+i),{method:'POST',credentials:'omit',referrerPolicy:'no-referrer',keepalive:true}).catch(()=>{})};\nactivity('visit');\nconst hero=q('.brand-featured-photo'),slides=[hero.querySelector('img')],nav=el('div','','slideNav'),caption=el('span');\nlet slide=0;\nfor(const selector of ['.assata-edit-img','#assata-moisturizer img']){\n const photo=q(selector);if(!photo)continue;const img=el('img','','slide7');img.src=photo.src;img.alt=photo.alt;hero.insertBefore(img,hero.querySelector('span'));slides.push(img)}\nfunction move(n){slide=(slide+n+slides.length)%slides.length;slides.forEach((img,i)=>{img.style.opacity=i===slide?'1':'0';img.setAttribute('aria-hidden',String(i!==slide))});caption.textContent=['ASSATA',t('Cleansers','洁面系列'),t('Moisturizers','保湿系列')][slide]+'  ·  0'+(slide+1)+' / 0'+slides.length}\nconst prev=button('←',()=>move(-1)),next=button('→',()=>move(1));nav.append(caption,prev,next);hero.after(nav);\nconst bag=el('dialog');bag.id='bag7';bag.setAttribute('aria-labelledby','bagTitle7');document.body.append(bag);\nconst entries=[...document.querySelectorAll('.assata-set')].map((c,i)=>({i,c,name:c.querySelector('h3').textContent,img:c.querySelector('img'),prices:[...c.querySelector('.retail-price').textContent.matchAll(/RM([0-9,.]+)/g)].map(m=>Number(m[1].replaceAll(',','')))}));\nconst basket=button('',show,'basket7'),topBag=button('',show,'btn alt');q('.finder').append(basket);q('.brand-actions').append(topBag);\nlet items={};try{items=JSON.parse(sessionStorage.getItem('annie7')||'{}')}catch{}\nfunction sync(){let n=0;for(const [k,v] of Object.entries(items)){const [i,j]=k.split('-');if(!entries[i]?.prices[j]||!Number.isInteger(v)||v<1||v>99){delete items[k];continue}n+=v}\ntry{sessionStorage.setItem('annie7',JSON.stringify(items))}catch{}\nbasket.textContent=topBag.textContent=t('Bag','购物袋')+' ('+n+')'}\nfunction add(r,j=0){const k=r.i+'-'+j;items[k]=Math.min(99,(items[k]||0)+1);activity('bag',r.i);sync();show()}\nfunction show(){bag.replaceChildren();const close=button('×',()=>bag.close(),'bagClose');close.ariaLabel=t('Close','关闭');const title=el('h2',t('Your bag','购物袋'));title.id='bagTitle7';bag.append(close,title);\nlet total=0;const lines=[];\nfor(const [k,v] of Object.entries(items)){const [i,j]=k.split('-'),r=entries[i],price=r.prices[j],row=el('div','','bagrow'),name=el('strong',r.name);total+=price*v;name.append(el('small',money(price)+' × '+v+' = '+money(price*v)));lines.push(r.name+' × '+v+' @ '+money(price)+' = '+money(price*v));\nfunction change(d){items[k]+=d;sync();show()}\nconst minus=button('−',()=>change(-1)),plus=button('+',()=>change(1));minus.ariaLabel=t('Decrease ','减少 ')+r.name;plus.ariaLabel=t('Increase ','增加 ')+r.name;plus.disabled=v>=99;\nrow.append(name,minus,el('span',String(v)),plus);bag.append(row)}\nif(total){bag.append(el('strong',t('Subtotal ','小计 ')+money(total),'bag7total'),el('p',t('Confirm stock, delivery and final price with Annie before paying.','付款前请与 Annie 确认库存、运费与总价。')));\nconst link=el('a',t('Review order in WhatsApp','在 WhatsApp 查看订单'),'btn');link.target='_blank';link.rel='noopener';link.href='https://wa.me/601126701663?text='+encodeURIComponent([t('Hi Annie, please confirm this ASSATA order:','Annie 您好，请确认以下 ASSATA 订单：'),...lines,t('Subtotal ','小计 ')+money(total)].join('\\n'));link.onclick=()=>activity('order');bag.append(link)}\nelse bag.append(el('p',t('Your bag is empty.','购物袋是空的。')));\nbag.append(button(t('Continue shopping','继续选购'),()=>{bag.close();location.hash='assata-catalogue'},'btn alt buy7'));if(!bag.open)bag.showModal()}\nfor(const r of entries){const link=r.c.querySelector('.btn');if(r.prices.length>1){r.sel=el('select');r.sel.append(new Option('—',''));r.prices.forEach((p,i)=>r.sel.append(new Option(money(p),i)));link.before(r.sel)}\nr.add=button('',()=>{if(r.sel&&!r.sel.value){r.sel.focus();r.sel.reportValidity();return}add(r,r.sel?Number(r.sel.value):0)},'btn buy7');link.before(r.add);\nr.c.querySelector('.more-info').addEventListener('click',()=>{activity('details',r.i);q('#productView .buy7')?.remove();const b=button(r.add.textContent,()=>{q('#productView').close();if(r.sel){r.sel.scrollIntoView({block:'center'});r.sel.focus()}else add(r)},'btn buy7');q('#productView').append(b)})}\nconst suggestions=el('div');q('#result').append(suggestions);\nfunction recommend(){suggestions.replaceChildren();if(!currentResult||q('#result').hidden)return;q('#result').append(suggestions);\nconst {topic,goal,budget}=currentResult;\nconst choices={radiance:[5,10,7,12],sensitive:[47,38,1],congestion:[34,33,32,43],tone:[35,3,40,46],mature:[6,31,49,51],maintenance:[3,0,9,4],unsure:[3,5,0]}[topic];if(!choices)return;\nconst [lo,hi]={under100:[0,99], '100to300':[100,300],'300to500':[300,500],over500:[501,Infinity],flexible:[0,Infinity]}[budget];\nconst list=choices.map(i=>entries[i]).filter(r=>r.prices[0]>=lo&&r.prices[0]<=hi);\nif(goal==='routine')list.reverse();\nsuggestions.append(el('h3',t('Products to discuss with Annie','可向 Annie 咨询的产品')),el('p',list.length?t('Based on your selected concern and budget per item. Confirm suitability before use.','按护理需求及单件预算筛选，使用前请确认是否适合。'):t('No matching products in this budget. Ask Annie about alternatives.','此预算内没有合适的选项，请向 Annie 咨询。')));\nfor(const r of list.slice(0,2)){const row=el('div','','pick7'),img=el('img');img.src=r.img.src;img.alt=r.name;row.append(img,el('span',r.name+' · '+money(r.prices[0])),button(t('Add to bag','加入购物袋'),()=>add(r),'btn'));suggestions.append(row)}}\nq('#quiz').addEventListener('submit',recommend);\nq('#whatsapp').addEventListener('click',()=>activity('booking'));\nconst place='LamLam Eyelash & Eyebrows, Shoplot G05 Lido Avenue, Lorong Dalapan, Kampung Seronok, 88300 Kota Kinabalu, Sabah',dest=encodeURIComponent(place),map=el('div','','wrap'),directions=el('a','','btn'),openMap=button('',()=>{const frame=el('iframe','','map7');frame.src='https://maps.google.com/maps?q='+dest+'&z=16&output=embed';frame.title='LamLam Eyelash & Eyebrows · G05';frame.referrerPolicy='no-referrer';openMap.replaceWith(frame)},'btn alt'),notice=el('p','','fine');\ndirections.href='https://www.google.com/maps/dir/?api=1&destination='+dest;directions.target='_blank';directions.rel='noopener';map.append(el('h3','LamLam Eyelash & Eyebrows'),el('p','Shoplot G05 Lido Avenue, Lorong Dalapan, Kampung Seronok, 88300 Kota Kinabalu, Sabah'),directions,openMap,notice);(q('#visit')||q('#booking')).append(map);\nconst proof=el('section','','wrap'),stories=[],reviews=[];\nfunction renderProof(){proof.replaceChildren();for(const s of stories.filter(x=>x.consent&&x.before&&x.after)){const pair=el('div','','proof7');for(const [src,label] of [[s.before,t('Before','护理前')],[s.after,t('After','护理后')]]){const fig=el('figure'),img=el('img');img.src=src;img.alt=label;img.loading='lazy';fig.append(img,el('figcaption',label));pair.append(fig)}proof.append(el('h3',s.treatment),pair)}\nfor(const r of reviews.filter(x=>x.verified&&x.consent&&x.quote)){const block=el('blockquote',r.quote);block.append(el('footer',r.credit));proof.append(block)}\nif(proof.childElementCount){proof.prepend(el('h2',t('Client stories','顾客分享')));q('#photo-gallery').after(proof)}}\nfunction translate(){const visit=q('#visit');for(const a of visit.querySelectorAll('a'))if(/maps|goo.gl/.test(a.href)){a.href=directions.href;if(a!==directions)a.textContent=t('Find Shoplot G05','导航至 G05')}for(const p of visit.querySelectorAll('p'))if(/exact unit|店铺单位|具体单位|确切单位|详细地址/.test(p.dataset.en||p.textContent))p.textContent=t('Please confirm your appointment time with Annie before visiting.','请提前与 Annie 确认预约时间。');prev.ariaLabel=t('Previous image','上一张');next.ariaLabel=t('Next image','下一张');move(0);sync();for(const r of entries){r.add.textContent=t('Add to bag','加入购物袋');if(r.sel){r.sel.required=true;r.sel.ariaLabel=r.sel.options[0].textContent=t('Choose a listing','选择商品价格')}}directions.textContent=t('Directions to Shoplot G05','导航至 G05 店铺');openMap.textContent=t('Load Google Map','加载谷歌地图');notice.textContent=t('We count visits, product views and order link clicks without saving your quiz or booking answers.','网站统计浏览量、产品查看及订单链接点击，不记录问卷及预约内容。');recommend();renderProof()}\ntranslate();new MutationObserver(translate).observe(document.documentElement,{attributes:true,attributeFilter:['lang']});\n})();\n</script>"+'</body>');
html=html.replace('"streetAddress":"Lido Avenue"','"streetAddress":"Shoplot G05 Lido Avenue, Lorong Dalapan, Kampung Seronok","postalCode":"88300"');
html=html.replace('</head>',"<style>#lamfinity{background:linear-gradient(120deg,#f6f3ec,#e5edee);padding:clamp(36px,6vw,90px) 0;scroll-margin-top:90px}.lamwrap{display:grid;grid-template-columns:0.87fr 1.4fr;align-items:center;gap:5%}.lamcopy h2{font:clamp(34px,3.8vw,64px)/1.05 Georgia,serif;color:#283e48;margin:20px 0}.lamcopy small{display:block;letter-spacing:.17em;color:#526470;margin:20px 0}.lamline{font:italic 1.25rem/1.4 Georgia,serif}.lammedia{display:grid;grid-template-columns:1fr 1fr;gap:14px;min-width:0}.lammedia figure{margin:0;min-width:0}.lammedia img,.lammedia video{display:block;width:100%;height:auto;aspect-ratio:3/4;object-fit:contain;background:#142128;border-radius:8px}.lammedia figcaption{margin-top:9px;font-size:.85rem;color:#425861}@media(max-width:900px){.lamwrap{grid-template-columns:100%;gap:28px}}@media(max-width:560px){.lammedia{grid-template-columns:100%;gap:22px}}</style>"+'</head>').replace('<section id="products"',()=>"<section id=\"lamfinity\" aria-labelledby=\"lamtitle\"><div class=\"wrap lamwrap\">\n<div class=\"lamcopy\"><div class=\"eyebrow\">LAMFINITY &nbsp; | &nbsp; DIAMOND SKINCARE COLLECTION 💎</div>\n<h2 id=\"lamtitle\" data-en=\"Diamond Skincare Collection\" data-zh=\"钻石奢护系列\">Diamond Skincare Collection</h2>\n<p data-en=\"Combining advanced biotechnology with refined skincare expertise, our collection focuses on skin barrier support, hydration, rejuvenation and radiance.\" data-zh=\"融合现代生物科技与精研护肤理念，专注肌肤屏障养护、抗初老、保湿修护及焕亮肤色。\">Combining advanced biotechnology with refined skincare expertise, our collection focuses on skin barrier support, hydration, rejuvenation and radiance.</p>\n<p data-en=\"A complete five-step skincare regimen designed to promote smoother, firmer and healthier-looking skin.\" data-zh=\"从基础清洁到进阶抗老，打造完整的五重护肤体系，让肌肤呈现细腻、紧致、水润的健康光泽。\">A complete five-step skincare regimen designed to promote smoother, firmer and healthier-looking skin.</p>\n<p class=\"lamline\" data-en=\"Powered by Science. Defined by Quality. Inspired by Beauty.\" data-zh=\"以科技赋能护肤，以品质定义美丽。\">Powered by Science. Defined by Quality. Inspired by Beauty.</p>\n<small>SCIENCE · NATURE · LUXURY</small>\n<a class=\"btn\" href=\"https://wa.me/601126701663?text=Hi%20Annie%2C%20please%20tell%20me%20about%20the%20LAMFINITY%20Diamond%20Skincare%20Collection.\" target=\"_blank\" rel=\"noopener\" data-en=\"Ask Annie about LAMFINITY\" data-zh=\"咨询 LAMFINITY 系列\">Ask Annie about LAMFINITY</a></div>\n<div class=\"lammedia\"><figure><a href=\"/lamfinity.jpg\" target=\"_blank\" rel=\"noopener\"><img loading=\"lazy\" width=\"960\" height=\"1280\" src=\"/lamfinity.jpg\" alt=\"LAMFINITY Diamond Skincare Collection · 钻石奢护系列\"></a><figcaption data-en=\"View full photo ↗\" data-zh=\"查看原图 ↗\">View full photo ↗</figcaption></figure>\n<figure><video controls playsinline preload=\"metadata\" aria-label=\"LAMFINITY Diamond Skincare Collection\" src=\"/lamfinity.mp4\"></video><figcaption data-en=\"Collection film\" data-zh=\"系列短片\">Collection film</figcaption></figure></div></div></section>"+'<section id="products"').replace('</body>',"<script>(()=>{const v=document.querySelector('#lamfinity video'),m=document.getElementById('loungeTrack');let resume=false;if(!m)return;v.addEventListener('play',()=>{resume=!m.paused;m.pause()});m.addEventListener('play',()=>{if(!v.paused){resume=false;v.pause()}});v.addEventListener('pause',()=>{if(resume&&!v.seeking){resume=false;m.play().catch(()=>{})}})})();</script>"+'</body>').replace(/(<section id="(?:photo-gallery|products)"[\s\S]*?<div class="category-directory"[^>]*>)/g,'$1<a href="#lamfinity"><strong>LAMFINITY</strong><span data-en="Diamond collection" data-zh="钻石奢护系列">Diamond collection</span></a>');
// Keep the first HTML response small and reuse identical catalogue photos.
const {createHash}=require('node:crypto');
fs.mkdirSync('dist/assets/photos',{recursive:true});
html=html.replace(/(<img\b[^>]*?\bsrc=")data:image\/(webp|jpeg|png|avif);base64,([A-Za-z0-9+/=]{1024,})"/gi,
 (match,prefix,type,data)=>{
  const bytes=Buffer.from(data,'base64');
  const hash=createHash('sha256').update(bytes).digest('hex').slice(0,24);
  const path='assets/photos/'+hash+'.'+type;
  fs.writeFileSync('dist/'+path,bytes);
  return prefix+path+'"';
 });
html=html
 .replaceAll('Products featured in the supplied brand materials. Ask Annie which products are currently available and appropriate for your routine.','Explore the collection and ask Annie what’s in stock and which products suit your routine.')
 .replaceAll('Browse the supplied promotional imagery and explore the corresponding treatment or product details.','Tap a photo to take a closer look or explore the treatment and product details.')
 .replaceAll('Advertised price from Annie’s poster. Confirm validity, inclusions and availability before booking. Poster labelled AI content on Instagram.','Ask Annie what’s included and whether the offer is still available. Instagram labels the poster as AI content.')
 .replaceAll('价格来自 Annie 的宣传图。预约前请确认优惠期限、内容及名额。Instagram 标注该图为 AI 内容。','预约前，请向 Annie 确认优惠期限、护理内容及名额。Instagram 标注此海报为 AI 内容。')
 .replaceAll('The supplied event photograph identifies ASSATA as a Most Preferred Brand. This is recognition shown for ASSATA, not a personal award or qualification for Annie’s De Beauté.','The event photo shows ASSATA’s Most Preferred Brand recognition.')
 .replace(/所提供的活动照片显示 ASSATA 获评 Most Preferred Brand。此为 ASSATA 品牌荣誉，并非 Annie’s De Beaut[eé] 的个人奖项或资质。/g,'活动照片展示了 ASSATA 品牌获得的 Most Preferred Brand 荣誉。');
// Load the soundtrack independently of the booking scripts.
html=html.replace(/data:audio\/mpeg;base64,([A-Za-z0-9+/=]+)/g,(_,data)=>{
 const bytes=Buffer.from(data,'base64');
 const path='assets/lounge-'+createHash('sha256').update(bytes).digest('hex').slice(0,20)+'.mp3';
 fs.writeFileSync('dist/'+path,bytes);
 return path;
});
html=html.replace('<form class="panel" id="bookingForm">','<p id="bookingLoading" class="fine" role="status">Loading appointment options… 正在加载预约选项… <a href="https://wa.me/601126701663">WhatsApp Annie</a></p><form class="panel" id="bookingForm">')
.replace('</head>','<style>#bookingForm:has(#topic:empty),#bookingLoading:has(+ form #topic option){display:none}</style></head>')
.replace('</body>','<script>if(document.querySelector("#topic option"))document.getElementById("bookingLoading")?.remove()</script></body>');
fs.writeFileSync(file,html);
ANNIE_SITE

# Keep collection shortcuts consistent, including dynamically rendered cards.
node <<'COLLECTIONS'
const fs = require('fs');
const file = 'dist/index.html';
const shortcuts = `<style>
#lamfinity,#assata-catalogue{scroll-margin-top:110px}
#products .category-directory .category-link{min-width:0;overflow-wrap:anywhere}
#products .category-directory .category-link:focus-visible{outline:2px solid currentColor;outline-offset:3px}
@media(max-width:600px){#products .category-directory{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:10px}}
</style><script>
function updateCollectionLinks(){
    document.querySelectorAll('.category-directory').forEach(styleCollection);
}
function styleCollection(directory){
  if (!directory) return;
  const diamond = directory.querySelector('a[href="#lamfinity"]');
  if (diamond) {
    diamond.classList.add('category-link');
    if (!diamond.querySelector('[aria-hidden]')) diamond.insertAdjacentHTML('beforeend','<span aria-hidden="true">↗</span>');
  }
  const assata = directory.querySelector('a[href="#assata"]');
  if (assata && document.getElementById('assata-catalogue')) assata.href = '#assata-catalogue';
}
window.addEventListener('load',updateCollectionLinks);
updateCollectionLinks();
</script>`;
fs.writeFileSync(file,fs.readFileSync(file,'utf8').replace('</body>',shortcuts+'</body>'));
COLLECTIONS
