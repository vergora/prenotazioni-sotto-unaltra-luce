// Test JS della demo; non esegue SQL né richieste di rete.
const fs=require('node:fs'),vm=require('node:vm'),crypto=require('node:crypto'),assert=require('node:assert/strict');
const storage=new Map(), ctx={window:{LUCE_CONFIG:{mode:'demo'}},crypto,localStorage:{getItem:k=>storage.get(k),setItem:(k,v)=>storage.set(k,v)},console};vm.createContext(ctx);vm.runInContext(fs.readFileSync(__dirname+'/../public/layout.js','utf8'),ctx);vm.runInContext(fs.readFileSync(__dirname+'/../public/api.js','utf8'),ctx);
(async()=>{const L=ctx.window.Luce;const counts=ctx.window.LUCE_LAYOUT.map(s=>s.rows.reduce((a,r)=>a+r.posti.length,0));assert.equal(JSON.stringify(counts),'[68,68,68,75]');let u=await L.login('admin','');let member=await L.login('one','');let other=await L.login('two','');const d={replica:'sab',seats:['A-1-1','A-1-3'],reduced:1,name:'Demo',email:'demo@example.invalid',phone:'',ref:'one',pay:'TEATRO',confirm:true,trap:'',request:crypto.randomUUID()};
assert.equal((await L.call('reserve',d)).total,2700);assert.equal((await L.call('publicData','sab')).occupied.length,2);
assert.equal((await L.call('reserve',d)).total,2700);await assert.rejects(L.call('reserve',{...d,request:crypto.randomUUID()}),/occupato/);
await assert.rejects(L.call('reserve',{...d,replica:'dom',email:'persona@example.com',request:crypto.randomUUID()}),/fittizi/);
await L.call('reserve',{...d,replica:'dom',request:crypto.randomUUID()});
assert.equal((await L.call('staffData',u)).rows.length,2);assert.equal((await L.call('staffData',member)).rows.length,2);assert.equal((await L.call('staffData',other)).rows.length,0);
const b=(await L.call('staffData',u)).rows[0];const c={id:b.id,expected:b.updated,amount:2700,method:'CARTA',picked:false,cancel:false,ref:'one',note:'non memorizzare'};
await assert.rejects(L.call('staffUpdate',other,c),/autorizzato/);await L.call('staffUpdate',member,c);assert.equal((await L.call('staffData',u)).rows[0].incassato_cents,2700);assert.equal((await L.call('staffData',u)).rows[0].nota,'');
L.resetDemo();assert.equal((await L.call('staffData',u)).rows.length,0);console.log('OK: demo, tariffe, idempotenza, conflitto, privacy, ruoli, incasso e reset');})().catch(e=>{console.error(e);process.exit(1)});
