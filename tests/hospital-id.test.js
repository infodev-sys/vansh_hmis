import test from 'node:test';
import assert from 'node:assert/strict';
import {installationHospital,belongsToHospital} from '../lib/single-hospital.js';
import {staffErrorCode} from '../lib/staff-access.js';
import {makeClient} from '../lib/mysql-adapter.js';
const h={id:1,code:'DEMO',name:'Fictional hospital',active:1};
const second={id:2,code:'OTHER',name:'Another fictional hospital',active:1};
function fake(rows){return makeClient({execute:async(sql,params)=>{assert.match(sql,/ FROM `Hospital`/);let result=rows;if(sql.includes('`t0`.`id` = ?'))result=rows.filter(r=>r.id===params[0]);if(sql.includes('`t0`.`code` = ?'))result=rows.filter(r=>r.code.toLowerCase()===params[0].toLowerCase());return [result.slice(0,sql.endsWith('LIMIT 1')?1:2)];}});}
test('explicit ID works with legacy code mismatch and quoted hosting values',async()=>{const selected=await installationHospital(fake([h,second]),{HOSPITAL_ID:'"1"',HOSPITAL_CODE:'WRONG'});assert.equal(selected.id,1);assert.equal(selected.active,true);assert.ok(belongsToHospital({hospitalId:1},selected));assert.equal(belongsToHospital({hospitalId:2},selected),false);});
test('invalid or missing ID fails closed, including when code is valid',async()=>{for(const [id,code] of [['0','HOSPITAL_ID_INVALID'],['1.0','HOSPITAL_ID_INVALID'],['x','HOSPITAL_ID_INVALID'],['3','HOSPITAL_ID_NOT_FOUND']])await assert.rejects(installationHospital(fake([h]),{HOSPITAL_ID:id,HOSPITAL_CODE:'DEMO'}),e=>staffErrorCode(e)===code);});
test('inactive hospital is never selected by ID',async()=>{await assert.rejects(installationHospital(fake([{...h,active:0}]),{HOSPITAL_ID:'1'}),e=>staffErrorCode(e)==='HOSPITAL_SELECTED_INACTIVE');});
test('quoted hospital code works; incorrect code and ambiguity remain rejected',async()=>{assert.equal((await installationHospital(fake([h]),{HOSPITAL_CODE:'"DEMO"'})).id,1);for(const [rows,env,code] of [[[h],{HOSPITAL_CODE:'WRONG'},'HOSPITAL_CODE_NOT_FOUND'],[[h],{HOSPITAL_CODE:'demo'},'HOSPITAL_CODE_MISMATCH'],[[h,second],{},'HOSPITAL_SELECTION_AMBIGUOUS'],[[],{},'HOSPITAL_TABLE_EMPTY']])await assert.rejects(installationHospital(fake(rows),env),e=>staffErrorCode(e)===code);});
