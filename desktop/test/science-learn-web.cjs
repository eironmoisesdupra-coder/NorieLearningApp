const {chromium}=require('playwright');
const assert=require('node:assert/strict');
const fs=require('node:fs/promises');
const path=require('node:path');
const http=require('node:http');
let site=process.env.NORIE_TEST_SITE, server;
async function serve(){
 if(site)return;
 const root=path.resolve(__dirname,'../../build/web');
 const mime={'.js':'text/javascript','.mjs':'text/javascript','.json':'application/json','.wasm':'application/wasm','.html':'text/html','.css':'text/css','.svg':'image/svg+xml','.ttf':'font/ttf','.woff2':'font/woff2'};
 server=http.createServer(async(req,res)=>{
  try{
   let name=decodeURIComponent(new URL(req.url,'http://localhost').pathname).replace(/^\/NorieLearningApp/, '');
   if(name.endsWith('/'))name+='index.html';
   const target=path.resolve(root,'.'+name);
   if(!target.startsWith(root+path.sep)){res.writeHead(403);res.end();return;}
   res.setHeader('Content-Type',mime[path.extname(target)]||'application/octet-stream');
   res.end(await fs.readFile(target));
  }catch{res.writeHead(404);res.end();}
 });
 await new Promise(resolve=>server.listen(0,'127.0.0.1',resolve));
 site=`http://127.0.0.1:${server.address().port}/NorieLearningApp/`;
}
(async()=>{
 await serve();
 const browser=await chromium.launch({channel:'msedge',headless:true});
 const errors=[];
 try{
  const context=await browser.newContext({viewport:{width:390,height:844}});
  await context.route('**/*',r=>new URL(r.request().url()).origin===new URL(site).origin?r.continue():r.abort());
  await context.addInitScript(()=>{for(const id of ['complete.v2','home.v1','learn.v1','profile.v3','progress.v1'])localStorage.setItem('flutter.norie.tutorial.'+id+'.complete','true');});
  const page=await context.newPage();page.setDefaultTimeout(20000);page.setDefaultNavigationTimeout(90000);
  page.on('pageerror',e=>errors.push(e.message));
  await page.goto(site,{waitUntil:'domcontentloaded'});
  await page.waitForSelector('flt-semantics-placeholder',{state:'attached',timeout:90000});
  await page.evaluate(()=>document.querySelector('flt-semantics-placeholder').click());
  await page.getByRole('button',{name:'Home Home',exact:true}).waitFor({timeout:90000});
  const close=page.getByRole('button',{name:'Close',exact:true});if(await close.isVisible())await close.click();
  // Learn opens straight into the four Science fields, each marked ready or soon.
  await page.getByRole('button',{name:'Learn Learn',exact:true}).click();
  for(const field of ['Physics, coming soon','Chemistry, lessons ready','Biology, coming soon','Earth & Space, coming soon'])
   await page.getByRole('button',{name:field,exact:true}).waitFor();
  // Retired features stay gone.
  for(const gone of ['Classroom','Seasonal Learning','Activities'])
   assert.equal(await page.getByRole('checkbox',{name:gone,exact:true}).count(),0,gone);
  await page.getByRole('button',{name:'Chemistry, lessons ready',exact:true}).click();
  // The Chemistry field screen replaces Learn and lists its lessons.
  await page.getByText(/^Pick a field/).first().waitFor({state:'hidden'});
  await page.getByText(/Mass, Volume & Density/).first().waitFor();
  await page.screenshot({path:'build/windows-science-learn-web.png'});
  assert.deepEqual(errors,[]);
  console.log('PASS Learn shows four Science fields (Chemistry ready), Chemistry opens its lessons, retired Classroom and Seasonal entries stay absent.');
 }finally{await browser.close();if(server)server.close();}
})().catch(e=>{console.error(e);process.exit(1);});
