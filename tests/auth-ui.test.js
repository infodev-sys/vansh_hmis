import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
const read = path => readFileSync(path,'utf8');
test('both sign-in routes use the shared premium auth layout',()=>{
  assert.match(read('app/(site)/login/page.jsx'), /<LoginHub /);
  assert.match(read('components/LoginHub.jsx'), /<AuthFrame mode="staff"/);
  const patient=read('components/PatientPortal.jsx');
  assert.match(patient, /if\(!data\)return <AuthFrame mode="patient"/);
  assert.match(patient, /if\(data.mustChange\)return <AuthFrame mode="patient"/);
  assert.match(patient, /return <main className="portal-main">/);
});
test('auth background has distinct photos and bundled fallback; layout adapts for mobile',()=>{
  const css=read('components/auth-frame.css');
  assert.match(css,/\.auth-staff\s*\{\s*--auth-photo:\s*var\(--photo-team\)/);
  assert.match(css,/\.auth-patient\s*\{\s*--auth-photo:\s*var\(--photo-care\)/);
  assert.match(css,/var\(--photo-fallback\)/);
  assert.match(css,/@media\(max-width: 720px\)/);
  assert.match(read('public/images/hospital-hero-fallback.svg'),/<svg/);
});
test('staff and patient authentication calls remain separate',()=>{
  assert.match(read('components/PublicForms.jsx'), /fetch\('\/api\/auth\/login'/);
  const portal=read('components/PatientPortal.jsx');
  assert.match(portal,/fetch\('\/api\/saas\/patient\/'\+action/);
  for(const action of ['login','password']) assert.ok(portal.includes(`submit('${action}',e)`));
  assert.ok(portal.includes("request('logout',{})"));
  assert.ok(portal.includes("request('record',{releaseId:r.id})"));
});
