import {installAndroidPeer} from './android-peer.js';

const $ = (s, root = document) => root.querySelector(s);
const $$ = (s, root = document) => [...root.querySelectorAll(s)];
const icon = {
 aperture:'<circle cx="12" cy="12" r="10"/><path d="m14.4 2.3 4.7 8.2M21.6 9.1h-9.5m7.1 10.1-4.8-8.3m-4.8 10.8-4.7-8.2m-2.5 1.4h9.5M4.8 4.8l4.8 8.3"/>',
 plus:'<path d="M12 5v14M5 12h14"/>',chat:'<path d="M21 11.5a8.4 8.4 0 0 1-8.8 8.5 9.4 9.4 0 0 1-3.9-.8L3 21l1.5-4.6A8.3 8.3 0 0 1 3 11.5 8.8 8.8 0 0 1 12 3a8.8 8.8 0 0 1 9 8.5Z"/><path d="M8 11h8"/>',image:'<rect x="3" y="3" width="18" height="18" rx="3"/><circle cx="8.5" cy="8.5" r="1.5"/><path d="m21 16-5-5L5 21"/>',sliders:'<path d="M4 6h7m4 0h5M4 12h3m4 0h9M4 18h10m4 0h2"/><circle cx="13" cy="6" r="2"/><circle cx="9" cy="12" r="2"/><circle cx="16" cy="18" r="2"/>',settings:'<path d="M12 2.8 14 5l2.8.2 1.2 2.6 2.5 1.5-.3 2.7.3 2.7-2.5 1.5-1.2 2.6-2.8.2-2 2.2-2-2.2-2.8-.2L6 16.2l-2.5-1.5.3-2.7-.3-2.7L6 7.8l1.2-2.6L10 5Z"/><circle cx="12" cy="12" r="3"/>',chevron:'<path d="m9 6 6 6-6 6"/>',menu:'<path d="M4 6h16M4 12h16M4 18h16"/>',close:'<path d="m6 6 12 12M18 6 6 18"/>',paperclip:'<path d="m21 11-8.3 8.3a5 5 0 0 1-7.1-7.1l9-9a3.3 3.3 0 0 1 4.7 4.7l-9 9a1.6 1.6 0 0 1-2.3-2.3L16 6.7"/>',up:'<path d="M12 19V5m-6 6 6-6 6 6"/>',upRight:'<path d="M6 18 18 6M8 6h10v10"/>',map:'<path d="M4 6l5-3 6 3 5-3v15l-5 3-6-3-5 3V6Zm5-3v15m6-12v15"/>',pen:'<path d="m15 5 4 4M4 20l5-.9L20 8l-4-4L5 15z"/>',upload:'<path d="M12 16V4m-5 5 5-5 5 5M4 15v5h16v-5"/>',download:'<path d="M12 4v12m-5-5 5 5 5-5M4 16v4h16v-4"/>',spark:'<path d="M12 2c1 6 3.7 9 10 10-6.3 1-9 4-10 10-1-6-3.7-9-10-10 6.3-1 9-4 10-10Z"/>'
 ,globe:'<circle cx="12" cy="12" r="9"/><path d="M3 12h18"/><ellipse cx="12" cy="12" rx="4" ry="9"/>'
};
function paint(root = document) { for (const e of $$('[data-icon]', root)) if (!e.firstChild) e.innerHTML = `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">${icon[e.dataset.icon] || ''}</svg>`; }
function read(key, fallback) { if(window.self!==window.top)return fallback;try { return JSON.parse(localStorage.getItem('morrow.' + key)) ?? fallback; } catch { return fallback; } }
function store(key, value) { if(window.self!==window.top)return;try { localStorage.setItem('morrow.' + key, JSON.stringify(value)); } catch {} }
const builtin = $('meta[name="morrow-api"]').content;
const native = window.MorrowAndroid;
const unified=Boolean(native?.cloudRequest);
const qwenLabel='Qwen 3.5 4B Abliterated';
const qwen9BLabel='Qwen 3.5 9B';
let endpoint = read('endpoint', ''), access = '', checked = false, cloud = false, local = null, localName = '', installEvent;
let tab = 'chat', model = read('model', native?'local':'auto'), modelBusy = false, active = null, attachment = null, draft = '', chatError = '', busyChat = false;
let chats = read('chats', []);
let liveWeb=read('web',true), qwenWeb=read('qwenWeb.safe',false), webAvailable=null, lookupAvailable=null, workingWeb=false, workingLocal='', needsCloudSignIn=false;
const imageStates = { generate:{prompt:'', ratio:'1:1'}, edit:{prompt:'', mode:'ai', brightness:100, contrast:100, saturation:100, rotation:0} };
const titles = {chat:'Chat',generate:'Generate image',edit:'Edit image'};
const remember = () => store('chats', chats.slice(0,20).map(c=>({...c,messages:c.messages.slice(-32).map(({image, ...m})=>({...m, lostImage:!!image||m.lostImage}))})));
function base() { if (endpoint) return endpoint; if (!builtin.startsWith('__PORT_')) return builtin.replace(/\/$/,''); if (!native&&window.self===window.top) return ''; return null; }
async function api(path, body) {
 if(unified&&!endpoint&&path==='lookup')return nativeFallbackSearch(body?.query||'');
 if(unified&&!endpoint&&path==='chat')return nativeCloud(path,body);
 const host=base(); if (host === null) throw Error('Cloud is not connected. Add a Morrow server in Settings.');
 const headers = body ? {'Content-Type':'application/json'} : {};
 if (access) headers.Authorization = 'Bearer ' + access;
 let res; try { res = await fetch(host + '/api/' + path,{method:body?'POST':'GET',headers,body:body?JSON.stringify(body):undefined,signal:AbortSignal.timeout(body?155000:6500)}); } catch (e) { throw Error(e.name==='TimeoutError'?'The server took too long. Try again.':'Could not reach the cloud server. Check your connection or server URL.'); }
 const data=await res.json().catch(()=>({})); if (!res.ok) throw Error(data.error || `Server error (${res.status}).`); return data;
}
if(!native)installAndroidPeer(api);
async function nativeCloud(path,body){
 if(!navigator.onLine)throw Error('You’re offline. Qwen can answer with Live web off.');
 if(!native.cloudRequest(path,JSON.stringify(body)))throw Error('Cloud AI is busy. Retry in a moment.');
 const until=Date.now()+(path==='lookup'?51000:126000);
 while(Date.now()<until){
  const result=JSON.parse(native.cloudResult());
  if(result.state==='done'){needsCloudSignIn=false;cloud=true;status();return result.data;}
  if(result.state==='connect'||result.state==='error'){
   needsCloudSignIn=result.state==='connect'||/\b(?:401|403)\b/.test(result.error||'');
   throw Error(needsCloudSignIn?'Connect Cloud AI once, then retry this message.':(result.error||'Cloud AI could not answer.'));
  }
  await new Promise(resolve=>setTimeout(resolve,450));
 }
 throw Error('Cloud AI took too long. Retry in a moment.');
}
async function nativeFallbackSearch(query){
 if(!navigator.onLine)throw Error('You’re offline. Turn Live Web off to continue with local Qwen.');
 if(!native?.searchWeb||!native?.searchWebResult)throw Error('No-key web search is unavailable in this build.');
 if(!native.searchWeb(query)){const first=JSON.parse(native.searchWebResult()||'{}');throw Error(first.error||'Web search is busy. Try again.');}
 const until=Date.now()+55000;
 while(Date.now()<until){
  const r=JSON.parse(native.searchWebResult()||'{}');
  if(r.state==='done')return {evidence:r.evidence||'',web:{state:'done',provider:r.provider||'No-key web search',sources:r.sources||[]}};
  if(r.state==='error')throw Error(r.error||'Web search failed.');
  await new Promise(resolve=>setTimeout(resolve,450));
 }
 throw Error('Web search took too long. Try again.');
}
async function nativePerplexity(query){
 if(!navigator.onLine)throw Error('You’re offline. Turn Live Web off to continue with local Qwen.');
 if(!native?.perplexitySearch)throw Error('Perplexity Live Web is not available in this build.');
 if(!native.perplexitySearch(query)) {
  const first=JSON.parse(native.perplexityResult()||'{}');
  throw Error(first.error||'Perplexity is busy or not connected. Open Settings and connect your account.');
 }
 const until=Date.now()+155000;
 while(Date.now()<until){
  const r=JSON.parse(native.perplexityResult()||'{}');
  if(r.state==='done')return {evidence:r.evidence||'',web:{state:'done',provider:'Perplexity'}};
  if(r.state==='error')throw Error(r.error||'Perplexity search failed.');
  await new Promise(resolve=>setTimeout(resolve,700));
 }
 throw Error('Perplexity is taking too long. Try the search again.');
}
function status() {
 const ok = navigator.onLine && cloud; $('#status').classList.toggle('online',ok || !!local);
 $('#status-text').textContent=ok?'Cloud connected':local?'On-device ready':!navigator.onLine?'Offline':unified&&!endpoint?'Cloud setup':!checked?'Checking connection':'Cloud not connected';
 syncWeb();
}
async function health() {
 const token=++health.epoch; checked=false; cloud=false; webAvailable=null; lookupAvailable=null; status();
 if(unified&&!endpoint){checked=true;warmChat();status();return;}
 if(!navigator.onLine){checked=true;$('#cloud-info').textContent='You are offline. Photo adjustments and supported on-device chat still work.';return;}
 let available=false, search=null, lookup=null, info='';
 try { const h=await api('status'); available=!!h.chat || !!h.images; search=h.web===true; lookup=h.lookup===true; info=available?'Connected. Cloud requests send your prompts and any attached images to the selected provider.':lookup?'Connected. This gateway supports Qwen Live web only.':'The server is reachable but has no cloud providers configured.'; }
 catch(e) { info=e.message; }
 if (token!==health.epoch) return;
 cloud=available; webAvailable=search; lookupAvailable=lookup; checked=true; $('#cloud-info').textContent=info; status();
} health.epoch=0;
function showNote(id,text,progress=false,retry) {
 const node=$(id); if (!node) return;
 node.hidden=!text; node.classList.toggle('progress',progress); node.textContent=text;
 if (retry) {const b=document.createElement('button');b.type='button';b.textContent='Retry';b.onclick=retry;node.append(' ',b);}
}
function closeNav(){ $('.shell').classList.remove('nav-open'); $('#menu').setAttribute('aria-expanded','false'); }
function openPrefs() { closeNav(); $('#endpoint').value=endpoint; $('#access').value=access;updateQwen(); $('#prefs').showModal(); }
function openCloud(){if(!navigator.onLine){if($('#prefs').open)$('#prefs').close();showNote(tab==='chat'?'#chat-note':'#image-note','Connect to the internet to open Cloud AI.');return;}native?.openCloud?.();}
function cloudRoute(mode){return !['local','qwen','qwen9b'].includes(mode);}
function webEnabled(){return (model==='qwen'||model==='qwen9b')?qwenWeb:liveWeb;}
function warmChat(){if(unified&&!endpoint&&navigator.onLine&&(cloudRoute(model)||(['qwen','qwen9b'].includes(model)&&qwenWeb)))native.warmCloud();}
// Legacy Android turns have no lane. Do not send them to a provider.
function routedHistory(messages,lane){
 const result=[messages.at(-1)];
 for(let i=messages.length-2;i>0&&result.length<11;i--){
  const reply=messages[i], prompt=messages[i-1];
  if(reply.role==='assistant'&&prompt.role==='user'&&reply.lane===lane&&prompt.lane===lane){
   result.unshift(prompt,reply);i--;
  }
 }
 return result;
}
function updateQwen9B(){
 if(!native?.qwen9BStatus)return;
 const state=native.qwen9BStatus(),ready=state==='ready';
 const busy=state.startsWith('downloading:')||state.startsWith('verifying:');
 const resume=state==='paused'||state.startsWith('error:');
 $('#qwen9b-install').disabled=busy||ready||state.startsWith('unsupported:');
 $('#qwen9b-install').textContent=resume?'Resume download':'Download Qwen 3.5 9B';
 $('#qwen9b-delete').hidden=!ready&&!resume;$('#qwen9b-delete').disabled=busyChat||modelBusy||busy;
 let detail=state;
 if(state.startsWith('downloading:')){const bits=state.split(':');detail=bits[2]&&Number(bits[2])>=0?`Downloading ${bits[1]}… ${bits[2]}%`:`Downloading ${bits[1]}…`;}
 else if(state.startsWith('verifying:'))detail=`Verifying ${state.slice(10)}…`;
 else if(state.startsWith('error:'))detail=state.slice(6);
 else if(state.startsWith('unsupported:'))detail=state.slice(11);
 else if(state==='ready')detail='Installed. Select Qwen 3.5 9B in Chat to use offline text and photo understanding.';
 else if(state==='paused')detail='Download paused. Tap Resume download to continue.';
 else if(state==='not-installed'||state==='idle')detail='Not installed. The model and vision projector require about 6.6 GB of storage.';
 $('#qwen9b-info').textContent=detail;
}
function updateQwen(){
 if(!native?.qwenStatus)return;
 const state=native.qwenStatus(), ready=state==='ready';
 const busy=state.startsWith('downloading')||state==='verifying', resume=state==='paused'||state.startsWith('error:');
 $('#qwen-install').disabled=busy||ready||state.startsWith('unsupported:');$('#qwen-install').textContent=resume?'Resume download':'Download Qwen 3.5 4B';
 $('#qwen-delete').hidden=!ready&&!resume;$('#qwen-delete').disabled=busyChat||modelBusy||busy;
 $('#qwen-info').textContent=ready?'Installed. Select Qwen 3.5 4B in Chat and tap the paperclip to attach a photo.':state==='verifying'?'Verifying the download…':state.startsWith('downloading:')?`Downloading… ${state.split(':')[1]}%`:state.startsWith('error:')?state.slice(6):state.startsWith('unsupported:')?state.slice(12):state==='paused'?'Download paused. Resume when you’re on Wi-Fi.':'Not installed.';
}
function historyList(){
 const history=$('#history'); history.replaceChildren();
 if (!chats.length) {const p=document.createElement('p');p.className='empty';p.textContent='No conversations yet';history.append(p);return;}
 for(const c of chats.slice(0,20)){ const b=document.createElement('button'); b.type='button'; b.textContent=c.title; b.title=c.title; if(tab==='chat'&&active===c) b.setAttribute('aria-current','true'); b.onclick=()=>{active=c; attachment=null; draft=''; chatError=''; navigate('chat');};history.append(b);}
}
function navigate(next){
 tab=next; closeNav(); $('#location').textContent=titles[tab];
 for (const e of $$('[data-tab]')) {if(e.dataset.tab===tab)e.setAttribute('aria-current','page');else e.removeAttribute('aria-current');}
 const template=tab==='chat'?'#chat-view':'#image-view';
 $('#content').replaceChildren($(template).content.cloneNode(true)); paint($('#content'));
 if(tab==='chat') setupChat();else setupImage(tab); historyList(); window.scrollTo(0,0);
}
function attachmentView(){
 const e=$('#attach-preview'); if(!e)return; e.replaceChildren(); $('#prompt').required=!attachment;
 if(!attachment)return;
 const p=document.createElement('div');p.className='attachment';
 const i=new Image();i.alt='Selected attachment';i.src=attachment.image;
 const b=document.createElement('button');b.type='button';b.className='icon-button';b.dataset.icon='close';b.setAttribute('aria-label','Remove image');b.onclick=()=>{attachment=null;$('#chat-file').value='';attachmentView();};p.append(i,document.createTextNode(attachment.name),b);paint(p);e.append(p);
}
function webBlock(){
 if(!navigator.onLine)return 'Offline: no access to current events.';
 if(model==='qwen'||model==='qwen9b')return lookupAvailable===false?'Qwen Live web isn’t configured on this gateway.':!endpoint&&!unified?'Live web is available in Open Cloud AI.':'';
 if(model==='local')return native?'Text only. Select Qwen 4B or 9B for offline photos.':'On-device chat can’t see new events. Select a cloud model.';
 if(native&&!endpoint&&!unified)return 'Live web is available in Open Cloud AI.';
 if(webAvailable===false)return 'Live web isn’t configured on this gateway.';
 return '';
}
function syncWeb(){
 const toggle=$('#web-toggle');if(!toggle)return;
 const reason=webBlock(), enabled=webEnabled();toggle.disabled=Boolean(reason)||busyChat;toggle.setAttribute('aria-pressed',String(!reason&&enabled));
 $('#web-hint').textContent=reason||((model==='qwen'||model==='qwen9b')?(enabled?'Your question text may be sent for search. Photos and chat history stay on-device.':'Off: Qwen answers on-device without a lookup.'):(enabled?'Looks up current information when relevant.':'Off: replies won’t check the web.'));
}
function safeSources(rows){
 if(!Array.isArray(rows))return [];
 return rows.slice(0,8).filter(s=>{try{const u=new URL(s.url);return /^https?:$/.test(u.protocol)&&!u.username&&!u.password;}catch{return false;}});
}
function sourceLink(source,text){
 const a=document.createElement('a');a.href=source.url;a.target='_blank';a.rel='noopener noreferrer';a.textContent=text;return a;
}
function answerText(p,text,sources){
 const links=new Map(sources.map((s,i)=>[s.url,{s,n:i+1}]));
 let last=0;
 const plain=s=>{for(const part of s.split(/(\*\*[^\n*]+\*\*)/))if(part.startsWith('**')&&part.endsWith('**')&&part.length>4){const b=document.createElement('strong');b.textContent=part.slice(2,-2);p.append(b);}else p.append(part);};
 for(const match of text.matchAll(/\[([^\[\]\n]+)\]\((https?:\/\/[^\s)]+)\)|(https?:\/\/[^\s<>)\]]+)/g)){
  plain(text.slice(last,match.index));last=match.index+match[0].length;
  const raw=match[2]||match[3], url=raw.replace(/[.,;:!?]+$/,'');const hit=links.get(raw)||links.get(url);
  if(hit){const a=sourceLink(hit.s,match[1]?match[1]+' ['+hit.n+']':'['+hit.n+']');a.className='inline-source';a.title=hit.s.title;p.append(a,raw.slice(url.length));}
  else p.append(!sources.length?match[0]:match[1]||match[0]);
 }
 plain(text.slice(last));
}
function renderAnswer(article,text,sources){
 const body=document.createElement('div');body.className='answer-body';
 for(const part of text.split(/\n(?=#{1,4}\s)/)){
  const heading=part.match(/^#{1,4}\s+([^\n]+)\n?/);
  if(heading){const h=document.createElement('h3');answerText(h,heading[1],sources);body.append(h);}
  const remaining=part.slice(heading?.[0].length||0).trim();
  if(remaining){const p=document.createElement('p');answerText(p,remaining,sources);body.append(p);}
 }
 article.append(body);
}
function replySources(article,web,sources){
 const detail=document.createElement('div');detail.className='reply-web';
 if(web.state!=='checked'||!sources.length){
  detail.textContent=web.state==='offline'?'On-device · no live web':web.state==='not_used'?'No web lookup used for this reply.':web.state==='error'?'Live web lookup failed; answering without search.':'Live web off · not checked against current sources.';
  article.append(detail);return;
 }
 const date=new Date(web.checked_at);
 const header=document.createElement('div');header.className='source-header';
 const label=document.createElement('strong');label.textContent='Live web sources';header.append(label);
 if(!Number.isNaN(date.valueOf())){const t=document.createElement('time');t.dateTime=date.toISOString();t.textContent='Looked up '+new Intl.DateTimeFormat(undefined,{dateStyle:'medium',timeStyle:'short'}).format(date);header.append(t);}
 detail.append(header);
 const list=document.createElement('ol');list.className='source-list';
 for(const [i,s] of sources.entries()){
  const li=document.createElement('li'), a=sourceLink(s,'');
  const n=document.createElement('span');n.className='source-index';n.textContent=i+1;
  const info=document.createElement('span'), title=document.createElement('strong'), meta=document.createElement('small');
  title.textContent=s.title||new URL(s.url).hostname;meta.textContent=new URL(s.url).hostname.replace(/^www\./,'')+(s.date?' · '+s.date:'');
  info.append(title,meta);a.append(n,info);li.append(a);list.append(li);
 }
 detail.append(list);article.append(detail);
}
function chatView(){
 if(tab!=='chat')return;
 const messages=active?.messages || [], started=!!messages.length;
 $('#welcome').hidden=started; $('#ideas').hidden=started; $('#messages').hidden=!started; $('.chat-inner').classList.toggle('started',started);
 const target=$('#messages');target.replaceChildren();
 for(const m of messages){
  const a=document.createElement('article');a.className='msg '+m.role;
  const head=document.createElement('div');head.className='msg-head';head.textContent=m.role==='user'?'You':m.model || 'Morrow'; if(m.fallback)head.textContent+=' · Backup model';a.append(head);
  if(m.image){const img=new Image();img.alt='Image attached by you';img.src=m.image;a.append(img);}
  if(m.lostImage){ const p=document.createElement('p');p.textContent='[Image not saved]';a.append(p); }
  const sources=m.role==='assistant'&&m.web?.state==='checked'?safeSources(m.web.sources):[];
  if(m.role==='assistant')renderAnswer(a,m.text,sources);else {const p=document.createElement('p');p.textContent=m.text;a.append(p);}
  if(m.role==='assistant'&&m.web)replySources(a,m.web,sources);target.append(a);
 }
 $('#send').disabled=busyChat;
 syncWeb();showNote('#chat-note',busyChat?(workingLocal|| (workingWeb?'Checking sources and working on a reply…':'Working on a reply…')):chatError,busyChat,!busyChat&&active?.messages.at(-1)?.role==='user'&&chatError?runChat:null);
 if(unified&&needsCloudSignIn&&chatError&&!busyChat){const b=document.createElement('button');b.type='button';b.textContent='Cloud sign-in';b.onclick=openCloud;$('#chat-note').append(' ',b);}
}
async function imageFile(f){
 if(!f) return null;
 if(!/^image\/(png|jpeg|webp|gif)$/.test(f.type))throw Error('Choose a PNG, JPEG, WebP or GIF image.');
 if(f.size>20*1024*1024)throw Error('Choose an image under 20 MB.');
 const url=URL.createObjectURL(f); try{const img=new Image();img.src=url;await img.decode();
 const scale=Math.min(1,2048/Math.max(img.naturalWidth,img.naturalHeight));
 const c=document.createElement('canvas');c.width=Math.max(1,Math.round(img.naturalWidth*scale));c.height=Math.max(1,Math.round(img.naturalHeight*scale));
 c.getContext('2d').drawImage(img,0,0,c.width,c.height);const data=c.toDataURL('image/webp',.9);
 if(data.length>5500000)throw Error('This image is too large after compression. Resize it and try again.');
 return {name:f.name,image:data};}catch(e){if(e.message.includes('after compression'))throw e;throw Error('That image could not be opened. Try a different file.');}finally{URL.revokeObjectURL(url);}
}
function setupChat(){
 if(native?.askQwen){const option=document.createElement('option');option.value='qwen';option.textContent='Qwen 3.5 4B · On-device';$('#model-choice').append(option);}
 if(native?.askQwen9B){const option=document.createElement('option');option.value='qwen9b';option.textContent='Qwen 3.5 9B · 4-bit (Q4_K_M) · On-device';$('#model-choice').append(option);}
 $('#prompt').value=draft; $('#model-choice').value=model;
 if(unified)$('#chat-foot').textContent='Qwen runs on your device. Its optional Live web lookup sends only the latest question text.';
 $('#prompt').oninput=e=>{draft=e.target.value;};
 $('#model-choice').onchange=e=>{model=e.target.value;store('model',model);warmChat();syncWeb();};
 $('#web-toggle').onclick=()=>{if(model==='qwen'||model==='qwen9b'){qwenWeb=!qwenWeb;store('qwenWeb.safe',qwenWeb);}else{liveWeb=!liveWeb;store('web',liveWeb);}warmChat();syncWeb();};
 $('#prompt').onkeydown=e=>{if(e.key==='Enter'&&!e.shiftKey&&!e.isComposing){e.preventDefault();if(!busyChat)$('#chat-form').requestSubmit();}};
 for(const b of $$('[data-prompt]'))b.onclick=()=>{
  if(b.hasAttribute('data-live-idea')){
   if(native&&!endpoint&&!unified){openCloud();return;}
   if(model==='local'){model='auto';$('#model-choice').value=model;store('model',model);}
   if(!['qwen','qwen9b'].includes(model)){liveWeb=true;store('web',true);}warmChat();syncWeb();
  }
  draft=b.dataset.prompt;$('#prompt').value=draft;$('#prompt').focus();
 };
 $('#chat-file').onchange=async e=>{const input=e.target;try{const file = await imageFile(input.files[0]);if(tab==='chat'&&$('#chat-file')===input&&file){attachment=file;chatError='';attachmentView();chatView();}}catch(e){if(tab==='chat'){chatError=e.message;chatView();}}finally{input.value='';}};
 $('#chat-form').onsubmit=e=>{e.preventDefault();if(busyChat)return;
  const text=$('#prompt').value.trim();if(!text&&!attachment)return;
  if(native?.openCloud&&!unified&&!endpoint&&(model==='claude'||model==='gpt'||model==='gemini'||(model==='auto'&&navigator.onLine))){
   showNote('#chat-note',attachment?'Attach the photo in Cloud AI to send it. This draft stays here.':'This draft stays here. Enter your message in Cloud AI to send it.',true);
   openCloud();return;
  }
  if(attachment&&(model==='local'||(native&&model==='auto'&&!navigator.onLine))){
   if(native?.askQwen){model='qwen';$('#model-choice').value=model;store('model',model);}
   else{chatError='The small text model can’t see photos. Choose a cloud model.';chatView();return;}
  }
  if(model==='qwen'&&native?.qwenStatus()!=='ready'){chatError='Download Qwen 3.5 4B in Settings first.';chatView();openPrefs();return;}
  if(model==='qwen9b'&&native?.qwen9BStatus()!=='ready'){chatError='Download Qwen 3.5 9B in Settings first.';chatView();openPrefs();return;}
  if(unified&&!navigator.onLine&&cloudRoute(model)){chatError='You’re offline. Choose Qwen or the small text model. Your draft is still here.';chatView();return;}
  if(!active){active={title:(text||attachment.name).slice(0,52),messages:[]};chats.unshift(active);chats=chats.slice(0,20);}
  if(active.messages.at(-1)?.role==='user')active.messages.push({role:'assistant',text:'[Previous reply unavailable]'});
  const lane=cloudRoute(model)?'cloud':'local';
  active.messages.push({role:'user',text:text||'Describe this image.',image:attachment?.image,...(unified?{lane}:{})});
  attachment=null;draft='';$('#prompt').value='';attachmentView();remember();historyList();runChat();
 };
 attachmentView();chatView();
}
async function qwenPhoto(data){
 const img=new Image();img.src=data;await img.decode();
 const scale=Math.min(1,1024/Math.max(img.naturalWidth,img.naturalHeight));
 const canvas=document.createElement('canvas');canvas.width=Math.max(1,Math.round(img.naturalWidth*scale));canvas.height=Math.max(1,Math.round(img.naturalHeight*scale));
 const ctx=canvas.getContext('2d');ctx.fillStyle='#fff';ctx.fillRect(0,0,canvas.width,canvas.height);ctx.drawImage(img,0,0,canvas.width,canvas.height);
 return canvas.toDataURL('image/jpeg',.84);
}
async function runQwen9B(messages,evidence=''){
 if(native?.qwen9BStatus()!=='ready')throw Error('Download Qwen 3.5 9B in Settings first.');
 if(local){try{await local.exit();}catch{}local=null;localName='';status();}
 const recent=messages.slice(evidence?-5:-7);if(recent[0]?.role==='assistant')recent.shift();
 const photoIndex=recent.findLastIndex(m=>m.image),payload=[];
 for(const [i,m] of recent.entries())payload.push({role:m.role,text:m.text.slice(0,i===recent.length-1?2600:evidence?480:640),image:i===photoIndex?await qwenPhoto(m.image):undefined});
 let accepted=false;
 try{accepted=native.askQwen9B(JSON.stringify({messages:payload,evidence}));}
 catch(error){throw Error('Android Qwen 9B bridge failed: '+(error?.message||String(error)));}
 if(!accepted){
  let detail='';try{detail=native.qwen9BLastError?.()||'';}catch{}
  throw Error(detail?'Qwen 9B startup exception: '+detail:'Qwen 9B was rejected by Android before startup. Check the model files and device memory, then retry.');
 }
 const until=Date.now()+600000;
 while(Date.now()<until){
  const result=JSON.parse(native.qwen9BResult());
  if(result.state==='done')return result.text;
  if(result.state==='error')throw Error(result.text||'Qwen 9B could not respond on this device.');
  const label=result.state==='running'?(photoIndex>=0?'Reading your photo with Qwen 9B…':'Writing a Qwen 9B reply…'):'Starting Qwen 9B on this device…';
  if(workingLocal!==label){workingLocal=label;if(tab==='chat')showNote('#chat-note',label,true);}
  await new Promise(resolve=>setTimeout(resolve,700));
 }
 throw Error('Qwen 9B took too long. Try a smaller photo or a shorter message.');
}
async function runQwen(messages,evidence=''){
 if(native?.qwenStatus()!=='ready')throw Error('Download Qwen 3.5 4B in Settings first.');
 // Release the small WASM model before starting the native 4B model.
 if(local){try{await local.exit();}catch{}local=null;localName='';status();}
 const recent=messages.slice(evidence?-5:-7); if(recent[0]?.role==='assistant')recent.shift();
 const photoIndex=recent.findLastIndex(m=>m.image);
 const payload=[];
 for(const [i,m] of recent.entries())payload.push({role:m.role,text:m.text.slice(0,i===recent.length-1?3000:evidence?480:720),image:i===photoIndex?await qwenPhoto(m.image):undefined});
 if(!native.askQwen(JSON.stringify({messages:payload,evidence})))throw Error('Couldn’t start Qwen 4B. Check the model in Settings and try again.');
 const until=Date.now()+320000;
 while(Date.now()<until){
  const result=JSON.parse(native.qwenResult());
  if(result.state==='done')return result.text;
  if(result.state==='error')throw Error(result.text||'Qwen couldn’t respond on this device.');
  const label=result.state==='running'?(photoIndex>=0?'Reading your photo on-device…':'Writing an on-device reply…'):'Starting Qwen 4B on this device…';
  if(workingLocal!==label){workingLocal=label;if(tab==='chat')showNote('#chat-note',label,true);}
  await new Promise(resolve=>setTimeout(resolve,575));
 }
 throw Error('Qwen took too long. Try a smaller photo or a shorter message.');
}
function isCurrentDateQuestion(text,hasImage){
 return !hasImage && /\b(?:what(?:'s| is)\s+(?:the\s+)?(?:date|day)|what\s+day\s+is\s+it|what(?:'s| is)\s+today(?:'s)?\s+date|today(?:'s)?\s+date|current\s+date|date\s+today|what\s+date\s+is\s+it|tell\s+me\s+the\s+date)\b/i.test((text||'').trim());
}
async function runChat(){
 if(busyChat||!active||active.messages.at(-1)?.role!=='user')return;
 const convo=active, mode=model, latestMessage=active.messages.at(-1), asksDate=isCurrentDateQuestion(latestMessage?.text,!!latestMessage?.image), useWeb=webEnabled()&&!webBlock()&&!asksDate, lane=cloudRoute(mode)?'cloud':'local';
 if(unified&&convo.messages.at(-1).lane!==lane){chatError='Pick the original online or offline mode to retry. To send it to a different mode, enter it as a new message.';chatView();return;}
 workingWeb=useWeb;workingLocal=['qwen','qwen9b'].includes(mode)?(useWeb?'Checking the web for Qwen…':mode==='qwen9b'?'Starting Qwen 9B on this device…':'Starting Qwen 4B on this device…'):'';busyChat=true;chatError='';needsCloudSignIn=false;chatView();
 if(tab==='chat') requestAnimationFrame(()=>$('#chat-form')?.scrollIntoView({block:'nearest'}));
 try{
  const messages=unified?routedHistory(convo.messages,lane):convo.messages.slice(-11); if(messages[0]?.role==='assistant')messages.shift();
  const imageIndex=messages.findLastIndex(m=>m.image);
  for(let i=0;i<messages.length;i++)if(i!==imageIndex&&messages[i].image)messages[i]={...messages[i],image:undefined,text:messages[i].text+' [Image attached earlier]'};
  let answer;
  if(asksDate){
   const now=new Date();
   const dateText=new Intl.DateTimeFormat(undefined,{weekday:'long',year:'numeric',month:'long',day:'numeric'}).format(now);
   answer={text:'Today is '+dateText+'.',model:(mode==='qwen'||mode==='qwen9b'?(mode==='qwen9b'?qwen9BLabel:qwenLabel)+' · On-device':'Morrow · Device date'),web:{state:'not_used'}};
  }else if(mode==='qwen'||mode==='qwen9b'){
   const latest=messages.at(-1), query=latest.text.trim().slice(0,1000);
   let research=null;
   if(useWeb&&query&&!(latest.image&&query==='Describe this image.')){try{research=await api('lookup',{query});}catch(e){research={evidence:'',web:{state:'error',error:e?.message||'Live web lookup failed.'}};}}
   answer={text:await (mode==='qwen9b'?runQwen9B(messages,typeof research?.evidence==='string'?research.evidence.slice(0,2000):''):runQwen(messages,typeof research?.evidence==='string'?research.evidence.slice(0,1600):'')),model:(mode==='qwen9b'?qwen9BLabel:qwenLabel)+' · On-device',
    web:research?.web||{state:useWeb?'not_used':navigator.onLine?'off':'offline'}};
  }else if(mode==='local'||(!unified&&mode==='auto'&&(local||native)&&(!navigator.onLine||!cloud)&&!messages.at(-1).image)){
   if(messages.at(-1).image)throw Error('The small text model can’t see photos. Choose Qwen 4B or Cloud AI.');
   if(!local&&native){
    if(modelBusy)throw Error('The on-device model is loading. Try again shortly.');
    modelBusy=true;
    try {const response=await fetch('./vendor/starter.gguf');if(!response.ok)throw Error('The built-in model is missing. Load a GGUF file in Settings.');await loadLocal(await response.blob(),'SmolLM2 · built-in');}
    finally{modelBusy=false;}
   }
   if(!local)throw Error('Load a GGUF model in Settings to use on-device chat.');
   const context=messages.slice(-7).map(m=>({role:m.role,content:m.text.slice(-1100)}));
   const text=await local.createChatCompletion(context,{nPredict:384,sampling:{temp:.55,top_p:.9}});
   answer={text:text.trim(),model:localName+' · On-device',web:{state:'offline'}};
  }else{ answer=await api('chat',{model:mode,web:useWeb,messages:messages.map(({role,text,image})=>({role,text,image}))});
   answer.web=answer.web||{state:useWeb?'not_used':'off'};
  }
  if (!answer.text) throw Error('The model returned an empty reply. Try again.');
  convo.messages.push({role:'assistant',...answer,...(unified?{lane}:{})});remember();
 }catch(e){if(convo===active)chatError=e.message;}
 finally{busyChat=false;workingLocal='';chatView();if(tab==='chat'&&convo===active)requestAnimationFrame(()=>$('#chat-form')?.scrollIntoView({block:'nearest'}));}
}
function setupImage(page){
 const state=imageStates[page], isEdit=page==='edit';
 $('#image-title').textContent=titles[page]; $('#image-label').textContent=isEdit?'03 / IMAGE STUDIO':'02 / IMAGE STUDIO';
 $('#image-desc').textContent=isEdit?'Transform a photo with AI or make quick adjustments offline.':'Turn a description into an original image.';
 $('#image-prompt-label').textContent=isEdit?'Describe your changes':'Image prompt';
 $('#image-button-label').textContent=native?.openCloud&&!endpoint?'Open Cloud AI':isEdit?'Apply AI edit':'Generate image';
 $('#image-prompt').placeholder=isEdit?'Make the lighting warmer, replace the background…':'Describe the subject, style, lighting and composition…';
 $('#image-prompt').value=state.prompt;$('#image-prompt').oninput=e=>{state.prompt=e.target.value;};
 $('#ratio-field').hidden=isEdit;$('#ratio').value=state.ratio||'1:1';$('#ratio').onchange=e=>{state.ratio=e.target.value;};$('#edit-controls').hidden=!isEdit;
 if(isEdit){
  for(const e of $$('[data-mode]'))e.onclick=()=>{state.mode=e.dataset.mode;state.error='';refreshImage(page);};
  $('#edit-file').onchange=async e=>{const el=e.target;try{const a=await imageFile(el.files[0]);if(a){const img=new Image();img.src=a.image;await img.decode();state.source={...a,img};state.result=null;state.error='';}}catch(e){state.error=e.message;}finally{el.value='';if(tab===page)refreshImage(page);}};
  for(const key of ['brightness','contrast','saturation']){const el=$('#'+key);el.oninput=()=>{state[key]=Number(el.value);refreshImage(page);};}
  $('#rotate').onclick=()=>{state.rotation=(state.rotation+90)%360; refreshImage(page);};
  $('#reset-image').onclick=()=>{Object.assign(state,{brightness:100,contrast:100,saturation:100,rotation:0});refreshImage(page);};
 }
 $('#image-form').onsubmit=async e=>{e.preventDefault(); if(state.busy||state.mode==='local')return;
  if(native?.openCloud&&!endpoint){openCloud();return;}
  if(isEdit&&!state.source){state.error='Choose a source image before editing.';return refreshImage(page);}
  if(!state.prompt.trim()){state.error=isEdit?'Describe what to change.':'Describe the image you want.';return refreshImage(page);}
  state.busy=true;state.error='';refreshImage(page);
  try { const ratio = isEdit ? pickRatio(state.source.img.width/state.source.img.height) : state.ratio;
   state.result=await api('image',{prompt:state.prompt.trim(),ratio,image:isEdit?state.source.image:undefined}); }
  catch(e){state.error=e.message;}finally{state.busy=false;if(tab===page)refreshImage(page);}
 };
 $('#download').onclick=()=>{try{ const localMode=isEdit&&state.mode==='local'; const url=localMode?$('#manual-canvas').toDataURL('image/png'):state.result?.image;
  if(!url)return; const ext=(url.match(/^data:image\/(png|webp|jpeg)/)||[])[1]||'png';const name=`morrow-${isEdit?'edit':'image'}.${ext==='jpeg'?'jpg':ext}`;
  if(native?.saveImage)native.saveImage(url,name);else{const a=document.createElement('a');a.href=url;a.download=name;document.body.append(a);a.click();a.remove();} }catch(e){state.error='Could not save this image.';refreshImage(page);}};
 refreshImage(page);
}
function pickRatio(r){return ['1:1','4:3','3:4','16:9','9:16'].sort((a,b)=>{const d=s=>{const [w,h]=s.split(':').map(Number);return Math.abs(Math.log(r/(w/h)));};return d(a)-d(b);})[0];}
function refreshImage(page){
 if(tab!==page)return;
 const s=imageStates[page], offline=s.mode==='local';
 $('#ai-controls').hidden=offline;$('#manual-controls').hidden=!offline;$('#image-submit').disabled=!!s.busy;$('#edit-file').disabled=!!s.busy;
 for(const e of $$('[data-mode]')){e.setAttribute('aria-pressed',String(e.dataset.mode===s.mode));e.disabled=!!s.busy;}
 $('#file-label').textContent=s.source?.name||'Choose an image';
 const source=s.source?.image, canvas=$('#manual-canvas'), img=$('#image-result');
 const url=offline?null:s.result?.image||source;img.hidden=!url; if(url&&img.src!==url)img.src=url;
 canvas.hidden=!(offline&&source); $('#empty-image').hidden=!!url||!canvas.hidden;
 $('#download').hidden=!(offline&&source)&&!(s.result?.image&&!offline);
 const meta=$('#image-meta');meta.textContent=offline&&source?'Edited on your device':s.result&&!offline?s.result.model||'AI image':source?'Original image':'';meta.hidden=!meta.textContent;
 for(const key of ['brightness','contrast','saturation']){const input=$('#'+key);input.disabled=!source; if(offline){input.value=s[key];$('#'+key+'-value').textContent=s[key]+'%';}}
 $('#rotate').disabled=$('#reset-image').disabled=!source;
 if(!canvas.hidden){const i=s.source.img; const swap=s.rotation%180!==0;canvas.width=swap?i.height:i.width;canvas.height=swap?i.width:i.height;
  const ctx=canvas.getContext('2d');ctx.translate(canvas.width/2,canvas.height/2);ctx.rotate(s.rotation*Math.PI/180);ctx.filter=`brightness(${s.brightness}%) contrast(${s.contrast}%) saturate(${s.saturation}%)`;ctx.drawImage(i,-i.width/2,-i.height/2);}
 showNote('#image-note',s.busy?'Working on your image…':s.error,!!s.busy);
}
$('#new').onclick=()=>{active=null;draft='';attachment=null;chatError='';navigate('chat');$('#prompt').focus();};
for(const b of $$('[data-tab]'))b.onclick=()=>navigate(b.dataset.tab);
$('#menu').onclick=()=>$('#menu').setAttribute('aria-expanded',String($('.shell').classList.toggle('nav-open')));
$('#settings').onclick=$('#status').onclick=openPrefs;
$('#close').onclick=()=>$('#prefs').close();
$('#save-settings').onclick=()=>{
 const target=$('#endpoint').value.trim();
 if(target){try{const u=new URL(target);if(u.protocol!=='https:'||u.username||u.password||u.search||u.hash)throw Error();endpoint=u.href.replace(/\/$/,'');}catch{$('#cloud-info').textContent='Enter a valid HTTPS server URL without credentials, a query string, or a fragment.';return;}}
 else {endpoint='';}
 access=$('#access').value.trim();store('endpoint',endpoint);health();
};
async function loadLocal(file,name){
 let engine;
 try{
  if(new TextDecoder().decode(await file.slice(0,4).arrayBuffer())!=='GGUF')throw Error('This file is not a valid GGUF model.');
  if(local){await local.exit();local=null;localName='';status();}
  const quiet={suppressNativeLog:true,logger:{log(){},warn(){},debug(){},error(){},info(){}}};
  const {Wllama}=await import('./vendor/wllama.js');
  const wasm=new URL('./vendor/wllama.wasm',import.meta.url).href;
  engine=new Wllama({'single-thread/wllama.wasm':wasm},quiet);
  await engine.loadModel([file],{n_ctx:2048,n_threads:1});
  local=engine;localName=name;status();
 }catch(e){if(engine)try{await engine.exit();}catch{} throw e;}
}
$('#model-file').onchange=async e=>{
 const input=e.target,file=input.files[0]; if(!file||modelBusy)return;
 const info=$('#local-info');modelBusy=true;input.disabled=true;
 try{
  if(busyChat)throw Error('Wait for the current reply before changing the local model.');
  if(!file.name.toLowerCase().endsWith('.gguf')||file.size<100000||file.size>1073741824)throw Error('Choose a GGUF model between 100 KB and 1 GB.');
  info.textContent='Loading model…';
  await loadLocal(file,file.name.replace(/\.gguf$/i,''));model='local';store('model',model);if($('#model-choice'))$('#model-choice').value=model;
  info.textContent=`Loaded ${file.name}. Keep the file to reload after closing the app.`;status();
 }catch(e){info.textContent='Could not load the model. '+e.message;}
 finally{input.value='';input.disabled=false;modelBusy=false;}
};
addEventListener('online',health);addEventListener('offline',()=>{health.epoch++;status();});
addEventListener('beforeinstallprompt',e=>{e.preventDefault();installEvent=e;$('#install').hidden=false;});
$('#install').onclick=async()=>{if(installEvent){await installEvent.prompt();installEvent=null;$('#install').hidden=true;}};
if(native){$('#install-info').textContent='You are using the installed Android app. Your workspace and photo adjustments open without a connection.';$('#local-info').textContent='The lightweight built-in model loads on your first on-device message. You can also load a compatible GGUF model.';}
if(native?.perplexityConnect){
 const button=$('#perplexity-connect'), info=$('#perplexity-info');
 const refreshPerplexity=()=>{
  const state=native.perplexityStatus();
  if(state==='connected'){button.textContent='Switch Perplexity account';info.textContent='Perplexity is connected, but Morrow’s built-in key-free web search works without it.';}
  else if(state==='connecting'){button.textContent='Waiting for sign-in…';info.textContent='Finish signing in to Perplexity in your browser, then return to Morrow.';}
  else if(state==='searching'){button.textContent='Searching…';}
  else {button.textContent=state==='error'?'Retry optional Perplexity sign-in':'Optional Perplexity sign-in';if(state==='error')info.textContent=JSON.parse(native.perplexityResult()||'{}').error||'Connection failed. Tap to try again.';}
 };
 button.onclick=()=>{native.perplexityConnect();refreshPerplexity();};
 setInterval(()=>{if($('#prefs').open)refreshPerplexity();},800);
 refreshPerplexity();
}
if(native?.openCloud){document.body.classList.add('android');$('#cloud-launch').hidden=false;$('#native-cloud').hidden=false;$('#gateway-settings').open=false;$('#cloud-launch').onclick=$('#settings-cloud-launch').onclick=openCloud;}
if(unified){
 $('#cloud-launch').lastChild.textContent=' Cloud sign-in';
 $('#settings-cloud-launch').textContent='Cloud sign-in';
 $('#native-cloud p').textContent='Claude, GPT, Gemini and Qwen are in the Chat picker. Sign in here if Cloud AI or Qwen Live web asks you to connect. Qwen chat history and photos are never included in lookups.';
}
if(native?.qwenStatus){
 if(native?.qwen9BStatus){
  $('#qwen9b-card').hidden=false;
  $('#qwen9b-install').onclick=()=>{native.downloadQwen9B();updateQwen9B();};
  $('#qwen9b-delete').onclick=()=>{if(busyChat||modelBusy)return;if(native.deleteQwen9B()&&model==='qwen9b'){model='local';store('model',model);if($('#model-choice'))$('#model-choice').value=model;}updateQwen9B();syncWeb();};
  setInterval(()=>{if($('#prefs').open)updateQwen9B();},900);
 }
 $('#qwen-card').hidden=false;
 $('#qwen-install').onclick=()=>{native.downloadQwen();updateQwen();};
 $('#qwen-delete').onclick=()=>{if(busyChat||modelBusy)return;native.deleteQwen();if(model==='qwen'){model='local';store('model',model);if($('#model-choice'))$('#model-choice').value=model;}updateQwen();syncWeb();};
 setInterval(()=>{if($('#prefs').open)updateQwen();},600);
}
try { if(!native&&window.self===window.top&&'serviceWorker' in navigator)navigator.serviceWorker.register('./sw.js').catch(()=>{}); } catch {}
$('body').addEventListener('keydown',e=>{if(e.key==='Escape')closeNav();});
paint();navigate('chat');health();
