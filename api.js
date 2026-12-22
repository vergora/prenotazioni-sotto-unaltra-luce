/* Configurazione di prova e comunicazioni con Supabase. Nessun segreto server nel browser. */
(function(){
'use strict';
const cfg=window.LUCE_CONFIG||{}, demo=cfg.mode!=='supabase';
const ids=window.LUCE_LAYOUT.flatMap(s=>s.rows.flatMap(r=>r.posti.map(n=>s.name+'-'+r.fila+'-'+n)));
const refs=[{id:'one',label:'Componente 1 (demo)'},{id:'two',label:'Componente 2 (demo)'}];
const users={admin:{id:'admin',name:'Amministratore demo',role:'ADMIN'},one:{id:'one',name:'Componente 1 (demo)',role:'MEMBER'},two:{id:'two',name:'Componente 2 (demo)',role:'MEMBER'}};
const storageKey='luce_demo_testori_v2';let ephemeral=[];
function getRows(){try{return JSON.parse(localStorage.getItem(storageKey)||'[]')}catch{return ephemeral}}
function putRows(rows){ephemeral=rows;try{localStorage.setItem(storageKey,JSON.stringify(rows))}catch{}}
function me(t){if(!users[t])throw Error('Accesso non autorizzato');return users[t]}
function occupies(rows,rep){return rows.filter(r=>r.replica===rep&&r.stato==='ATTIVA').flatMap(r=>r.posti.split(','))}
function cfgCheck(){if(!/^https:\/\/[a-z0-9-]+\.supabase\.co$/.test(cfg.supabaseUrl)||!/^sb_publishable_[A-Za-z0-9_-]+$/.test(cfg.publishableKey))throw Error('Configurazione Supabase non valida. Inserire URL e chiave pubblicabile.')}
async function fetchJSON(path,body,token){cfgCheck();const headers={'Content-Type':'application/json','apikey':cfg.publishableKey};if(token)headers.Authorization='Bearer '+token;const result=await fetch(cfg.supabaseUrl+path,{method:'POST',headers,body:JSON.stringify(body)});let j;try{j=await result.json()}catch{throw Error('Risposta non disponibile')}if(!result.ok)throw Error(j.message||j.msg||j.error_description||'Operazione non riuscita');return j;}
async function login(email,password){if(demo){me(email);return email;}const d=await fetchJSON('/auth/v1/token?grant_type=password',{email,password});return d.access_token;}
function logout(token){if(!demo&&token)fetchJSON('/auth/v1/logout',{},token).catch(()=>{});}
function sampleData(rep){if(!['sab','dom'].includes(rep))throw Error('Replica non valida');return {mode:'TEST',occupied:occupies(getRows(),rep),refs,config:{organizer:'Modalità dimostrativa: nessun dato reale.',privacy:'',terms:'',membership:''},bank:{enabled:true,beneficiary:'ASSOCIAZIONE – DEMO',iban:'IBAN DA CONFIGURARE (non effettuare bonifici)'}}}
function demoReserve(d,t){const u=t?me(t):null,rows=getRows(),seats=Array.isArray(d.seats)?[...d.seats].sort():[];const ref=u?.role==='MEMBER'?u.id:d.ref||'';
if(!['sab','dom'].includes(d.replica)||seats.length<1||seats.length>8||new Set(seats).size!==seats.length||seats.some(x=>!ids.includes(x))||!Number.isInteger(d.reduced)||d.reduced<0||d.reduced>seats.length||d.confirm!==true||d.trap||!['TEATRO','BONIFICO'].includes(d.pay)||ref&&!refs.some(r=>r.id===ref))throw Error('Controlla posti, tariffe e condizioni.');
if(d.name!=='Demo'||d.email!=='demo@example.invalid'||d.phone)throw Error('Usa solo i dati fittizi di prova.');
const prev=rows.find(r=>r.request===d.request);if(prev)return {id:prev.id,total:prev.totale_cents,mail:'TEST',bank:prev.modalita==='BONIFICO'?sampleData(d.replica).bank:null};
if(seats.some(x=>occupies(rows,d.replica).includes(x)))throw Error('Posto già occupato. Aggiorna la piantina.');
const now=new Date().toISOString(),r={id:'DEMO-'+crypto.randomUUID().slice(0,8).toUpperCase(),created:now,replica:d.replica,posti:seats.join(','),interi:seats.length-d.reduced,ridotti:d.reduced,totale_cents:seats.length*1500-d.reduced*300,nome:'Demo',email:'demo@example.invalid',telefono:'',referente:ref,modalita:d.pay,stato:'ATTIVA',incassato_cents:0,metodo:'',ritirato:false,email_stato:'TEST',request:d.request,updated:now,nota:''};rows.push(r);putRows(rows);return {id:r.id,total:r.totale_cents,mail:'TEST',bank:d.pay==='BONIFICO'?sampleData(d.replica).bank:null};}
function demoStaff(t){const u=me(t);return {user:u,refs,mode:'TEST',bankEnabled:true,rows:getRows().filter(r=>u.role==='ADMIN'||r.referente===u.id).map(({request,...r})=>r)};}
function demoUpdate(t,c){const u=me(t),rows=getRows(),r=rows.find(r=>r.id===c.id);if(!r||(u.role!=='ADMIN'&&r.referente!==u.id))throw Error('Accesso non autorizzato');if(r.updated!==c.expected)throw Error('Aggiorna i dati');if(r.stato!=='ATTIVA'||!Number.isInteger(c.amount)||c.amount<0||c.amount>r.totale_cents||c.amount>0&&!['CARTA','CONTANTI','BONIFICO'].includes(c.method)||c.picked&&c.amount!==r.totale_cents||u.role!=='ADMIN'&&(c.cancel||c.picked!==r.ritirato)||c.cancel&&(r.incassato_cents||r.ritirato||c.amount))throw Error('Operazione non valida');
Object.assign(r,{incassato_cents:c.amount,metodo:c.amount?c.method:'',ritirato:c.picked,stato:c.cancel?'ANNULLATA':'ATTIVA',referente:u.role==='ADMIN'?c.ref:r.referente,nota:'',updated:new Date().toISOString()});putRows(rows);return true;}
async function call(method,...a){if(demo){switch(method){case 'publicData':return sampleData(a[0]);case 'reserve':return demoReserve(a[0],a[1]);case 'staffData':return demoStaff(a[0]);case 'staffUpdate':return demoUpdate(a[0],a[1]);default:throw Error('Non disponibile in demo');}}
switch(method){case 'publicData':return fetchJSON('/rest/v1/rpc/luce_public_data',{p_replica:a[0]});case 'reserve':return fetchJSON('/rest/v1/rpc/luce_reserve',{p_data:a[0]},a[1]);case 'staffData':return fetchJSON('/rest/v1/rpc/luce_staff_data',{},a[0]);case 'staffUpdate':return fetchJSON('/rest/v1/rpc/luce_staff_update',{p_change:a[1]},a[0]);default:throw Error('Funzione non disponibile');}}
window.Luce={demo,call,login,logout,resetDemo:()=>{if(demo)putRows([])}};
})();
