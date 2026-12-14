// Cache catalogue images in this deployment. Retain the original image URL if the CDN is unavailable.
import {readFile,writeFile} from 'node:fs/promises';
import {createHash} from 'node:crypto';
let html=await readFile('dist/index.html','utf8');
const queue=[...new Set(html.match(/https:\/\/cdn\.shopify\.com\/s\/files\/1\/0398\/8357\/1367\/[^"]+\.jpg\?v=\d+&width=800/g)||[])];
async function worker(){
  while(queue.length){
    const url=queue.pop();
    try{
      const response=await fetch(url,{signal:AbortSignal.timeout(12000),headers:{Accept:'image/jpeg'}});
      if(!response.ok || !response.headers.get('content-type')?.startsWith('image/jpeg'))throw Error('Invalid image response');
      const bytes=Buffer.from(await response.arrayBuffer());
      if(bytes.length<1000||bytes.readUInt16BE()!==0xffd8)throw Error('Invalid JPEG');
      const file='assets/assata/'+createHash('sha256').update(bytes).digest('hex').slice(0,20)+'.jpg';
      await writeFile('dist/'+file,bytes);
      html=html.replaceAll(url,file);
    }catch(error){console.warn(url,error.message)}
  }
}
await Promise.all(Array.from({length:6},worker));
await writeFile('dist/index.html',html);
