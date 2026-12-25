// Evaluated by Android on the pinned Perplexity artifact page only.
(() => {
  if(!['https://www.perplexity.ai','https://perplexity.ai'].includes(location.origin)||
     !/^\/computer\/a\/(?:643680f0-e2cc-4908-b53d-ce82fbb5d232|morrow-studio-ZDaA8OLMSQi1Pc6C\.7XSMg)\/?$/.test(location.pathname))return;
  if (window.__morrowMobile) return;
  const key64='MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAkSGQU0M5+JwWYFTVED20o8rS7rYmkNoOcelniopbCKo7vWmHDeHMvP9Z1DFulwzBAPmZ2zk/7ZszvHqJ0zFLFDxolmFIov1C1OO58DyiXIb6/4g5OOod2g1zO/jZCwbTA3xwhEfGu0p8fOdWADALEK0LydTKN5nfuVJLU7eTGYakKdXD67MAow6PMTv/pWTjrnKfjQ1/t/xAiXlJLpKAonNmfsQlTxvo1FNgqeLX0huTpJjCKBJBJUyWBDD+gZ4jVo/ZwwPhapGDb3Th2ZiOhgnQb8g+t0HFrouF5yKz9HY9pccGiHEVyIJd28XA/DOz/pqhJ7sixMflKzrNw1r9mQIDAQAB';
  const decode=s=>Uint8Array.from(atob(s),x=>x.charCodeAt(0));
  const format=s=>new TextEncoder().encode('morrow-mobile-proof-v1:'+s);
  const algo={name:'RSASSA-PKCS1-v1_5',hash:'SHA-256'};
  const key=crypto.subtle.importKey('spki',decode(key64),algo,false,['verify']);
  const seen=new WeakSet(), pending=new Map(), replies=new Map();
  let peer=null, challenge='', probed=0;
  function frames(){
    return [...document.querySelectorAll('iframe')].filter(f=>{
      try{
        const u=new URL(f.src,location.href);
        return u.protocol==='https:'&&(u.hostname==='sites.pplx.app'||u.hostname.endsWith('.pplx.app')||u.origin===location.origin);
      }catch{return false;}
    });
  }
  function discover(){
    if(peer || Date.now()-probed<1600)return;
    probed=Date.now();
    if(!challenge)challenge=Array.from(crypto.getRandomValues(new Uint8Array(24)),b=>b.toString(16).padStart(2,'0')).join('');
    for (const f of frames()){
      if(!seen.has(f)){seen.add(f);f.addEventListener('load',()=>{
        if(peer?.frame===f){peer.port.close();peer=null;challenge='';probed=0;}
      });}
      // Only a random challenge crosses an opaque sandbox via window messaging.
      // Prompts and photos travel only over a port after its proof verifies.
      f.contentWindow.postMessage({type:'morrow-mobile-probe-v1',challenge},'*');
    }
    window.postMessage({type:'morrow-mobile-probe-v1',challenge},location.origin);
  }
  window.addEventListener('message',async e=>{
    const data=e.data, port=e.ports[0];
    if(!port||data?.type!=='morrow-mobile-ready-v1'||!challenge||data.challenge!==challenge)return;
    const frame=e.source===window?null:frames().find(f=>f.contentWindow===e.source);
    if(e.source!==window&&!frame){port.close();return;}
    const expected=challenge;
    let verified=false;
    try {verified=await crypto.subtle.verify(algo,await key,decode(data.proof),format(expected));}catch{}
    if(!verified||peer||challenge!==expected||(frame&&!frame.isConnected)){port.close();return;}
    peer={port,frame};challenge='';
    port.onmessage=event=>{
      const {id,value}=event.data||{};
      if(pending.get(id)!==port)return;
      pending.delete(id);replies.set(id,value);setTimeout(()=>replies.delete(id),120000);
    };
  });
  window.__morrowMobile={
    ready(){if(peer?.frame&&!peer.frame.isConnected){peer.port.close();peer=null;}discover();return Boolean(peer);},
    send(id,path,body){
      if(!peer || pending.size>=3)return false;
      pending.set(id,peer.port);
      setTimeout(()=>pending.delete(id),115000);
      peer.port.postMessage({id,path,body});
      return true;
    },
    take(id){const reply=replies.get(id);replies.delete(id);return reply||null;}
  };
})();
