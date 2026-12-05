(async()=>{
 if(!window.supabase || !window.SUPABASE_URL || window.SUPABASE_URL.startsWith("PASTE_")) return;
 const db=window.supabase.createClient(window.SUPABASE_URL,window.SUPABASE_ANON_KEY);
 const {data}=await db.from('projects').select('id,title,description,tech,link').order('created_at',{ascending:false});
 if(data?.length){document.getElementById('projectList').innerHTML=data.map(p=>`<article class="card"><h3>${esc(p.title)}</h3><p>${esc(p.description||'')}</p><small>${esc(p.tech||'')}</small>${p.link?`<p><a href="${safeUrl(p.link)}" target="_blank" rel="noreferrer">View project ↗</a></p>`:''}</article>`).join('')}
 function esc(s){return String(s??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]))}
 function safeUrl(s){try{let u=new URL(s);return ['http:','https:'].includes(u.protocol)?u.href:'#'}catch{return '#'}}
})();