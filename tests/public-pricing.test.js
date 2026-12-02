import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import {optionalFaqs} from '../lib/public-faq.js';
const read=p=>readFileSync(p,'utf8');
test('public pages and demo seeder no longer depend on subscription plans',()=>{
 for(const p of ['app/(site)/page.jsx','app/(site)/[slug]/page.jsx','app/(site)/sales/page.jsx','app/(site)/sales/[segment]/page.jsx','components/SalesLanding.jsx','database/seed-phase3.js']) assert.doesNotMatch(read(p),/subscriptionPlan|monthlyPaise|annualPaise/);
 for(const p of ['app/(site)/page.jsx','app/(site)/[slug]/page.jsx','components/SalesLanding.jsx']) assert.match(read(p),/Tailored quotation/);
});
test('FAQ reads real database content and only missing optional table is tolerated',async()=>{
 const rows=[{id:1,question:'Question',answer:'Answer'}];
 assert.deepEqual(await optionalFaqs({fAQ:{findMany:async()=>rows}}),rows);
 assert.deepEqual(await optionalFaqs({fAQ:{findMany:async()=>{throw Object.assign(new Error('Missing table'),{code:'P2021'})}}}),[]);
 await assert.rejects(optionalFaqs({fAQ:{findMany:async()=>{throw Object.assign(new Error('Access denied'),{code:'P1010'})}}}),/Access denied/);
 assert.match(read('app/(site)/page.jsx'),/optionalFaqs\(db\)/);
});
