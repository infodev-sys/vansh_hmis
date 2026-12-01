// UI metadata only. Actual access is always determined by the authenticated database user.
import {roles} from './modules.js';
const groupDefinitions = [
  ['Administration', ['HOSPITAL_ADMIN','BRANCH_ADMIN']],
  ['Clinical & front desk', ['DOCTOR','RECEPTIONIST','NURSE','EMERGENCY_DOCTOR','OT_MANAGER']],
  ['Diagnostics & pharmacy', ['PHARMACIST','LAB_TECHNICIAN','PATHOLOGIST','RADIOLOGIST','RADIOLOGY_TECHNICIAN']],
  ['Finance & operations', ['ACCOUNTANT','HR_MANAGER','PAYROLL_MANAGER','INVENTORY_MANAGER','STORE_MANAGER','EMPLOYEE']],
];
const names = {HR_MANAGER:'HR Manager',OT_MANAGER:'OT Manager',LAB_TECHNICIAN:'Lab Technician'};
export const roleLabel = code => names[code] || code.toLowerCase().split('_').map(w=>w[0].toUpperCase()+w.slice(1)).join(' ');
export function loginGroups(showDemo = false) {
  const used = new Set(groupDefinitions.flatMap(([, codes])=>codes));
  const groups = [...groupDefinitions, ['Other staff',Object.keys(roles).filter(code=>code!=='SUPER_ADMIN'&&!used.has(code))]];
  return groups.map(([name,codes])=>({name,roles:codes.filter(code=>Object.hasOwn(roles,code)).map(code=>({code,label:roleLabel(code),demoEmail:showDemo&&code!=='SUPER_ADMIN'?`${code.toLowerCase()}@demo.invalid`:null}))})).filter(group=>group.roles.length);
}
// Deliberate opt-in; no actual secrets are returned or serialized to the browser.
export function demoDirectoryEnabled(env=process.env) {
  return env.NODE_ENV==='development' && env.DEMO_SEED==='true' && env.SHOW_DEMO_LOGINS==='true';
}
