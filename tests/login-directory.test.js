import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import {roles} from '../lib/modules.js';
import {loginGroups,demoDirectoryEnabled} from '../lib/login-directory.js';
const read=p=>readFileSync(p,'utf8');
test('all hospital staff roles listed once; legacy platform role hidden',()=>{
 const list=loginGroups().flatMap(g=>g.roles);assert.equal(list.length,18);assert.deepEqual(list.map(r=>r.code).sort(),Object.keys(roles).filter(r=>r!=='SUPER_ADMIN').sort());assert.ok(list.every(r=>r.demoEmail===null));
});
test('demo email display requires explicit development opt-in',()=>{
 const env={NODE_ENV:'development',DEMO_SEED:'true',SHOW_DEMO_LOGINS:'true'};
 assert.equal(demoDirectoryEnabled(env),true);for(const [k,v] of [['NODE_ENV','production'],['NODE_ENV','test'],['DEMO_SEED','false'],['SHOW_DEMO_LOGINS','false']])assert.equal(demoDirectoryEnabled({...env,[k]:v}),false);
 const demo=loginGroups(true).flatMap(g=>g.roles);assert.equal(demo.find(r=>r.code==='SUPER_ADMIN'),undefined);assert.ok(demo.filter(r=>r.code!=='SUPER_ADMIN').every(r=>r.demoEmail===r.code.toLowerCase()+'@demo.invalid'));
 assert.ok(demo.every(r=>!Object.hasOwn(r,'password')));
});
test('selected role is UI metadata only; actual login retains server authorization',()=>{
 const hub=read('components/LoginHub.jsx');assert.match(hub,/defaultEmail=\{selected\?\.demoEmail/);assert.match(hub,/aria-pressed=/);assert.match(hub,/\/patient-portal\?demo=1/);
 const form=read('components/PublicForms.jsx');assert.match(form,/fetch\('\/api\/auth\/login'/);assert.match(form,/router.replace\('\/dashboard'\)/);assert.match(form,/defaultValues:\{email:defaultEmail,password:''\}/);assert.doesNotMatch(form,/register\('role'\)/);
 const patient=read('app/(site)/patient-portal/page.jsx');assert.match(patient,/demoDirectoryEnabled\(\)&&query\?\.demo==='1'/);
});
test('staff and patient sign-out return to the central login page',()=>{
 for(const p of ['components/Shell.jsx','components/PatientPortal.jsx'])assert.match(read(p),/router.replace\('\/login'\)/);
 assert.match(read('app/dashboard/layout.jsx'),/redirect\('\/login'\)/);
});
