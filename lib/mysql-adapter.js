import { models } from './mysql-schema.js';
const own=(x,k)=>Object.prototype.hasOwnProperty.call(x,k);
const obj=x=>x!==null&&typeof x==='object'&&!Array.isArray(x)&&!(x instanceof Date)&&!Buffer.isBuffer(x)&&!(typeof x.toFixed==='function');
const ident=x=>'`'+x+'`'; // all identifiers below originate from validated schema metadata
const bad=x=>{throw new Error('Unsupported SQL data access: '+x)};
const model=m=>models[m]||bad('model '+m);
const field=(m,k)=>own(model(m).fields,k)?ident(k):bad(m+'.'+k);
const binding=x=>x instanceof Date?x:typeof x==='boolean'?Number(x):x&&typeof x.toFixed==='function'&&typeof x==='object'?x.toString():x;
const qualify=(m,k,a)=>ident(a)+'.'+field(m,k);
export function compileWhere(m,where={},alias='t0',ctx={params:[],i:0}){
 if(!obj(where))bad('invalid filter');const parts=[];
 const add=x=>{ctx.params.push(binding(x));return '?'};
 const scalar=(col,value)=>{
  if(value===null)return col+' IS NULL';
  if(!obj(value))return col+' = '+add(value);
  const p=[];for(const [op,v] of Object.entries(value)){
   if(v===undefined)bad('undefined filter');
   if(op==='equals')p.push(scalar(col,v));
   else if(op==='not')p.push(v===null?col+' IS NOT NULL':'NOT ('+scalar(col,v)+')');
   else if(['lt','lte','gt','gte'].includes(op))p.push(col+' '+({lt:'<',lte:'<=',gt:'>',gte:'>='}[op])+' '+add(v));
   else if(op==='in'||op==='notIn'){if(!Array.isArray(v)||v.some(a=>a==null||obj(a)))bad('invalid IN filter');p.push(v.length?col+(op==='in'?' IN (':' NOT IN (')+v.map(add).join(',')+')':op==='in'?'0=1':'1=1');}
   else if(op==='contains')p.push(col+' LIKE '+add('%'+String(v).replace(/[!%_]/g,x=>'!'+x)+'%')+" ESCAPE '!'");
   else bad('operator '+op);
  }return p.length?'('+p.join(' AND ')+')':bad('empty scalar filter');
 };
 for(const [k,v] of Object.entries(where)){
  if(v===undefined)bad('undefined filter '+m+'.'+k);
  if(['OR','AND','NOT'].includes(k)){const a=Array.isArray(v)?v:[v];const p=a.map(w=>compileWhere(m,w,alias,ctx).sql);parts.push(k==='OR'?'('+ (p.join(' OR ')||'0=1')+')':k==='NOT'?'('+ (p.map(x=>'NOT ('+x+')').join(' AND ')||'1=1')+')':'('+ (p.join(' AND ')||'1=1')+')');continue;}
  const meta=model(m);if(own(meta.fields,k)){parts.push(scalar(qualify(m,k,alias),v));continue;}
  if(own(meta.relations,k)){
   const r=meta.relations[k],a='t'+(++ctx.i),join=qualify(r.model,r.remote,a)+' = '+qualify(m,r.local,alias);
   let inner=v,neg=false;if(!obj(v))bad('invalid relation filter');
   if(own(v,'is')||own(v,'some')||own(v,'isNot')||own(v,'none')){const keys=Object.keys(v);if(keys.length!==1)bad('multiple relation operators');const key=keys[0];neg=key==='isNot'||key==='none';inner=v[key];if(inner===null){neg=!neg;inner={};}}
   const sub=compileWhere(r.model,inner,a,ctx).sql;parts.push((neg?'NOT ':'')+'EXISTS (SELECT 1 FROM '+ident(r.model)+' '+ident(a)+' WHERE '+join+' AND '+sub+')');continue;
  }
  const unique=meta.unique.find(u=>u.join('_')===k&&u.length>1);if(unique&&obj(v)&&Object.keys(v).length===unique.length&&unique.every(f=>own(v,f))){for(const f of unique)parts.push(scalar(qualify(m,f,alias),v[f]));continue;}
  bad('unknown filter '+m+'.'+k);
 }return {sql:parts.length?'('+parts.join(' AND ')+')':'1=1',params:ctx.params};
}
const allowed=(o,keys)=>{for(const k of Object.keys(o))if(!keys.includes(k))bad('option '+k)};
const integer=(x)=>{if(!Number.isSafeInteger(x)||x<0)bad('invalid limit');return x};
const convert=(m,row)=>Object.fromEntries(Object.entries(row).map(([k,v])=>[k,model(m).fields[k]?.type==='Boolean'&&v!==null?!!v:v]));
function uniqueFilter(m,w){if(!obj(w)||!Object.keys(w).length)bad('missing unique filter');if(![['id'],...model(m).unique].some(u=>u.length===1?own(w,u[0])&&!obj(w[u[0]])&&w[u[0]]!=null:own(w,u.join('_'))&&u.every(k=>w[u.join('_')]?.[k]!=null&&!obj(w[u.join('_')][k]))))bad('unique key required');}
const errors={ER_NO_SUCH_TABLE:'P2021',ER_BAD_FIELD_ERROR:'P2022',ER_DUP_ENTRY:'P2002',ER_LOCK_DEADLOCK:'P2034',ER_LOCK_WAIT_TIMEOUT:'P2034',ER_NO_REFERENCED_ROW_2:'P2003',ER_ROW_IS_REFERENCED_2:'P2003'};
export function makeClient(executor,{pool=executor,inTransaction=false}={}){
 const run=async(sql,params=[])=>{try{const [result]=await executor.execute(sql,params.map(binding));return result;}catch(e){if(errors[e.code]){const error=new Error('Database operation failed: '+errors[e.code]);error.code=errors[e.code];error.cause=e;throw error;}throw e;}};
 const find=async(m,o={})=>{
  allowed(o,['where','orderBy','take','skip','select','include']);const w=compileWhere(m,o.where);const meta=model(m);
  if(o.select&&o.include)bad('select and include together');const projection=o.select||o.include||{};for(const k of Object.keys(projection))if(!own(meta.fields,k)&&!own(meta.relations,k))bad('unknown projection '+k);
  const cols=o.select?[...new Set(Object.entries(o.select).filter(([,v])=>v).map(([k])=>own(meta.fields,k)?k:meta.relations[k].local))]:Object.keys(meta.fields);
  if(!cols.length)bad('empty projection'); // explicit column allowlist
  let sql='SELECT '+cols.map(k=>qualify(m,k,'t0')).join(',')+' FROM '+ident(m)+' `t0` WHERE '+w.sql;
  if(o.orderBy){const order=(Array.isArray(o.orderBy)?o.orderBy:[o.orderBy]).flatMap(x=>Object.entries(x).map(([k,v])=>{if(!['asc','desc'].includes(v))bad('sort');return qualify(m,k,'t0')+' '+v.toUpperCase()}));if(order.length)sql+=' ORDER BY '+order.join(',');}
  if(o.take!==undefined)sql+=' LIMIT '+integer(o.take);else if(o.skip!==undefined)sql+=' LIMIT 18446744073709551615';if(o.skip!==undefined)sql+=' OFFSET '+integer(o.skip);
  const rows=(await run(sql,w.params)).map(r=>convert(m,r));
  return Promise.all(rows.map(async row=>{const out=o.select?{}:{...row};for(const [k,v] of Object.entries(projection)){if(!v)continue;if(own(meta.fields,k)){if(v!==true)bad('scalar projection');if(o.select)out[k]=row[k];continue;}const r=meta.relations[k];if(row[r.local]==null){out[k]=r.many?[]:null;continue;}const opts=v===true?{}:v;const child=await find(r.model,{...opts,where:{AND:[{[r.remote]:row[r.local]},opts.where||{}]},...(!r.many?{take:1}:{})});out[k]=r.many?child:child[0]||null;}return out;}));
 };
 const first=async(m,o={})=>(await find(m,{...o,take:1}))[0]||null;
 const notFound=()=>{const e=new Error('Record not found');e.code='P2025';throw e};
 const writeData=(m,data,update)=>{if(!obj(data))bad('invalid write');const d={...data};for(const [k,v] of Object.entries(d)){field(m,k);if(v===undefined)delete d[k];}for(const [k,f] of Object.entries(model(m).fields))if(f.updated&&!own(d,k))d[k]=new Date();return d;};
 const insert=async(m,data)=>{const d=writeData(m,data,false);const keys=Object.keys(d);for(const v of Object.values(d))if(obj(v))bad('nested create');return run('INSERT INTO '+ident(m)+' ('+keys.map(k=>field(m,k)).join(',')+') VALUES ('+keys.map(()=>'?').join(',')+')',Object.values(d));};
 const change=async(m,where,data)=>{const d=writeData(m,data,true),params=[],sets=[];for(const [k,v] of Object.entries(d)){const f=field(m,k);if(k==='id')bad('id update');if(obj(v)){const ks=Object.keys(v);if(ks.length!==1||!['increment','decrement','set'].includes(ks[0]))bad('nested update');const op=ks[0];sets.push(f+' = '+(op==='set'?'':f+(op==='increment'?' + ':' - '))+'?');params.push(v[op]);}else{sets.push(f+' = ?');params.push(v);}}if(!sets.length)return {count:0};const w=compileWhere(m,where);const res=await run('UPDATE '+ident(m)+' `t0` SET '+sets.join(',')+' WHERE '+w.sql,[...params,...w.params]);return {count:res.affectedRows};};
 const atomic=fn=>inTransaction?fn(client):client.$transaction(fn,{isolationLevel:'Serializable'});
 const delegates={};for(const m of Object.keys(models))delegates[m[0].toLowerCase()+m.slice(1)]={
  findMany:o=>find(m,o),findFirst:o=>first(m,o),findUnique:o=>{uniqueFilter(m,o.where);return first(m,o)},
  count:async(o={})=>{allowed(o,['where']);const w=compileWhere(m,o.where);return Number((await run('SELECT COUNT(*) AS n FROM '+ident(m)+' `t0` WHERE '+w.sql,w.params))[0].n);},
  aggregate:async(o)=>{allowed(o,['where','_sum']);const keys=Object.keys(o._sum||{});if(!keys.length)bad('empty sum');const w=compileWhere(m,o.where);return {_sum:(await run('SELECT '+keys.map(k=>'SUM('+field(m,k)+') AS '+field(m,k)).join(',')+' FROM '+ident(m)+' `t0` WHERE '+w.sql,w.params))[0]};},
  create:o=>{allowed(o,['data','select','include']);return atomic(async c=>{const id=await c.$insert(m,o.data);return c[m[0].toLowerCase()+m.slice(1)].findUnique({where:{id},...(o.select?{select:o.select}:{}),...(o.include?{include:o.include}:{})});});},
  update:o=>{allowed(o,['where','data','select','include']);uniqueFilter(m,o.where);return atomic(async c=>{const d=c[m[0].toLowerCase()+m.slice(1)],r=await d.findFirst({where:o.where});if(!r)notFound();await c.$change(m,{id:r.id},o.data);return d.findUnique({where:{id:r.id},...(o.select?{select:o.select}:{}),...(o.include?{include:o.include}:{})});});},
  updateMany:o=>{allowed(o,['where','data']);if(!o.where||!Object.keys(o.where).length)bad('unscoped update');return change(m,o.where,o.data);},
  deleteMany:async o=>{allowed(o,['where']);if(!o.where||!Object.keys(o.where).length)bad('unscoped delete');const w=compileWhere(m,o.where);return {count:(await run('DELETE `t0` FROM '+ident(m)+' `t0` WHERE '+w.sql,w.params)).affectedRows};},
  delete:o=>{allowed(o,['where']);uniqueFilter(m,o.where);return atomic(async c=>{const d=c[m[0].toLowerCase()+m.slice(1)],r=await d.findFirst({where:o.where});if(!r)notFound();await d.deleteMany({where:{id:r.id}});return r;});},
  upsert:o=>{allowed(o,['where','create','update']);uniqueFilter(m,o.where);return atomic(async c=>{const d=c[m[0].toLowerCase()+m.slice(1)],r=await d.findFirst({where:o.where});return r?(Object.keys(o.update).length?d.update({where:{id:r.id},data:o.update}):r):d.create({data:o.create});});}
 };
 const client={...delegates,$insert:async(m,d)=>{const result=await insert(m,d);return d.id??result.insertId;},$change:change,$queryRaw:(strings,...args)=>run(strings.join('?'),args),$queryRawUnsafe:(sql,...args)=>run(sql,args),$disconnect:()=>pool.end(),$transaction:async(fn,opts={})=>{if(inTransaction)bad('nested transaction');if(typeof fn!=='function')bad('transaction callback required');const isolation=({Serializable:'SERIALIZABLE',RepeatableRead:'REPEATABLE READ',ReadCommitted:'READ COMMITTED'})[opts.isolationLevel||'Serializable'];if(!isolation)bad('isolation level');const conn=await pool.getConnection();try{await conn.query('SET TRANSACTION ISOLATION LEVEL '+isolation);await conn.beginTransaction();const result=await fn(makeClient(conn,{pool,inTransaction:true}));await conn.commit();return result;}catch(e){await conn.rollback();throw e;}finally{conn.release();}}};return client;
}
