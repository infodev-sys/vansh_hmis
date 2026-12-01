import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
const read=p=>readFileSync(p,'utf8');
test('enterprise design is loaded on every staff dashboard route',()=>{
 assert.match(read('app/dashboard/layout.jsx'),/enterprise-dashboard\.css/);
 const css=read('components/enterprise-dashboard.css');
 for(const selector of ['.workspace .welcome-banner','.workspace .records-panel','.workspace .department-hero','.workspace .saas-hero','.workspace .modal','.workspace .account-grid','.dark .workspace']) assert.ok(css.includes(selector),selector);
 assert.match(css,/@media\(max-width:700px\)/);
 assert.match(css,/@media print/);
});
test('new dashboard metrics use API data and retain permission checks',()=>{
 const src=read('components/Dashboard.jsx');
 assert.match(src,/fetch\('\/api\/dashboard\?branchId='/);
 assert.match(src,/heroStats=data\?/);
 assert.match(src,/data\[k\]!=null&&can\(user,m\)/);
 assert.match(src,/trend\?\.reduce/);
 assert.match(src,/number\(data\[key\]/);
});
test('record summary derives totals and page rows from existing API response',()=>{
 const src=read('components/ModuleTable.jsx');
 assert.match(src,/directory-insights/);
 assert.match(src,/data\?data\.total\.toLocaleString/);
 assert.match(src,/data\?data\.rows\.length/);
 assert.match(src,/\/api\/reports\//);
});
test('patient dashboard design is scoped to authenticated portal',()=>{
 const css=read('components/auth-frame.css');
 assert.match(css,/\.portal-main \.saas-metric/);
 assert.match(read('components/PatientPortal.jsx'),/return <main className="portal-main">/);
});
