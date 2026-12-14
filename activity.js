// Count only predefined events. Never log contact details, quiz answers or request metadata.
const products = ["Cleansing Milk","Icelandic Mineral Soothing Essence","24h Perfection Moisturizing Cream","Sun Protection Cream","Aminolite Gel Cleanser","Hydrating Mask","Phyto-Placenta Serum","Aqua Boosting Essence","Bourbon Geranium Essential Oil","Bright Light Stem Cell Lipomask","Cellular Renewal Mask","Crystal Cell Hydra Plumping Ampoule","Hydro 5HA Quartz Ampoule","Hydro Cellular Cream Mask","Lavender Pure Essential Oil","Lemongrass Pure Essential Oil","Lily Stem Cell Ampoule","Luxe Mousse Cleanser","Luxe Soothing Stem Cell Lipomask","Multifocal Cellular Barrier","Peppermint Essential Oil","Radiance Absolute Filler Ampoule","Sigma Triple C+ Complex Ampoule","Skin Caviar Luxe Firming Ampoule","South Vintage Orange Essential Oil","Sun Screen Ultimate Youth Rose SPF50","Zinc Gluconate Ampoule","Hyaluronic Intensive Fluid","Barrier Repair Matrix","Balancing Essence","Phyto-Collagen Serum","Anti-Oxidant Serum","Cellular Blemish Cleanser","Purifying Acne Mask","Blemish Control Serum","Vitamin C Serum","Sea Mud Mask","Scar Serum","Hyaluronic Moisturizer","Rose Stem Cell Ampoule","Lightening Concentrate","Cell Eluminuz Eye Serum","Bio Mimic Serum","Spot-On Acne Treatment (SAT) Cream","Soothing Mineral Ampoule","Pore Minimizing Serum","Cellular Lightening Cream","Skin Comforting Cleanser","Oxidative Defense Booster","Cell Equilibrium Elixir","Assata Time Release Moisturizer 30ml","Luxe Multi Stem Cell Lifting Night Cream","Cellular Eye Moisturizer","Blue Lotus Stem Cell Ampoule","Anelia Bust Firming Cream","Advanced Bio Restorative Cream"];
export default {
 async fetch(request) {
  const url = new URL(request.url);
  if (url.pathname !== "/activity" || request.method !== "POST" || request.headers.get("Origin") !== url.origin) return new Response(null,{status:404});
  const event=url.searchParams.get("event"), id=url.searchParams.get("item");
  if(!["visit","details","bag","order","booking"].includes(event))return new Response(null,{status:400});
  const product = id && /^\d{1,2}$/.test(id) ? products[Number(id)] : null;
  if (["details","bag"].includes(event) && !product) return new Response(null,{status:400});
  console.log({event,product:product||null});
  return new Response(null,{status:204});
 }
};