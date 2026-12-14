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
fs.writeFileSync(file,html);
ANNIE_SITE
