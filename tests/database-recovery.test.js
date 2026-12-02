import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import {optionalWebsitePage,optionalTestimonials} from '../lib/public-cms.js';
import {auditSchema} from '../lib/database-audit.js';
const error=code=>Object.assign(new Error(code),{code});
test('published CMS records remain database driven',async()=>{
  const page={title:'Hospital'};
  assert.equal(await optionalWebsitePage({websitePage:{findFirst:async args=>{assert.deepEqual(args,{where:{slug:'home',published:true}});return page;}}},'home'),page);
  const rows=[{id:1}];
  assert.equal(await optionalTestimonials({testimonial:{findMany:async args=>{assert.deepEqual(args,{where:{verified:true}});return rows;}}}),rows);
});
test('missing optional public tables fall back but other errors propagate',async()=>{
  for(const [fn,delegate,method,fallback] of [[optionalWebsitePage,'websitePage','findFirst',null],[optionalTestimonials,'testimonial','findMany',[]]]){
    const client=code=>({[delegate]:{[method]:async()=>{throw error(code);}}});
    assert.deepEqual(await fn(client('P2021'),'home'),fallback);
    for(const code of ['P2022','P1001','P1010'])await assert.rejects(fn(client(code),'home'),{code});
  }
});
test('all four public page routes use optional CMS reads',()=>{
  for(const p of ['app/(site)/page.jsx','app/(site)/[slug]/page.jsx','app/(site)/sales/page.jsx','app/(site)/sales/[segment]/page.jsx']){
    const s=readFileSync(p,'utf8');assert.match(s,/optionalWebsitePage\(db,/);assert.doesNotMatch(s,/db\.websitePage\.findFirst/);
  }
  assert.match(readFileSync('app/(site)/page.jsx','utf8'),/optionalTestimonials\(db\)/);
});
test('database audit identifies missing tables and fields and respects mapped names',()=>{
 const models=[{name:'Patient',fields:[{name:'id',kind:'scalar'},{name:'name',kind:'scalar',dbName:'full_name'},{name:'visits',kind:'object'}]},{name:'WebsitePage',dbName:'cms',fields:[{name:'id',kind:'scalar'}]}];
 const columns=[{tableName:'patient',columnName:'ID'}];
 assert.deepEqual(auditSchema(models,columns,true),{expectedTables:2,missingTables:['cms'],missingColumns:['Patient.full_name']});
 assert.deepEqual(auditSchema(models,columns,false).missingTables,['Patient','cms']);
 assert.deepEqual(auditSchema(models,[...columns,{tableName:'patient',columnName:'full_name'},{tableName:'cms',columnName:'id'}],true).missingColumns,[]);
});
