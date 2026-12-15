#!/usr/bin/env bash
set -euo pipefail
mkdir -p dist
cp annie-lew-portrait.jpeg lamfinity.jpg lamfinity.mp4 dist/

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
(async()=>{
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
html=html.replaceAll('annie-de-beaute.kimchiangstud.workers.dev','anniesdebeaute.pages.dev')
.replaceAll('DE BEAUTE','DE BEAUTÉ').replaceAll('De Beaute','De Beauté')
.replace(/<title>.*?<\/title>/,'<title>Annie’s De Beauté | Beauty &amp; Aesthetics in Kota Kinabalu</title>');
const upgrades="<style>\nh1,h2,.brand-title{font-family:'Bodoni 72','Iowan Old Style',Georgia,serif;text-wrap:balance}\n.assata-set[hidden]{display:none!important}\n.finder{display:flex;flex-wrap:wrap;gap:10px;align-items:center;margin:24px 0;padding:16px;background:#f0efe6;border-radius:12px}\n.finder input,.finder select,.finder button,#bookingForm input,#bookingForm select{min-height:46px;font-size:16px;min-width:0}\n.finder input,.finder select{border:1px solid #c5c8ba;background:white;padding:10px;border-radius:7px;color:#33463b;flex:1 1 190px}\n.finder input{flex-grow:3}.finder button,.more-info,.dates button{background:none;color:#415943;border:0;text-decoration:underline;text-underline-offset:4px;cursor:pointer;padding:10px}\n.more-info{margin-top:auto;font:inherit}.assata-set .btn{margin-top:0}\n#productView{margin:auto;width:min(92vw,460px);max-height:85dvh;overflow:auto;border:none;border-radius:16px;padding:24px;background:#fffdf8;color:#304236}\n#productView::backdrop{background:#15281db3}#productView img{width:100%;height:24vh;object-fit:contain}#productView h3{font:1.8rem Georgia;margin:12px 0}#productView button{float:right;font-size:24px;width:44px;height:44px;background:white;border:1px solid #ccc;border-radius:50%;cursor:pointer}\n.dates{display:flex;flex-wrap:wrap}.dates button{padding:8px 12px;min-height:44px}\n.ritual-photo{position:relative}.ritual-photo img{position:absolute;inset:0}\n@media(prefers-reduced-motion:no-preference){.assata-set,.ritual-photo img,.journey-tile{transition:transform .4s,box-shadow .4s}.assata-set:hover,.journey-tile:hover{transform:translateY(-3px);box-shadow:0 12px 32px #403a2114}.service:hover .ritual-photo img{transform:scale(1.04)}#productView[open]{animation:bloom .28s ease-out}@keyframes bloom{from{opacity:0;transform:translateY(12px)}}}\n@media(max-width:640px){.finder input{flex-basis:100%}.finder select{flex-basis:60%}.finder output{width:100%}.formgrid{grid-template-columns:minmax(0,1fr)!important}.field{min-width:0}input,textarea,select{font-size:16px!important;max-width:100%}#bookingResult{scroll-margin:100px;padding-bottom:60px}.assata-set{padding:16px}.ritual-photo{height:235px}body{padding-bottom:env(safe-area-inset-bottom)}}\n</style>\n<script>\n(()=>{\nconst q=s=>document.querySelector(s),t=(a,b)=>document.documentElement.lang.startsWith('zh')?b:a;\nconst date=q('#date');date.insertAdjacentHTML('afterend','<div class=\"dates\"><button type=\"button\"></button><button type=\"button\"></button></div>');\nconst days=[...document.querySelectorAll('.dates button')];days.forEach((b,i)=>b.onclick=()=>{refreshDateMin();const d=new Date(date.min+'T00:00:00Z');d.setUTCDate(d.getUTCDate()+i);date.value=d.toISOString().slice(0,10);date.dispatchEvent(new Event('input',{bubbles:true}));q('#time').focus()});\nq('#bookingForm').addEventListener('submit',()=>{if(!q('#bookingResult').hidden){q('#whatsapp').focus();q('#bookingResult').scrollIntoView({block:'center'})}});\nfunction language(){days[0].textContent=t('Today','今天');days[1].textContent=t('Tomorrow','明天')}\nlanguage();new MutationObserver(language).observe(document.documentElement,{attributes:true,attributeFilter:['lang']});\nfor(const [key,id] of Object.entries({facial:'1570172619644-dfd03ed5d881',oxy:'1512290923902-8a9f81dc236c',christmas:'1544161515-4ab6ce6db874'})){\n const img=q('.ritual-'+key+' img');if(!img)continue;const backup=img.src;img.onerror=()=>{img.onerror=null;img.src=backup};img.src='https://images.unsplash.com/photo-'+id+'?auto=format&fit=crop&w=900&q=82';img.style.objectFit='cover'}\n})();\n</script>";
html=html.replace('</body>',()=>upgrades+'</body>').replace('"@type":"BeautySalon",','"@type":"BeautySalon","areaServed":{"@type":"City","name":"Kota Kinabalu"},"hasOfferCatalog":{"@type":"OfferCatalog","name":"Facial care, waxing and aesthetics","url":"https://anniesdebeaute.pages.dev/#services"},');
fs.writeFileSync('dist/robots.txt','User-agent: *\nAllow: /\nSitemap: https://anniesdebeaute.pages.dev/sitemap.xml\n');
fs.writeFileSync('dist/sitemap.xml','<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9"><url><loc>https://anniesdebeaute.pages.dev/</loc></url></urlset>');
html=html.replace('</body>',()=>"<style>\n.brand-featured-photo{overflow:hidden;position:relative}.brand-featured-photo img{transition:opacity .5s}.brand-featured-photo .slide7{position:absolute;inset:0;width:100%;height:100%;object-fit:cover;opacity:0}\n.slideNav{display:flex;gap:10px;align-items:center;justify-content:flex-end;margin:10px 0;color:#495d49}\n.slideNav button,.bagrow button,.bagClose{border:1px solid #b6bda9;background:#fffdf8;color:#374839;border-radius:50%;width:44px;height:44px;cursor:pointer;font-size:20px}\n@media(prefers-reduced-motion:no-preference){.brand-hero-copy{animation:arrive .9s ease-out}.brand-featured-photo img{animation:drift 4s ease-out both}@keyframes arrive{from{opacity:0;transform:translateY(16px)}}@keyframes drift{from{transform:scale(1.045)}to{transform:scale(1)}}}\n@media(prefers-reduced-motion:reduce){.brand-featured-photo img{transition:none}}\n#bag7{margin:auto;width:min(94vw,540px);padding:22px;border:none;border-radius:18px;color:#314033;background:#fcfaf4;max-height:86dvh;overflow:auto}#bag7::backdrop{background:#142b22aa}#bag7 h2{font-size:2rem;margin:8px 0 20px}.bagClose{float:right}.bagrow{display:flex;align-items:center;gap:8px;border-top:1px solid #d6d6c9;padding:14px 0;flex-wrap:wrap}.bagrow strong{flex:1 1 145px}.bagrow small{display:block}.bagrow button{flex:none}.bag7total{display:block;font:1.6rem Georgia;margin:16px 0}.buy7{width:100%;margin:4px 0}.assata-set select{max-width:100%;padding:10px;font-size:16px}.pick7{display:flex;gap:12px;align-items:center;flex-wrap:wrap;background:#f5f2e9;padding:16px;margin:10px 0}.pick7 img{width:76px;height:84px;object-fit:contain}.pick7 span{flex:1 1 140px}.map7{width:100%;height:280px;border:0}.finder .basket7{background:#344e40;color:white;padding:10px 18px;text-decoration:none;border-radius:30px}.proof7{display:grid;grid-template-columns:1fr 1fr;gap:12px}.proof7 img{width:100%}\n</style>\n<script>\n(()=>{\nconst q=s=>document.querySelector(s),el=(tag,txt,cls)=>{const o=document.createElement(tag);o.textContent=txt||'';if(cls)o.className=cls;return o},t=(a,b)=>document.documentElement.lang.startsWith('zh')?b:a;\nfunction button(txt,fn,cls){const b=el('button',txt,cls);b.type='button';b.onclick=fn;return b}\nconst money=n=>'RM'+n.toLocaleString('en-MY',{minimumFractionDigits:2,maximumFractionDigits:2});\nconst activity=(event,i)=>{if(navigator.doNotTrack==='1'||navigator.globalPrivacyControl)return;fetch('/activity?event='+event+(i==null?'':'&item='+i),{method:'POST',credentials:'omit',referrerPolicy:'no-referrer',keepalive:true}).catch(()=>{})};\nactivity('visit');\nq('#whatsapp').addEventListener('click',()=>activity('booking'));\nconst place='LamLam Eyelash & Eyebrows, Shoplot G05 Lido Avenue, Lorong Dalapan, Kampung Seronok, 88300 Kota Kinabalu, Sabah',dest=encodeURIComponent(place),map=el('div','','wrap'),directions=el('a','','btn'),openMap=button('',()=>{const frame=el('iframe','','map7');frame.src='https://maps.google.com/maps?q='+dest+'&z=16&output=embed';frame.title='LamLam Eyelash & Eyebrows · G05';frame.referrerPolicy='no-referrer';openMap.replaceWith(frame)},'btn alt'),notice=el('p','','fine');\ndirections.href='https://www.google.com/maps/dir/?api=1&destination='+dest;directions.target='_blank';directions.rel='noopener';map.append(el('h3','LamLam Eyelash & Eyebrows'),el('p','Shoplot G05 Lido Avenue, Lorong Dalapan, Kampung Seronok, 88300 Kota Kinabalu, Sabah'),directions,openMap,notice);(q('#visit')||q('#booking')).append(map);\nconst proof=el('section','','wrap'),stories=[],reviews=[];\nfunction renderProof(){proof.replaceChildren();for(const s of stories.filter(x=>x.consent&&x.before&&x.after)){const pair=el('div','','proof7');for(const [src,label] of [[s.before,t('Before','护理前')],[s.after,t('After','护理后')]]){const fig=el('figure'),img=el('img');img.src=src;img.alt=label;img.loading='lazy';fig.append(img,el('figcaption',label));pair.append(fig)}proof.append(el('h3',s.treatment),pair)}\nfor(const r of reviews.filter(x=>x.verified&&x.consent&&x.quote)){const block=el('blockquote',r.quote);block.append(el('footer',r.credit));proof.append(block)}\nif(proof.childElementCount){proof.prepend(el('h2',t('Client stories','顾客分享')));q('#photo-gallery').after(proof)}}\nfunction translate(){const visit=q('#visit');for(const a of visit.querySelectorAll('a'))if(/maps|goo.gl/.test(a.href)){a.href=directions.href;if(a!==directions)a.textContent=t('Find Shoplot G05','导航至 G05')}for(const p of visit.querySelectorAll('p'))if(/exact unit|店铺单位|具体单位|确切单位|详细地址/.test(p.dataset.en||p.textContent))p.textContent=t('Please confirm your appointment time with Annie before visiting.','请提前与 Annie 确认预约时间。');directions.textContent=t('Directions to Shoplot G05','导航至 G05 店铺');openMap.textContent=t('Load Google Map','加载谷歌地图');notice.textContent=t('We count visits and booking link clicks.','网站统计浏览量和预约链接点击。');renderProof()}\ntranslate();new MutationObserver(translate).observe(document.documentElement,{attributes:true,attributeFilter:['lang']});\n})();\n</script>"+'</body>');
html=html.replace('"streetAddress":"Lido Avenue"','"streetAddress":"Shoplot G05 Lido Avenue, Lorong Dalapan, Kampung Seronok","postalCode":"88300"');
html=html.replace('</head>',"<style>#lamfinity{background:linear-gradient(120deg,#f6f3ec,#e5edee);padding:clamp(36px,6vw,90px) 0;scroll-margin-top:90px}.lamwrap{display:grid;grid-template-columns:0.87fr 1.4fr;align-items:center;gap:5%}.lamcopy h2{font:clamp(34px,3.8vw,64px)/1.05 Georgia,serif;color:#283e48;margin:20px 0}.lamcopy small{display:block;letter-spacing:.17em;color:#526470;margin:20px 0}.lamline{font:italic 1.25rem/1.4 Georgia,serif}.lammedia{display:grid;grid-template-columns:1fr 1fr;gap:14px;min-width:0}.lammedia figure{margin:0;min-width:0}.lammedia img,.lammedia video{display:block;width:100%;height:auto;aspect-ratio:3/4;object-fit:contain;background:#142128;border-radius:8px}.lammedia figcaption{margin-top:9px;font-size:.85rem;color:#425861}@media(max-width:900px){.lamwrap{grid-template-columns:100%;gap:28px}}@media(max-width:560px){.lammedia{grid-template-columns:100%;gap:22px}}</style>"+'</head>').replace('<section id="products"',()=>"<section id=\"lamfinity\" aria-labelledby=\"lamtitle\"><div class=\"wrap lamwrap\">\n<div class=\"lamcopy\"><div class=\"eyebrow\">LAMFINITY &nbsp; | &nbsp; DIAMOND SKINCARE COLLECTION 💎</div>\n<h2 id=\"lamtitle\" data-en=\"Diamond Skincare Collection\" data-zh=\"钻石奢护系列\">Diamond Skincare Collection</h2>\n<p data-en=\"Combining advanced biotechnology with refined skincare expertise, our collection focuses on skin barrier support, hydration, rejuvenation and radiance.\" data-zh=\"融合现代生物科技与精研护肤理念，专注肌肤屏障养护、抗初老、保湿修护及焕亮肤色。\">Combining advanced biotechnology with refined skincare expertise, our collection focuses on skin barrier support, hydration, rejuvenation and radiance.</p>\n<p data-en=\"A complete five-step skincare regimen designed to promote smoother, firmer and healthier-looking skin.\" data-zh=\"从基础清洁到进阶抗老，打造完整的五重护肤体系，让肌肤呈现细腻、紧致、水润的健康光泽。\">A complete five-step skincare regimen designed to promote smoother, firmer and healthier-looking skin.</p>\n<p class=\"lamline\" data-en=\"Powered by Science. Defined by Quality. Inspired by Beauty.\" data-zh=\"以科技赋能护肤，以品质定义美丽。\">Powered by Science. Defined by Quality. Inspired by Beauty.</p>\n<small>SCIENCE · NATURE · LUXURY</small>\n<a class=\"btn\" href=\"https://wa.me/601126701663?text=Hi%20Annie%2C%20please%20tell%20me%20about%20the%20LAMFINITY%20Diamond%20Skincare%20Collection.\" target=\"_blank\" rel=\"noopener\" data-en=\"Ask Annie about LAMFINITY\" data-zh=\"咨询 LAMFINITY 系列\">Ask Annie about LAMFINITY</a></div>\n<div class=\"lammedia\"><figure><a href=\"/lamfinity.jpg\" target=\"_blank\" rel=\"noopener\"><img loading=\"lazy\" width=\"960\" height=\"1280\" src=\"/lamfinity.jpg\" alt=\"LAMFINITY Diamond Skincare Collection · 钻石奢护系列\"></a><figcaption data-en=\"View full photo ↗\" data-zh=\"查看原图 ↗\">View full photo ↗</figcaption></figure>\n<figure><video controls playsinline preload=\"metadata\" aria-label=\"LAMFINITY Diamond Skincare Collection\" src=\"/lamfinity.mp4\"></video><figcaption data-en=\"Collection film\" data-zh=\"系列短片\">Collection film</figcaption></figure></div></div></section>"+'<section id="products"').replace('</body>',"<script>(()=>{const v=document.querySelector('#lamfinity video'),m=document.getElementById('loungeTrack');let resume=false;if(!v||!m)return;v.addEventListener('play',()=>{resume=!m.paused;m.pause()});m.addEventListener('play',()=>{if(!v.paused){resume=false;v.pause()}});v.addEventListener('pause',()=>{if(resume&&!v.seeking){resume=false;m.play().catch(()=>{})}})})();</script>"+'</body>').replace(/(<section id="(?:photo-gallery|products)"[\s\S]*?<div class="category-directory"[^>]*>)/g,'$1<a href="#lamfinity"><strong>LAMFINITY</strong><span data-en="Diamond collection" data-zh="钻石奢护系列">Diamond collection</span></a>');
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

const archivePhotos=new Map();
for(const m of html.matchAll(/<article class="assata-set pictured">[\s\S]*?<\/article>/g)){
 const src=m[0].match(/<img [^>]*\bsrc="([^"]+)"/)?.[1];
 const title=m[0].match(/<h3>(.*?)<\/h3>/)?.[1];
 if(src&&title)archivePhotos.set(title.replace(/[^a-zA-Z0-9]/g,'').toLowerCase(),src);
}
// Publish a single directory and keep the header in reading order.
html=html.replace(/<div class="wrap offer-rail">[\s\S]*?<\/p><\/div>/,"").replace(/<a [^>]*href="#assata[^"]*"[^>]*>ASSATA<\/a>/g,'')
.replace(/<div class="brand-hero-visual">[\s\S]*?<\/a><\/div><\/div>/,
'<div class="brand-hero-visual"><a class="brand-featured-photo" style="display:block" href="#about"><img src="assets/photos/cb8addc53609b44caf51abb2.webp" alt="Annie Lew" fetchpriority="high"></a></div>')
.replace(/<article class="photo-gallery-card">[\s\S]*?<\/article>/g,c=>c.includes('#assata')?'':c)
.replace(/<div class="category-directory">[\s\S]*?<\/div>/g,'')
.replace(/<div class="actions" style="justify-content:center"><a class="btn alt" href="#assata-catalogue"[\s\S]*?<div class="product-grid">/,'<div class="product-grid">')
.replace(/<article [^>]*data-brand="assata"[^>]*>[\s\S]*?<\/article>/g,'')
.replace(/<div class="assata-deals" id="assata-catalogue">[\s\S]*?<div id="curve"/,'<div id="curve"')
.replace(/function setBrandFilter\(brand\)[^\n]*?function revealBrandAnchor/,'function setBrandFilter(){}function revealBrandAnchor');
const sections=new Map();
const order=['start','services','oxy-glow','featured','waxing-guide','offers','consult','about','products','lamfinity','photo-gallery','discover','first-visit'];
html=html.replace(/<section [^>]*\bid="([^"]+)"[^>]*>[\s\S]*?<\/section>/g,(block,id)=>{
 if(id==='assata-showcase')return '';
 if(!order.includes(id))return block;
 sections.set(id,block);
 return id==='start'?'<!--journey-->':'';
});
for(const id of order)if(!sections.has(id))throw Error('Missing section '+id);
sections.set("services",sections.get("services").replaceAll("06 / ","05 / "));
const links=[['leyoung','LéYoung'],['curve','CURVE'],['lamfinity','LAMFINITY']];
const directory='<div class="category-directory">'+links.map(([id,name])=>'<a class="category-link" href="#'+id+'"><strong>'+name+'</strong><span aria-hidden="true">↘</span></a>').join('')+'</div>';
sections.set('products',sections.get('products').replace('<div class="product-grid">',directory+'<div class="product-grid">'));
html=html.replace('<!--journey-->',()=>order.filter(id=>!['products','lamfinity'].includes(id)).map(id=>sections.get(id)).join('\n'))
.replace(/<div class="links" id="navLinks">([\s\S]*?)<\/div>/,(_,items)=>{
 const anchors=items.match(/<a [^>]*>.*?<\/a>/g);
 const rank=a=>['home','services','offers','about','products','booking'].indexOf(a.match(/href="#([^"]+)"/)[1]);
 return '<div class="links" id="navLinks">'+anchors.sort((a,b)=>rank(a)-rank(b)).join('')+'</div>';
})
.replace('</head>','<style>.brand-hero-visual img{display:block;width:100%;aspect-ratio:1.35;object-fit:cover}main section[id],#products [id]{scroll-margin-top:105px}#products .category-directory{display:grid;grid-template-columns:repeat(3,1fr);gap:12px;margin:24px auto}#products .category-link{display:flex;justify-content:space-between;align-items:center;padding:16px}#products .product-grid{grid-template-columns:minmax(0,680px);justify-content:center}@media(max-width:650px){#products .category-directory{grid-template-columns:1fr;gap:6px}#products .category-link{min-height:48px;padding:12px}}</style></head>');

// Keep the public journey focused on appointments and treatments.
html=html
 .replace(/<a\b[^>]*\bhref="(?:#products|#leyoung|#curve|#lamfinity|https:\/\/wa\.me\/c\/601126701663)"[^>]*>[\s\S]*?<\/a>/g,'')
 .replace(/<article class="photo-gallery-card">[\s\S]*?<\/article>/g,a=>/leyoung|léyoung/i.test(a)?'':a)
 .replace(/<article class="media-card">[\s\S]*?<\/article>/g,a=>a.includes('product-art')?'':a)
 .replace(/(<span class="tile-index">)04</g,'$103<')
 .replaceAll('02 / TREATMENT HIGHLIGHTS','TREATMENT HIGHLIGHTS').replaceAll('02 / 护理精选','护理精选')
 .replaceAll('View treatment &amp; product photos','View treatment photos').replaceAll('浏览护理与产品图集','浏览护理图集')
 .replaceAll('Explore our treatment &amp; skincare gallery.','Treatment gallery.').replaceAll('探索护理及护肤产品图集。','美容护理图集。')
 .replaceAll('Explore our skincare brands and signature treatment imagery. Select a photo for a closer look or discover more details.','Tap a photo to explore the treatment.')
 .replaceAll('探索护肤品牌与招牌护理图片，点击放大或了解详情。','点击图片，了解护理详情。')
 .replaceAll('Tap a photo to take a closer look or explore the treatment and product details.','Tap a photo to explore the treatment.');
let priceBook="<section id=\"products\"><div class=\"wrap\"><div class=\"intro\"><div class=\"eyebrow\" data-en=\"LOWEST TO HIGHEST\" data-zh=\"价格从低到高\">LOWEST TO HIGHEST</div><h2 data-en=\"Skincare collection\" data-zh=\"护肤产品\">Skincare collection</h2><p data-en=\"ASSATA online store reference prices. Confirm salon prices and stock with Annie.\" data-zh=\"价格参考 ASSATA 网上商店。店内售价与库存请向 Annie 确认。\">ASSATA online store reference prices. Confirm salon prices and stock with Annie.</p></div>\n<div id=\"pricebook\"><nav class=\"shelf\"><a href=\"#pricebook\">ASSATA</a><a href=\"#lamfinity\">LAMFINITY</a><a href=\"#curve\">CURVE</a><a href=\"#leyoung\">LéYoung</a></nav><label><span data-en=\"Find a product\" data-zh=\"搜索产品\">Find a product</span><input type=\"search\" placeholder=\"Serum, mask…\" autocomplete=\"off\"></label><ol><li><span>Ella Bache Tomato Cleansing Cream Bar 100g</span><strong>RM169</strong></li><li><span>Ella Bache Eyelash Makeup Remover 50ml</span><strong>RM179</strong></li><li><span>Balancing Essence</span><strong>RM198</strong></li><li><span>Blemish Control Serum</span><strong>RM198</strong></li><li><span>Lemongrass Pure Essential Oil</span><strong>RM198</strong></li><li><span>Peppermint Essential Oil</span><strong>RM198</strong></li><li hidden><span>Phyto-Placenta Serum</span><strong>RM198</strong></li><li hidden><span>Pore Minimizing Serum</span><strong>RM198</strong></li><li hidden><span>South Vintage Orange Essential Oil</span><strong>RM198</strong></li><li hidden><span>Sun Protection Cream</span><strong>RM198</strong></li><li hidden><span>Anti-Oxidant Serum</span><strong>RM208</strong></li><li hidden><span>Scar Serum</span><strong>RM208</strong></li><li hidden><span>Oxidative Defense Booster</span><strong>RM218</strong></li><li hidden><span>Phyto-Collagen Serum</span><strong>RM218</strong></li><li hidden><span>Spot-On Acne Treatment (SAT) Cream</span><strong>RM218</strong></li><li hidden><span>Ella Bache Nourishing Body Milk Cream 150ml</span><strong>RM219</strong></li><li hidden><span>Ella Bache Tomato Cleansing Milk 200ml</span><strong>RM219</strong></li><li hidden><span>Ella Bache Tomato Radiance Toner 200ml</span><strong>RM219</strong></li><li hidden><span>Bio Mimic Serum</span><strong>RM228</strong></li><li hidden><span>Hydrating Mask</span><strong>RM228</strong></li><li hidden><span>Sea Mud Mask</span><strong>RM228</strong></li><li hidden><span>Ella Bache Tomato Silky Cleansing Cream 150ml</span><strong>RM239</strong></li><li hidden><span>Ella Bache Tomato Cleansing Water 200ml</span><strong>RM249</strong></li><li hidden><span>Ella Bache Deep Cleansing T-Zone Exfoliator 50ml</span><strong>RM259</strong></li><li hidden><span>Ella Bache Tomato Granule-Free Micro Exfoliant 50ml</span><strong>RM259</strong></li><li hidden><span>Lightening Concentrate</span><strong>RM268</strong></li><li hidden><span>Barrier Repair Matrix</span><strong>RM278</strong></li><li hidden><span>Ella Bache Tomato Oleo-Gel Exfoliator 50ml</span><strong>RM279</strong></li><li hidden><span>Ella Bache Tomato Cleansing OIl 200ml</span><strong>RM289</strong></li><li hidden><span>24h Perfection Moisturizing Cream</span><strong>RM298</strong></li><li hidden><span>Cell Eluminuz Eye Serum</span><strong>RM298</strong></li><li hidden><span>Hyaluronic Moisturizer</span><strong>RM298</strong></li><li hidden><span>Lavender Pure Essential Oil</span><strong>RM298</strong></li><li hidden><span>Vitamin C Serum</span><strong>RM298</strong></li><li hidden><span>Ella Bache Daily Sun Protection Fluid SPF 50+ 30ml</span><strong>RM299</strong></li><li hidden><span>Ella Bache Extra Purifying Mask 30ml</span><strong>RM299</strong></li><li hidden><span>Ella Bache Intex Ultra Rich Nourishing Cream 50ml</span><strong>RM309</strong></li><li hidden><span>Purifying Acne Mask</span><strong>RM318</strong></li><li hidden><span>Ella Bache Intex Cream No.2 for Oily Skin 50ml</span><strong>RM319</strong></li><li hidden><span>Anelia Bust Firming Cream</span><strong>RM368</strong></li><li hidden><span>Cellular Lightening Cream</span><strong>RM378</strong></li><li hidden><span>Ella Bache Lastex 150ml</span><strong>RM379</strong></li><li hidden><span>Cellular Eye Moisturizer</span><strong>RM388</strong></li><li hidden><span>Ella Bache Hydra Mattifying Detox Cream 50ml</span><strong>RM389</strong></li><li hidden><span>Ella Bache Magistral Cream D-Sensis 50ml</span><strong>RM389</strong></li><li hidden><span>Advanced Bio Restorative Cream</span><strong>RM398</strong></li><li hidden><span>Assata Time Release Moisturizer 30ml</span><strong>RM398</strong></li><li hidden><span>Bourbon Geranium Essential Oil</span><strong>RM398</strong></li><li hidden><span>Cleansing Milk</span><strong>RM398</strong></li><li hidden><span>Hyaluronic Intensive Fluid</span><strong>RM398</strong></li><li hidden><span>Luxe Mousse Cleanser</span><strong>RM398</strong></li><li hidden><span>Ella Bache Delipidex 180ml</span><strong>RM399</strong></li><li hidden><span>Ella Bache Glow Caps 28 caps</span><strong>RM399</strong></li><li hidden><span>Ella Bache Green Caps 60 caps</span><strong>RM399</strong></li><li hidden><span>Ella Bache Healthy Glow Cream - Rose Tint 30ml</span><strong>RM399</strong></li><li hidden><span>Ella Bache Hydra Soothing Cream with Probiotics 50ml</span><strong>RM399</strong></li><li hidden><span>Ella Bache Jojoba Light Nourishing Cream 50ml</span><strong>RM399</strong></li><li hidden><span>Ella Bache Micro Peeling Essence 125ml</span><strong>RM399</strong></li><li hidden><span>Ella Bache Radiance Renewal Tinted Cream 30ml</span><strong>RM399</strong></li><li hidden><span>Ella Bache Slim Drink 500ml</span><strong>RM399</strong></li><li hidden><span>Ella Bache Spirulina Light Cream 50ml</span><strong>RM399</strong></li><li hidden><span>Ella Bache 7 Day Skincare Treatment 7 x 1/2 ml</span><strong>RM419</strong></li><li hidden><span>Ella Bache Magistral Serum Red Focus 30ml</span><strong>RM429</strong></li><li hidden><span>Aminolite Gel Cleanser</span><strong>RM438</strong></li><li hidden><span>Ella Bache Hydra Plumping Eye Cream 15ml</span><strong>RM439</strong></li><li hidden><span>Ella Bache Magistral Serum Sebatics 30ml</span><strong>RM439</strong></li><li hidden><span>Ella Bache Royale Rich Nourishing Cream 50ml</span><strong>RM439</strong></li><li hidden><span>Aqua Boosting Essence</span><strong>RM498</strong></li><li hidden><span>Bright Light Stem Cell Lipomask</span><strong>RM498</strong></li><li hidden><span>Cellular Renewal Mask</span><strong>RM498</strong></li><li hidden><span>Hydro Cellular Cream Mask</span><strong>RM498</strong></li><li hidden><span>Luxe Soothing Stem Cell Lipomask</span><strong>RM498</strong></li><li hidden><span>Sun Screen Ultimate Youth Rose SPF50</span><strong>RM498</strong></li><li hidden><span>Ella Bache Antioxidant Radiance Tomato Cream 50ml</span><strong>RM499</strong></li><li hidden><span>Ella Bache Hydra Plumping Infusion Mask 5 x 16ml</span><strong>RM499</strong></li><li hidden><span>Ella Bache Micro Filler Eye Care 15ml</span><strong>RM499</strong></li><li hidden><span>Ella Bache Satin Dry Oil - Monoi 100ml</span><strong>RM499</strong></li><li hidden><span>Ella Bache Satin Dry Oil - Rose 100ml</span><strong>RM499</strong></li><li hidden><span>Ella Bache Total Beautifying Eye Cream 15ml</span><strong>RM499</strong></li><li hidden><span>Cellular Blemish Cleanser</span><strong>RM538</strong></li><li hidden><span>Ella Bache Hydra Plumping Cream 50ml</span><strong>RM539</strong></li><li hidden><span>Ella Bache Hydra Plumping Cream Gel 50ml</span><strong>RM539</strong></li><li hidden><span>Ella Bache Hydra Plumping Night Cream 50ml</span><strong>RM539</strong></li><li hidden><span>Ella Bache Hydra Plumping Super Serum 30ml</span><strong>RM539</strong></li><li hidden><span>Cell Equilibrium Elixir</span><strong>RM588</strong></li><li hidden><span>Crystal Cell Hydra Plumping Ampoule</span><strong>RM598</strong></li><li hidden><span>Soothing Mineral Ampoule</span><strong>RM598</strong></li><li hidden><span>Zinc Gluconate Ampoule</span><strong>RM598</strong></li><li hidden><span>Ella Bache Radiance Renewal Light Cream 50ml</span><strong>RM629</strong></li><li hidden><span>Ella Bache The Original Tomato Cream 50ml</span><strong>RM629</strong></li><li hidden><span>Blue Lotus Stem Cell Ampoule</span><strong>RM698</strong></li><li hidden><span>Hydro 5HA Quartz Ampoule</span><strong>RM698</strong></li><li hidden><span>Multifocal Cellular Barrier</span><strong>RM698</strong></li><li hidden><span>Ella Bache Beautifying Replenishing Cream 50ml</span><strong>RM699</strong></li><li hidden><span>Ella Bache Micro Filler Cream 50ml</span><strong>RM699</strong></li><li hidden><span>Ella Bache Micro Filler Light Cream 50ml</span><strong>RM699</strong></li><li hidden><span>Ella Bache Micro Filler Rich Cream 50ml</span><strong>RM699</strong></li><li hidden><span>Ella Bache Micro Filler Super Serum 30ml</span><strong>RM699</strong></li><li hidden><span>Ella Bache Micro Peeling Night Cream 50ml</span><strong>RM699</strong></li><li hidden><span>Ella Bache Micro Peeling Super Serum 30ml</span><strong>RM699</strong></li><li hidden><span>Ella Bache Total Lift Regenerating Night Cream 50ml</span><strong>RM699</strong></li><li hidden><span>Skin Comforting Cleanser</span><strong>RM708</strong></li><li hidden><span>Icelandic Mineral Soothing Essence</span><strong>RM750</strong></li><li hidden><span>Ella Bache Pro Lifting Cream 50ml</span><strong>RM769</strong></li><li hidden><span>Ella Bache Pro Lifting Rich Cream 50ml</span><strong>RM769</strong></li><li hidden><span>Lily Stem Cell Ampoule</span><strong>RM798</strong></li><li hidden><span>Luxe Multi Stem Cell Lifting Night Cream</span><strong>RM798</strong></li><li hidden><span>Rose Stem Cell Ampoule</span><strong>RM798</strong></li><li hidden><span>Sigma Triple C+ Complex Ampoule</span><strong>RM798</strong></li><li hidden><span>Ella Bache Pro Lifting Super Serum 30ml</span><strong>RM799</strong></li><li hidden><span>Ella Bache Tissulex Super Serum 50ml</span><strong>RM889</strong></li><li hidden><span>Radiance Absolute Filler Ampoule</span><strong>RM998</strong></li><li hidden><span>Skin Caviar Luxe Firming Ampoule</span><strong>RM998</strong></li><li hidden><span>Barrier Repair Matrix · Cabin size</span><strong>RM1,800</strong></li></ol><div class=\"turns\"><button type=\"button\" disabled data-en=\"← Previous\" data-zh=\"← 上一页\">← Previous</button><output aria-live=\"polite\">1 / 19</output><button type=\"button\" data-en=\"Next →\" data-zh=\"下一页 →\">Next →</button></div><p hidden data-en=\"No matches. Try a shorter name.\" data-zh=\"没有找到产品，请尝试较短的名称。\">No matches. Try a shorter name.</p><a class=\"btn alt\" href=\"https://wa.me/601126701663?text=Hi%20Annie%2C%20could%20you%20confirm%20skincare%20prices%20and%20availability%3F\" data-en=\"Ask Annie about skincare\" data-zh=\"向 Annie 咨询产品\">Ask Annie about skincare</a></div></div></section>\n<style>#pricebook{max-width:720px;margin:auto}#pricebook input{display:block;width:100%;background:#fffaf5;color:#382e27;border:1px solid #cbbdaa;border-radius:8px;font:inherit;padding:12px;margin:6px 0 12px}#pricebook ol{margin:0;padding:0}#pricebook li:not([hidden]),#pricebook .turns{display:flex;justify-content:space-between;align-items:center;gap:14px;padding:16px 0;border-bottom:1px solid #dacebe}#pricebook [hidden]{display:none!important}#pricebook strong{white-space:nowrap;color:#684527}#pricebook .turns{margin-bottom:20px;border:0;gap:4px}#pricebook button{background:transparent;color:#654429;border:1px solid #bda990;border-radius:24px;padding:10px 13px;min-height:44px;cursor:pointer}#pricebook button:disabled{opacity:.42;cursor:default}#pricebook{max-width:1000px;scroll-margin-top:110px}.shelf{display:flex;flex-wrap:wrap;gap:8px 22px;justify-content:center;margin:0 0 24px;font-size:13px;letter-spacing:.06em}#pricebook ol{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:22px}#pricebook li:not([hidden]){flex-direction:column;align-items:stretch;text-align:center;gap:9px;justify-content:flex-start;font-size:15px;line-height:1.4}#pricebook li img{display:block;width:100%;aspect-ratio:1;object-fit:contain;background:white;border-radius:12px}#pricebook li strong{margin-top:auto}#pricebook li a{font-size:13px;text-decoration:underline;text-underline-offset:3px}#pricebook li .ask-item{color:white;background:#624630;border-radius:24px;text-decoration:none;padding:12px 4px}#pricebook li a:first-child{display:block}#pricebook li span{overflow-wrap:anywhere}#pricebook .turns{padding:18px 0}@media(max-width:700px){#pricebook ol{grid-template-columns:repeat(2,minmax(0,1fr));gap:12px}#pricebook li:not([hidden]){font-size:14px}}#other-brands .product-grid{display:grid;grid-template-columns:minmax(0,660px);justify-content:center}#other-brands [id]{scroll-margin-top:100px}</style>\n<script>(()=>{const box=document.getElementById('pricebook'),rows=[...box.querySelectorAll('li')],input=box.querySelector('input'),[back,next]=box.querySelectorAll('.turns button');let page=0;\nfunction draw(){const term=input.value.trim().toLowerCase().replaceAll('é','e');let count=0;for(const row of rows){row.hidden=!row.dataset.name.toLowerCase().includes(term)||Math.floor(count++/6)!==page}\nconst total=Math.ceil(count/6);back.disabled=page===0;next.disabled=page+1>=total;box.querySelector('output').textContent=(total?page+1:0)+' / '+total;box.querySelector(':scope > p').hidden=!!count}\ninput.oninput=()=>{page=0;draw()};back.onclick=()=>{page--;draw()};next.onclick=()=>{page++;draw()};draw()})();</script>";

const key=s=>s.normalize('NFD').replace(/[^a-zA-Z0-9]/g,'').toLowerCase();
const shop='https://shop.assataskincare.com.my';
const records=new Map();
const attr=s=>s.replaceAll('&','&amp;').replaceAll('"','&quot;').replaceAll('<','&lt;');
const fetchStore=async path=>{
 const r=await fetch(shop+path,{signal:AbortSignal.timeout(11000)});
 if(!r.ok)throw Error('Store HTTP '+r.status);
 return r;
};
for(const path of ['/collections/all-products/products.json?limit=250','/products.json?limit=250']){
 try{
 const {products}=await (await fetchStore(path)).json();
 for(const p of products){
 if(!/^[a-z0-9-]+$/i.test(p.handle))continue;
 const img=p.images?.[0]?.src;
 if(!img||!/^https:\/\/(cdn\.shopify\.com|shop\.assataskincare\.com\.my)\//.test(img))continue;
 const u=new URL(img);u.searchParams.set('width','540');
 for(const v of p.variants)records.set(key(p.title)+':'+Number(v.price),{image:u.href,body:p.body_html,variants:p.variants.filter(z=>Number(z.price)===Number(v.price)).map(z=>z.title)});
 }
 if(records.size>=114)break;
 }catch(e){console.log('Store lookup:',e.message)}
}

function storeLines(raw){
 return String(raw||'').replace(/<(script|style)\b[^>]*>[\s\S]*?<\/\1>/gi,'')
 .replace(/<\/?(?:br|p|li|div|h[1-6]|tr|ul|ol)\b[^>]*>/gi,'\n').replace(/<[^>]*>/g,' ')
 .replace(/&#(x[\da-f]+|\d+);/gi,(_,n)=>String.fromCodePoint(Math.min(1114111,n[0]==='x'?parseInt(n.slice(1),16):Number(n)||32)))
 .replace(/&(\w+);/g,(s,k)=>({nbsp:' ',amp:'&',quot:'"',apos:"'",rsquo:'’',ndash:'–',lt:'<',gt:'>',bull:'•',reg:'®',trade:'™'})[k]||s)
 .split('\n').map(s=>s.replace(/\s+/g,' ').replace(/ski n\b/gi,'skin').replace(/\s+([.,])/g,'$1').trim()).filter(s=>s.length>1&&!/https?:\/\/|www\.|add to cart|shop now/i.test(s));
}
let descriptions=0;
function productFacts(item,title){
 const lines=storeLines(item?.body);
 if(lines.length)descriptions++;
 const bi=(en,zh)=>'<b data-en="'+attr(en)+'" data-zh="'+attr(zh)+'">'+attr(en)+'</b>';
 const part=(en,zh,value)=>value?'<div>'+bi(en,zh)+'<p>'+attr(value)+'</p></div>':'';
 const suitability=/^(?:\*?\s*(?:not )?suitable|skin type|ideal for|recommended for|caution|warning|avoid |do not |not recommended|for external|contraindication|precaution|only for|\*?cabin size)/i;
 const notes=lines.filter(l=>suitability.test(l));
 const ing=/^(?:(?:main|active|key|star|principal|essential|hero)\s+)?ingredients?\b\s*[:：-]?\s*/i;
 const ix=lines.findIndex(l=>ing.test(l));
 const ingredients=[];
 if(ix>=0){
  const first=lines[ix].replace(ing,'').trim();if(first)ingredients.push(first);
  for(const l of lines.slice(ix+1)){
   if(suitability.test(l)||/^(?:usage|directions|how to|benefits|application|use |size|volume|texture|results|\*)/i.test(l))break;
   if(l.length>160||/^composition\b/i.test(l))break;
   if(/heart of the formula|actions?\s*$|^benefit/i.test(l))continue;
   ingredients.push(l);if(ingredients.length>=10)break;
  }
 }
 const variants=[...new Set((item?.variants||[]).filter(v=>v&&v!=='Default Title'))].join(' / ');
 if(!lines.length){
  const size=variants||title.match(/\d+\s*(?:ml|g)\b/i)?.[0]||'';
  return part('Size','规格',size)+'<div><p data-en="The store lists no further description. Ask Annie for ingredients and product information." data-zh="官网暂无详细说明。请向 Annie 咨询成分和产品资料。">The store lists no further description. Ask Annie for ingredients and product information.</p></div>';
 }
 const intro=lines.find(l=>l.length>24&&!suitability.test(l)&&!ing.test(l)&&!ingredients.includes(l)&&!/^(\*|how to|directions|usage|application)/i.test(l));
 const sentence=intro?.match(/^.{12,}?[.!?](?=\s|$)/)?.[0]||intro||'';
 const summary=sentence.length<=185&&sentence.split(/\s+/).length<=23?sentence:'';
 const themes=[[/cleans|makeup remov/i,'Cleansing'],[/hydrat|moisturi/i,'Hydration'],[/sooth|comfort/i,'Comfort'],[/exfolia/i,'Exfoliation'],[/radiance|brighten|glow/i,'Radiance'],[/balanc.*oil|sebum/i,'Oil control'],[/firming|elasticity/i,'Firmness'],[/sun protection|SPF/i,'Sun protection'],[/barrier/i,'Barrier care'],[/eye contour/i,'Eye care']].filter(([pattern])=>pattern.test(title+' '+(intro||''))).map(x=>x[1]).slice(0,3).join(' · ');
 const facts=part('Store description','品牌介绍（英文）',summary)||part('Care focus','护理重点（英文）',themes);
 return facts+part('Listed options','官网规格',variants)+part('Featured ingredients','主要成分',ingredients.join(' · '))+part('Suitability & notes','适用情况与注意事项（英文）',notes.join(' ')) || part('Product','产品',title);
}

const missing=[];
let matches=0;
priceBook=priceBook.replace(/<li( hidden)?><span>(.*?)<\/span><strong>(RM[\d,]+)<\/strong><\/li>/g,(_,hide,title,price)=>{
 const name=title.split(' · Cabin')[0],num=Number(price.replace(/[^\d]/g,''));
 const item=records.get(key(name)+':'+num);
 const image=item?.image||archivePhotos.get(key(name));
 if(item)matches++;
 if(!image)missing.push(name);
 const message=encodeURIComponent('Hi Annie! I am interested in '+title+' ('+price+' online reference price). Could you confirm the size, price, availability and suitability?');
 return '<li data-name="'+attr(title)+'"'+(hide||'')+'>'+(image?'<button class="item-photo" type="button" aria-haspopup="dialog"><img loading="lazy" width="540" height="540" style="height:auto" src="'+attr(image)+'" alt="'+attr(title)+'"></button>':'')+'<span>'+title+'</span><strong>'+price+'</strong><button type="button" class="item-open" aria-haspopup="dialog" data-en="Product details" data-zh="产品详情">Product details</button><div class="item-source" hidden>'+productFacts(item,title)+'</div><a class="ask-item" data-wa-en="'+attr(decodeURIComponent(message))+'" data-wa-zh="Annie 您好！我想了解 '+attr(title)+'（官网参考价 '+price+'），请问规格、售价、库存和适用肤质是什么？" href="https://wa.me/601126701663?text='+message+'" target="_blank" rel="noopener" data-en="Ask Annie" data-zh="咨询 Annie">Ask Annie</a></li>';
});
console.log('Matched store details',matches,'Missing photos',missing.length,missing.join(', '));
const extras=sections.get('products').replace('id="products"','id="other-brands"').replace(/<div class="intro">[\s\S]*?<\/p>\s*<\/div>/,'').replace(directory,'').replace(/<a [^>]*href="https:\/\/wa.me\/c\/[^"]+"[^>]*>.*?<\/a>/g,'');
console.log('Store descriptions',descriptions);
if(matches<114||descriptions<105)throw Error('No store descriptions retrieved');
priceBook+="<dialog id=\"item-info\" aria-labelledby=\"item-title\"><div class=\"item-body\"><button type=\"button\" class=\"item-close\" aria-label=\"Close / 关闭\">×</button><div class=\"item-head\"><img alt=\"\"><div><h3 id=\"item-title\"></h3><strong></strong></div></div><div class=\"item-facts\"></div><small data-en=\"Source · ASSATA online store. Confirm the current price, ingredients and suitability with Annie.\" data-zh=\"资料来自 ASSATA 网上商店。请向 Annie 确认最新价格、成分和适用情况。\">Source · ASSATA online store. Confirm the current price, ingredients and suitability with Annie.</small><a class=\"btn item-contact\" target=\"_blank\" rel=\"noopener\" data-en=\"Ask Annie on WhatsApp\" data-zh=\"WhatsApp 咨询 Annie\">Ask Annie on WhatsApp</a></div></dialog>\n<style>#pricebook .item-open{border:none;border-radius:0;text-decoration:underline;text-underline-offset:4px;padding:8px;font-size:14px}#pricebook .item-photo{padding:0;border:0;border-radius:12px;width:100%}#item-info{padding:0;margin:auto;width:min(92vw,570px);max-height:86dvh;overflow:auto;border:0;border-radius:18px;background:#fffaf4;color:#422e24;box-shadow:0 20px 80px #271d1736}#item-info:not([open]){display:none}#item-info::backdrop{background:#24191099}.item-body{padding:22px;line-height:1.55}.item-close{display:block;margin-left:auto;background:none;border:0;font-size:26px;width:42px;height:42px;color:inherit;cursor:pointer}.item-head{display:flex;gap:18px;align-items:center}.item-head img{width:34%;aspect-ratio:1;object-fit:contain;border-radius:12px;background:white}#item-title{font:normal clamp(20px,4vw,29px)/1.16 Georgia,serif;margin:0 0 10px;overflow-wrap:anywhere}.item-facts>div>div{padding-top:13px;border-top:1px solid #dfd3bf;margin-top:16px}.item-facts p{margin:5px 0;font-size:15px;overflow-wrap:anywhere}.item-body small{display:block;margin:20px 0;font-size:12px}.item-contact{width:100%}body:has(#item-info[open]){overflow:hidden}</style>\n<script>(()=>{const modal=document.getElementById('item-info'),box=document.getElementById('pricebook');box.addEventListener('click',e=>{const btn=e.target.closest('.item-open,.item-photo');if(!btn)return;const row=btn.closest('li');modal.querySelector('img').src=row.querySelector('img')?.src||'';modal.querySelector('h3').textContent=row.dataset.name;modal.querySelector('strong').textContent=row.querySelector('strong').textContent;modal.querySelector('.item-facts').replaceChildren(row.querySelector('.item-source').cloneNode(true));const facts=modal.querySelector('.item-source');facts.hidden=false;facts.className='';facts.querySelectorAll('[data-en]').forEach(el=>el.textContent=el.getAttribute(document.documentElement.lang.startsWith('zh')?'data-zh':'data-en'));modal.querySelector('.item-contact').href=row.querySelector('.ask-item').href;modal.showModal();modal.scrollTop=0});modal.querySelector('button').onclick=()=>modal.close();modal.addEventListener('click',e=>{if(e.target===modal)modal.close()})})();</script>";
priceBook+=sections.get('lamfinity').replace('data-en="Ask Annie about LAMFINITY"', 'data-wa-en="Hi Annie, could you share the prices and availability of the LAMFINITY Diamond Skincare Collection?" data-wa-zh="Annie 您好！请问 LAMFINITY 钻石奢护系列的价格和库存如何？" data-en="Ask Annie about LAMFINITY"')+extras;

html=html.replace(/<section [^>]*\bid="photo-gallery"[^>]*>/,tag=>priceBook+tag)
.replace(/<a [^>]*href="#booking"[^>]*>/,tag=>'<a href="#products" data-en="Skincare" data-zh="护肤产品">Skincare</a>'+tag);
if(!html.includes('id="pricebook"'))throw Error('Missing price list');
let pageNumber=0;
html=html.replace(/<(?:main|section)\b[^>]*>(?:(?!<\/?(?:main|section)\b)[\s\S])*?<h[12]\b/g,part=>
 part.replace(/<h[12]\b$/,tag=>'<span class="visit-number">'+String(++pageNumber).padStart(2,'0')+'</span>'+tag));
html=html.replace('</head>','<style>.visit-number{display:block;width:fit-content;margin:0 0 10px;font:500 13px/1.6 Georgia,serif;letter-spacing:.16em;color:#805e3d;border-bottom:1px solid #bc9766;padding:0 6px 4px}.intro .visit-number{margin-inline:auto}.brand-hero-visual img{object-position:50% 28%}#photo-gallery .photo-gallery-grid,#discover .media-grid{grid-template-columns:minmax(0,580px);justify-content:center}@media(min-width:800px){#start .journey-grid{grid-template-columns:repeat(3,1fr)}}</style></head>');

html=html.replaceAll('assets/photos/cb8addc53609b44caf51abb2.webp','annie-lew-portrait.jpeg')
 .replace('</head>','<style>.brand-hero-visual img[src*="annie-lew-portrait"],#about img[src*="annie-lew-portrait"]{object-fit:cover;object-position:50% 34%!important}</style></head>');

const heroProducts=[['LAMFINITY · Diamond Collection','/lamfinity.jpg','lamfinity'],['Hyaluronic Moisturizer',records.get(key('Hyaluronic Moisturizer')+':298')?.image,'products'],['CURVE · Body Balancing Formula',null,'curve'],['Blemish Control Serum',records.get(key('Blemish Control Serum')+':198')?.image,'products'],['LéYoung Skincare',null,'leyoung']];
const slides=heroProducts.map(([name,src,id],i)=>{
 if(id==='products')src=priceBook.split('data-name="'+name+'"')[1]?.match(/<img [^>]*src="([^"]+)"/)?.[1];
 if(!src)src=extras.split('id="'+id+'"')[1]?.match(/<img [^>]*src="([^"]+)"/)?.[1];
 if(!src)throw Error('Missing slide '+name);
 return '<a draggable="false" class="ex-slide" aria-hidden="'+!!i+'" href="#'+id+'" '+(id==='products'?'data-item="'+name+'"':'')+'><img draggable="false" class="ex-blur" alt="" src="'+src+'"><img draggable="false" alt="'+name+'" fetchpriority="'+(i?'low':'high')+'" src="'+src+'"><span class="ex-name">'+name+'</span></a>';
}).join('');
html=html.replace(/<div class="brand-hero-visual"><a [^>]*><img [^>]*><\/a><\/div>/,()=>"<div class=\"brand-hero-visual\" id=\"showcase\" role=\"region\" aria-label=\"Featured products\" aria-roledescription=\"carousel\">\n<div class=\"ex-frame\">SLIDES</div>\n<div class=\"ex-bar\"><button type=\"button\" aria-label=\"Previous product\">‹</button><span class=\"ex-count\">01 / 05</span><button type=\"button\" aria-label=\"Next product\">›</button><button type=\"button\" aria-label=\"Pause slideshow\" class=\"ex-auto\">Ⅱ</button></div></div>\n<style>\n#showcase{position:relative;display:block;min-width:0;width:100%;height:auto;max-width:100%;align-self:center;overflow:hidden;border:1px solid #b29a6940;border-radius:18px;background:#f6f2ea;box-shadow:0 18px 45px #44341e13;isolation:isolate}\n#showcase:before,#showcase:after{display:none}\n#showcase .ex-frame{position:relative;aspect-ratio:1.12;overflow:hidden;touch-action:pan-y pinch-zoom}\n#showcase .ex-slide{position:absolute;inset:0;display:block;transition:transform .7s cubic-bezier(.22,.68,.2,1),opacity .5s;overflow:hidden;text-decoration:none;background:#fff}\n#showcase .ex-slide[aria-hidden=true]{opacity:0;pointer-events:none}\n#showcase .ex-slide img{position:absolute;inset:0;display:block;width:100%;height:100%;object-fit:contain;object-position:center;max-height:none;transform:none;z-index:1}\n#showcase img.ex-blur{object-fit:cover;filter:blur(18px);transform:scale(1.2);opacity:.65;z-index:0}\n#showcase .ex-bar{display:flex;background:#213b30;color:#fff9e8;align-items:center;padding:5px 8px;gap:2px}\n#showcase .ex-bar button{border:0;background:none;color:inherit;font:28px Georgia;min-width:44px;height:44px;padding:0;cursor:pointer}\n#showcase .ex-bar .ex-auto{font:15px system-ui;margin-left:auto;border-left:1px solid #ffffff3a;border-radius:0}\n#showcase .ex-count{font:12px system-ui;letter-spacing:2px}\n#showcase .ex-name{position:absolute;z-index:2;bottom:10px;left:12px;right:12px;display:flex;align-items:center;justify-content:space-between;background:#fffdf6f5;color:#213b30;font:clamp(16px,1.6vw,21px)/1.2 Georgia;padding:12px 16px;border-radius:9px;box-shadow:0 3px 16px #392a161a}\n#showcase .ex-name:after{content:'↗';color:#825c2b;margin-left:8px}\n#showcase .ex-slide img:not(.ex-blur){height:calc(100% - 62px)}\n@media(max-width:650px){#showcase .ex-frame{aspect-ratio:.96}}\n@media(prefers-reduced-motion:reduce){#showcase .ex-slide{transition:none}}\n</style>\n<script>(()=>{const box=document.getElementById('showcase'),frame=box.querySelector('.ex-frame'),slides=[...frame.children],[prev,next,auto]=box.querySelectorAll('button'),count=box.querySelector('.ex-count');let i=0,timer,start,skip=false,running=!matchMedia('(prefers-reduced-motion: reduce)').matches,visible=false,hover=false;\nfunction schedule(){clearTimeout(timer);auto.textContent=running?'Ⅱ':'▶';auto.setAttribute('aria-label',running?'Pause slideshow':'Play slideshow');if(running&&visible&&!hover&&!document.hidden)timer=setTimeout(()=>show(i+1),5500)}\nfunction show(n){i=(n+slides.length)%slides.length;slides.forEach((s,j)=>{let d=(j-i+slides.length)%slides.length;if(d>slides.length/2)d-=slides.length;s.style.transform='translateX('+d*100+'%)';s.setAttribute('aria-hidden',String(j!==i));s.tabIndex=j===i?0:-1});count.textContent=String(i+1).padStart(2,'0')+' / '+String(slides.length).padStart(2,'0');schedule()}\nfunction move(step){running=false;show(i+step)}\nprev.onclick=()=>move(-1);next.onclick=()=>move(1);auto.onclick=()=>{running=!running;schedule()};\nbox.addEventListener('keydown',e=>{if(['ArrowRight','ArrowLeft'].includes(e.key)){e.preventDefault();move(e.key==='ArrowRight'?1:-1);if(frame.contains(e.target))slides[i].focus()}});\nframe.addEventListener('pointerdown',e=>{start=e.clientX;skip=false});frame.addEventListener('pointercancel',()=>start=null);frame.addEventListener('pointerup',e=>{if(start!=null&&Math.abs(e.clientX-start)>36){skip=true;move(e.clientX<start?1:-1)}start=null});\nframe.onclick=e=>{if(skip&&e.detail){e.preventDefault();skip=false;return}const a=e.target.closest('a');if(!a)return;running=false;schedule();if(a.dataset.item){const row=[...document.querySelectorAll('#pricebook li')].find(r=>r.dataset.name===a.dataset.item);if(row){e.preventDefault();row.querySelector('.item-open').click()}}};\nframe.onmouseenter=()=>{hover=true;schedule()};frame.onmouseleave=()=>{hover=false;schedule()};frame.onfocusin=()=>{running=false;schedule()};document.addEventListener('visibilitychange',schedule);new IntersectionObserver(([e])=>{visible=e.isIntersecting;schedule()}).observe(box);show(0)})();</script>".replace('SLIDES',slides));
if(!html.includes('id="showcase"'))throw Error('Hero gallery missing');

html=html.replaceAll('annies-de-beaute.kimchiangstud.workers.dev','anniesdebeaute.pages.dev');
fs.writeFileSync(file,html);
})().catch(e=>{console.error(e);process.exitCode=1});
ANNIE_SITE

