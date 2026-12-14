#!/usr/bin/env bash
set -euo pipefail
mkdir -p dist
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
const upgrades="<style>\nh1,h2,.brand-title{font-family:'Bodoni 72','Iowan Old Style',Georgia,serif;text-wrap:balance}\n.assata-set[hidden]{display:none!important}\n.finder{display:flex;flex-wrap:wrap;gap:10px;align-items:center;margin:24px 0;padding:16px;background:#f0efe6;border-radius:12px}\n.finder input,.finder select,.finder button,#bookingForm input,#bookingForm select{min-height:46px;font-size:16px;min-width:0}\n.finder input,.finder select{border:1px solid #c5c8ba;background:white;padding:10px;border-radius:7px;color:#33463b;flex:1 1 190px}\n.finder input{flex-grow:3}.finder button,.more-info,.dates button{background:none;color:#415943;border:0;text-decoration:underline;text-underline-offset:4px;cursor:pointer;padding:10px}\n.more-info{margin-top:auto;font:inherit}.assata-set .btn{margin-top:0}\n#productView{margin:auto;width:min(92vw,460px);max-height:85dvh;overflow:auto;border:none;border-radius:16px;padding:24px;background:#fffdf8;color:#304236}\n#productView::backdrop{background:#15281db3}#productView img{width:100%;height:24vh;object-fit:contain}#productView h3{font:1.8rem Georgia;margin:12px 0}#productView button{float:right;font-size:24px;width:44px;height:44px;background:white;border:1px solid #ccc;border-radius:50%;cursor:pointer}\n.dates{display:flex;flex-wrap:wrap}.dates button{padding:8px 12px;min-height:44px}\n.ritual-photo{position:relative}.ritual-photo img{position:absolute;inset:0}\n@media(prefers-reduced-motion:no-preference){.assata-set,.ritual-photo img,.journey-tile{transition:transform .4s,box-shadow .4s}.assata-set:hover,.journey-tile:hover{transform:translateY(-3px);box-shadow:0 12px 32px #403a2114}.service:hover .ritual-photo img{transform:scale(1.04)}#productView[open]{animation:bloom .28s ease-out}@keyframes bloom{from{opacity:0;transform:translateY(12px)}}}\n@media(max-width:640px){.finder input{flex-basis:100%}.finder select{flex-basis:60%}.finder output{width:100%}.formgrid{grid-template-columns:minmax(0,1fr)!important}.field{min-width:0}input,textarea,select{font-size:16px!important;max-width:100%}#bookingResult{scroll-margin:100px;padding-bottom:60px}.assata-set{padding:16px}.ritual-photo{height:235px}body{padding-bottom:env(safe-area-inset-bottom)}}\n</style>\n<script>\n(()=>{\nconst q=s=>document.querySelector(s),grid=q('.assata-set-grid'),cards=[...grid.querySelectorAll('article')],t=(a,b)=>document.documentElement.lang.startsWith('zh')?b:a;\nconst types=[['All categories','全部类别'],['Cleansers','洁面',/cleans|cleansing/i],['Masks','面膜',/mask/i],['Ampoules','安瓶',/ampoule/i],['Sun care','防晒',/sun /i],['Essential oils','精油',/essential oil/i],['Serums & essences','精华',/serum|essence|fluid|elixir|booster|concentrate/i],['Creams & moisturizers','面霜与保湿',/.*/]];\ngrid.insertAdjacentHTML('beforebegin','<div class=\"finder\"><input type=\"search\" id=\"findProduct\"><select id=\"productType\"></select><button type=\"button\"></button><output aria-live=\"polite\"></output></div>');\ndocument.body.insertAdjacentHTML('beforeend','<dialog id=\"productView\" aria-labelledby=\"productName\"><button type=\"button\">×</button><img alt=\"\"><small></small><h3 id=\"productName\"></h3><div class=\"amount\"></div><p></p><a class=\"btn\" target=\"_blank\" rel=\"noopener\"></a></dialog>');\nconst field=q('#findProduct'),type=q('#productType'),view=q('#productView'),reset=q('.finder button');\nview.querySelector('button').onclick=()=>view.close();\nconst rows=cards.map(card=>{\nconst name=card.querySelector('h3').textContent,idx=types.findIndex(a=>a[2]?.test(name)),btn=document.createElement('button');\nbtn.type='button';btn.className='more-info';card.querySelector('.btn').before(btn);\nbtn.onclick=()=>{\nview.querySelector('img').src=card.querySelector('img').src;\nview.querySelector('small').textContent='ASSATA  /  '+t(...types[idx]);\nq('#productName').textContent=name;\nview.querySelector('.amount').replaceChildren(card.querySelector('.retail-price').cloneNode(true));\nview.querySelector('p').textContent=name==='Barrier Repair Matrix'?t('Two official listings share this name. Select a price to check the listing with ASSATA.','官网有两个同名商品。点击价格查看对应商品。'):t('Ask Annie about available sizes, stock and how this fits your routine.','向 Annie 了解规格、库存及如何搭配日常护理。');\nconst link=view.querySelector('.btn');link.textContent=t('Ask Annie on WhatsApp','通过 WhatsApp 咨询 Annie');link.href='https://wa.me/601126701663?text='+encodeURIComponent(t('Hi Annie, could you confirm sizes and availability for ASSATA '+name+'?','Annie 您好，请问 ASSATA '+name+' 有什么规格？有现货吗？'));\nview.querySelector('button').ariaLabel=t('Close','关闭');view.showModal();view.scrollTop=0};\nreturn {card,name,idx,btn}});\nfunction filter(){let n=0;for(const r of rows){const hay=[r.name,...types[r.idx].slice(0,2)].join(' ').toLowerCase();r.card.hidden=!!(+type.value&&+type.value!==r.idx)||!field.value.trim().toLowerCase().split(/\\s+/).every(w=>hay.includes(w));if(!r.card.hidden)n++}\nq('.finder output').textContent=n?t(n+' products',n+' 款产品'):t('No matches. Try another name or clear filters.','没有符合的产品，请重置筛选。')}\nfield.oninput=type.onchange=filter;reset.onclick=()=>{field.value='';type.value='0';filter();field.focus()};\nconst date=q('#date');date.insertAdjacentHTML('afterend','<div class=\"dates\"><button type=\"button\"></button><button type=\"button\"></button></div>');\nconst days=[...document.querySelectorAll('.dates button')];days.forEach((b,i)=>b.onclick=()=>{refreshDateMin();const d=new Date(date.min+'T00:00:00Z');d.setUTCDate(d.getUTCDate()+i);date.value=d.toISOString().slice(0,10);date.dispatchEvent(new Event('input',{bubbles:true}));q('#time').focus()});\nq('#bookingForm').addEventListener('submit',()=>{if(!q('#bookingResult').hidden){q('#whatsapp').focus();q('#bookingResult').scrollIntoView({block:'center'})}});\nfunction language(){const selected=type.value||'0';type.replaceChildren(...types.map((a,i)=>new Option(t(...a),i)));type.value=selected;field.placeholder=field.ariaLabel=t('Search ASSATA products','搜索 ASSATA 产品');type.ariaLabel=t('Category','类别');reset.textContent=t('Reset','重置');rows.forEach(r=>{r.btn.textContent=t('View details','产品详情');r.btn.ariaLabel=r.btn.textContent+' '+r.name});days[0].textContent=t('Today','今天');days[1].textContent=t('Tomorrow','明天');filter()}\nlanguage();new MutationObserver(language).observe(document.documentElement,{attributes:true,attributeFilter:['lang']});\nfor(const [key,id] of Object.entries({facial:'1570172619644-dfd03ed5d881',oxy:'1512290923902-8a9f81dc236c',christmas:'1544161515-4ab6ce6db874'})){\n const img=q('.ritual-'+key+' img');if(!img)continue;const backup=img.src;img.onerror=()=>{img.onerror=null;img.src=backup};img.src='https://images.unsplash.com/photo-'+id+'?auto=format&fit=crop&w=900&q=82';img.style.objectFit='cover'}\n})();\n</script>";
html=html.replace('</body>',()=>upgrades+'</body>').replace('"@type":"BeautySalon",','"@type":"BeautySalon","areaServed":{"@type":"City","name":"Kota Kinabalu"},"hasOfferCatalog":{"@type":"OfferCatalog","name":"Facial care, waxing and aesthetics","url":"https://annies-de-beaute.kimchiangstud.workers.dev/#services"},');
fs.writeFileSync('dist/robots.txt','User-agent: *\nAllow: /\nSitemap: https://annies-de-beaute.kimchiangstud.workers.dev/sitemap.xml\n');
fs.writeFileSync('dist/sitemap.xml','<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9"><url><loc>https://annies-de-beaute.kimchiangstud.workers.dev/</loc></url></urlset>');
fs.writeFileSync(file,html);
ANNIE_SITE
