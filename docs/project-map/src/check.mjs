// check.mjs — drives headless Google Chrome over the DevTools protocol (Node's built-in
// WebSocket, nothing installed) to screenshot project-map.html and click every link.
// Usage: node src/check.mjs            (from docs/project-map). Output: raw/shots/*.png, raw/check.json
import { spawn } from 'node:child_process';
import fs from 'node:fs'; import path from 'node:path'; import url from 'node:url';
const PM = path.dirname(path.dirname(url.fileURLToPath(import.meta.url)));
const RAW = path.join(PM, 'raw'), SHOTS = path.join(RAW, 'shots'); fs.mkdirSync(SHOTS, { recursive: true });
const CHROME = '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome', PORT = 9333 + Math.floor(Math.random() * 400);
const page = url.pathToFileURL(path.join(PM, 'project-map.html')).href;
const chrome = spawn(CHROME, ['--headless=new', `--remote-debugging-port=${PORT}`, `--user-data-dir=${path.join(RAW, 'chrome-profile')}`, '--no-first-run', '--no-default-browser-check',
  '--disable-extensions', '--hide-scrollbars', '--force-device-scale-factor=1', 'about:blank'], { stdio: 'ignore' });
const sleep = ms => new Promise(r => setTimeout(r, ms));
let ws, id = 0; const waiters = new Map(), events = [];
async function connect() {
  for (let i = 0; i < 60; i++) { try { const l = await (await fetch(`http://127.0.0.1:${PORT}/json/list`)).json(); const p = l.find(t => t.type === 'page'); if (p) return p.webSocketDebuggerUrl } catch { } await sleep(250) }
  throw new Error('chrome did not start');
}
const send = (method, params = {}) => new Promise((res, rej) => { const i = ++id; waiters.set(i, { res, rej }); ws.send(JSON.stringify({ id: i, method, params })) });
const ev = async (expr) => { const r = await send('Runtime.evaluate', { expression: expr, awaitPromise: true, returnByValue: true }); if (r.exceptionDetails) throw new Error(JSON.stringify(r.exceptionDetails).slice(0, 600)); return r.result.value };
async function size(w, h, mobile = false) { await send('Emulation.setDeviceMetricsOverride', { width: w, height: h, deviceScaleFactor: 1, mobile, screenWidth: w, screenHeight: h }); await send('Emulation.setTouchEmulationEnabled', { enabled: mobile }) }
async function load(hash = '') { await send('Page.navigate', { url: page + hash }); await sleep(900) }
async function shot(name) { const r = await send('Page.captureScreenshot', { format: 'png' }); fs.writeFileSync(path.join(SHOTS, name + '.png'), Buffer.from(r.data, 'base64')); return path.join(SHOTS, name + '.png') }
const theme = t => ev(`document.documentElement.dataset.theme='${t}';1`);
const report = { errors: [], sizes: {}, clicks: {}, failures: [] };
const fail = (kind, what) => { report.failures.push(kind + ': ' + what) };

ws = new WebSocket(await connect());
await new Promise(r => ws.onopen = r);
ws.onmessage = m => { const d = JSON.parse(m.data); if (d.id && waiters.has(d.id)) { const w = waiters.get(d.id); waiters.delete(d.id); d.error ? w.rej(new Error(d.error.message)) : w.res(d.result) } else events.push(d) };
await send('Page.enable'); await send('Runtime.enable'); await send('Log.enable');
const errs = () => events.filter(e => (e.method === 'Runtime.exceptionThrown') || (e.method === 'Runtime.consoleAPICalled' && e.params.type === 'error') || (e.method === 'Log.entryAdded' && e.params.entry.level === 'error')).map(e => JSON.stringify(e.params).slice(0, 300));

// ---- layout checks at desktop sizes, both themes
const LAYOUT = `(()=>{const out=[];const bar=document.querySelector('#bar');if(bar.scrollWidth>bar.clientWidth+1)out.push('top bar overflows');
 const vis=el=>{const r=el.getBoundingClientRect();return r.width>0&&r.height>0};
 document.querySelectorAll('.tile b').forEach(b=>{if(b.scrollHeight>b.clientHeight+2)out.push('tile title cut: '+b.textContent)});
 document.querySelectorAll('.tile:not(.s) i').forEach(i=>{if(vis(i)&&i.scrollWidth>i.clientWidth+1)out.push('tile line cut: '+i.textContent)});
 document.querySelectorAll('.gh b,.gh span').forEach(s=>{if(vis(s)&&s.scrollWidth>s.clientWidth+1)out.push('area caption cut: '+s.textContent)});
 const T=Object.values(D.tiles),pills=D.flows.map(f=>{const n=document.querySelector('.pill[data-f="'+D.flows.indexOf(f)+'"]');const k=V.k;return{t:f.t,x:f.at[0],y:f.at[1],w:n.offsetWidth,h:n.offsetHeight}});
 const hit=(a,b)=>a.x<b.x+b.w&&b.x<a.x+a.w&&a.y<b.y+b.h&&b.y<a.y+a.h;
 pills.forEach((p,i)=>{const r={x:p.x-p.w/2,y:p.y-p.h/2,w:p.w,h:p.h};T.forEach(t=>{if(hit(r,t))out.push('label on tile: '+p.t+' / '+t.t)});D.groups.forEach(g=>{const hd={x:g.x,y:g.y,w:g.w,h:58};if(hit(r,hd))out.push('label on area title: '+p.t+' / '+g.title)});
  pills.forEach((q,j)=>{if(j>i&&hit(r,{x:q.x-q.w/2,y:q.y-q.h/2,w:q.w,h:q.h}))out.push('label on label: '+p.t+' / '+q.t)})});
 if(document.documentElement.scrollWidth>innerWidth+1)out.push('page scrolls sideways');return out})()`;
await send('Emulation.setEmulatedMedia', { features: [{ name: 'prefers-reduced-motion', value: 'reduce' }] });
for (const [w, h] of [[1440, 900], [1280, 800]]) {
  await size(w, h); await load();
  for (const t of ['light', 'dark']) { await theme(t); await sleep(150); report.sizes[`${w}x${h}-${t}`] = await ev(LAYOUT); await shot(`whole-${w}-${t}`) }
}
// close-ups at 1440: an area, an open panel, a workflow step, the Guide
await size(1440, 900); await load(); await theme('light');
await ev(`fit({x:${'D.groups.find(g=>g.id=="core").x'},y:D.groups.find(g=>g.id=="core").y,w:D.groups.find(g=>g.id=="core").w,h:D.groups.find(g=>g.id=="core").h},1.2);1`); await sleep(200); await shot('area-core');
await ev(`openItem('gateway',true);1`); await sleep(200); await shot('panel-gateway');
await ev(`close();startWorkflow(0);go(4);1`); await sleep(200); await shot('workflow-step');
await ev(`endStory(1);openGuide();1`); await sleep(200); await shot('guide');
await ev(`close();openWorkflows();1`); await sleep(200); await shot('workflow-list');
await ev(`close();document.querySelector('#seg button[data-l=signin]').click();1`); await sleep(200); await shot('layer-signin');

// ---- click test
await load(); await theme('light');
const CLICK = `(async()=>{const fails=[],n={tiles:0,folders:0,folderRows:0,connRows:0,backs:0,pills:0,search:0,steps:0,switches:0,areas:0};
 const sheetT=()=>document.querySelector('#sh h2')?.textContent||'';const inView=k=>{const el=document.querySelector('.tile[data-k="'+CSS.escape(k)+'"]');if(!el)return false;const r=el.getBoundingClientRect();return r.right>0&&r.bottom>0&&r.left<innerWidth&&r.top<innerHeight};
 const selOk=s=>{const k=C[s].p;const el=document.querySelector('.tile[data-k="'+CSS.escape(k)+'"]');return el&&el.classList.contains('sel')&&inView(k)};
 const expand=root=>{let b;while((b=root.querySelector('.more')))b.click()};
 const tclick=k=>{moved=0;document.querySelector('.tile[data-k="'+CSS.escape(k)+'"]').click()};
 for(const k of Object.keys(T)){close();tclick(k);const t=T[k];if(t.folder){n.folders++;if(sheetT()!==t.t)fails.push('folder '+k);expand(document.querySelector('#sb'));const rows=[...document.querySelectorAll('#sb .res .row')];if(rows.length!==t.m.length)fails.push('folder rows '+k+' '+rows.length+'/'+t.m.length);
   for(const s of t.m){close();openFolder(k);expand(document.querySelector('#sb'));const r=document.querySelector('#sb .res .row[data-s="'+CSS.escape(s)+'"]');if(!r){fails.push('row missing '+s);continue}r.click();n.folderRows++;if(sheetT()!==C[s].n||!selOk(s))fails.push('folder row '+k+' -> '+s)}}
  else{n.tiles++;if(sheetT()!==C[t.m[0]].n||!selOk(t.m[0]))fails.push('tile '+k)}}
 // every connection row of every part, and the Back button
 for(const s of Object.keys(C)){close();openItem(s,true);const b=document.querySelector('#sb');expand(b);const want=(adj[s]||[]).length;const rows=[...b.querySelectorAll('.list')].slice(0,Object.keys((()=>{const g={};for(const i of adj[s]||[]){const e=E[i],o=e[0]===s;g[(REL[e[2]]||[e[2],e[2]])[o?0:1]]=1}return g})()).length).flatMap(l=>[...l.querySelectorAll('.row')]);
  if(rows.length!==want)fails.push('connection rows '+s+' '+rows.length+'/'+want);
  for(let i=0;i<rows.length;i++){close();openItem(s,true);expand(document.querySelector('#sb'));const r=[...document.querySelectorAll('#sb .list')].flatMap(l=>[...l.querySelectorAll('.row')])[i];const to=r.dataset.s;r.click();n.connRows++;
   if(C[to].ty!=='host'&&(sheetT()!==C[to].n||!selOk(to)))fails.push('connection '+s+' -> '+to);
   if(i===0){const bk=document.querySelector('#bk');if(!bk)fails.push('no Back after '+s);else{bk.click();n.backs++;if(sheetT()!==C[s].n)fails.push('Back to '+s)}}}}
 // line labels
 for(let i=0;i<D.flows.length;i++){close();layer='all';paint();moved=0;document.querySelector('.pill[data-f="'+i+'"]').click();n.pills++;expand(document.querySelector('#sb'));const rows=document.querySelectorAll('#sb .row').length;if(sheetT()!==D.flows[i].t||rows!==D.flows[i].m.length)fails.push('pill '+D.flows[i].t+' '+rows);
  const r=document.querySelector('#sb .row');const to=r.dataset.s;r.click();if(sheetT()!==C[to].n||!selOk(to))fails.push('pill row '+i)}
 // search: every result
 close();openFind();expand(document.querySelector('#sb'));const all=[...document.querySelectorAll('#sb .res .row')].map(r=>r.dataset.s);if(all.length!==Object.keys(C).length)fails.push('search shows '+all.length);
 for(const s of all){close();openFind();const inp=document.querySelector('#sb input');inp.value=C[s].n;inp.dispatchEvent(new Event('input'));expand(document.querySelector('#sb'));const r=document.querySelector('#sb .res .row[data-s="'+CSS.escape(s)+'"]');if(!r){fails.push('search cannot find '+s);continue}r.click();n.search++;if(sheetT()!==C[s].n||!selOk(s))fails.push('search -> '+s)}
 // search filters
 close();openFind();const sels=[...document.querySelectorAll('#sb select')].map(x=>x.getAttribute('aria-label'));if(sels.join()!=='Any area,Any kind,Any status')fails.push('filters '+sels);
 // workflows: every step
 for(let w=0;w<D.workflows.length;w++){close();document.querySelector('#bstory').click();const r=document.querySelector('#sb .row[data-w="'+w+'"]');r.click();const S=D.workflows[w].steps;
  for(let i=0;i<S.length;i++){n.steps++;const h=document.querySelector('#story h2').textContent,c=document.querySelector('#story .c').textContent;const k=C[S[i].s].p;const el=document.querySelector('.tile[data-k="'+CSS.escape(k)+'"]');
   if(h!==D.workflows[w].t||c!=='Step '+(i+1)+' of '+S.length||!el.classList.contains('sel'))fails.push('workflow '+w+' step '+i);document.querySelector('#sn').click()}
  if(document.querySelector('#story').classList.contains('open'))fails.push('workflow '+w+' did not finish')}
 close();document.querySelector('#bstory').click();document.querySelector('#sb .row[data-w="0"]').click();document.querySelector('#sa').click();if(sheetT()!=='Follow a workflow')fails.push('All workflows button');endStory(1);
 // areas
 for(const g of D.groups){close();moved=0;document.querySelector('.gh[data-g="'+g.id+'"]').click();n.areas++;if(sheetT()!==g.title)fails.push('area '+g.id)}
 // top-bar switches
 for(const b of document.querySelectorAll('#seg button')){close();b.click();n.switches++;const paths=document.querySelectorAll('#lines path').length;if(b.getAttribute('aria-pressed')!=='true'||!paths)fails.push('switch '+b.dataset.l+' paths='+paths)}
 document.querySelector('#seg button[data-l=all]').click();
 return{n,fails}})()`;
const t0 = Date.now(); const cr = await ev(CLICK); report.clicks = cr.n; cr.fails.forEach(f => fail('click', f));
report.clickSeconds = Math.round((Date.now() - t0) / 1000);
// every connection is listed in at least one side panel (both ends)
report.connectionsListed = await ev(`(()=>{let miss=0;E.forEach((e,i)=>{if(!(adj[e[0]]||[]).includes(i)||!(adj[e[1]]||[]).includes(i))miss++});return{total:E.length,missing:miss}})()`);

// ---- phones and tablets
for (const [w, h] of [[390, 844], [844, 390], [820, 1180], [1180, 820]]) {
  await size(w, h, true); await load(); await theme('light');
  const r = await ev(`(async()=>{const out=[];const bar=document.querySelector('#bar').getBoundingClientRect(),f=document.querySelector('#bfind').getBoundingClientRect();
   if(bar.right>innerWidth+1)out.push('bar wider than screen');if(f.right>innerWidth||f.bottom>innerHeight||f.width<1)out.push('Search not reachable');
   if(document.documentElement.scrollWidth>innerWidth+1)out.push('page scrolls sideways');
   document.querySelectorAll('#bar button').forEach(b=>{const h=b.getBoundingClientRect().height;if(h>0&&h<43.5&&!b.closest('.seg'))out.push('button under 44px: '+b.textContent)});
   moved=0;document.querySelector('.tile[data-k="gateway"]').click();await new Promise(r=>setTimeout(r,450));
   const t=document.querySelector('.tile[data-k="gateway"]').getBoundingClientRect(),s=document.querySelector('#sheet').getBoundingClientRect();
   const cover=t.left<s.right&&s.left<t.right&&t.top<s.bottom&&s.top<t.bottom;if(cover)out.push('panel covers the selected tile');
   if(!document.querySelector('#sheet').classList.contains('open'))out.push('panel did not open');
   const zoom=getComputedStyle(document.querySelector('#ctl')).display;return{out,zoomControlsWhileOpen:zoom}})()`);
  report.sizes[`${w}x${h}-touch`] = r; await shot(`touch-${w}x${h}-panel`);
  await ev(`close();1`); await sleep(150); await shot(`touch-${w}x${h}`);
  if (w === 390) { await theme('dark'); await sleep(100); await shot('touch-390x844-dark'); await ev(`document.querySelector('#bfind').click();1`); await sleep(200); await shot('touch-390x844-search') }
}
report.errors = errs();
fs.writeFileSync(path.join(RAW, 'check.json'), JSON.stringify(report, null, 1));
console.log(JSON.stringify({ errors: report.errors.length, clicks: report.clicks, clickFailures: report.failures.filter(f => f.startsWith('click')).length, connectionsListed: report.connectionsListed, seconds: report.clickSeconds }, null, 0));
for (const [k, v] of Object.entries(report.sizes)) console.log(k, JSON.stringify(v).slice(0, 900));
report.failures.slice(0, 40).forEach(f => console.log('FAIL', f));
report.errors.slice(0, 10).forEach(e => console.log('ERR', e));
ws.close(); chrome.kill();
