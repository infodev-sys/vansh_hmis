import {test} from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import {spawnSync} from 'node:child_process';
import {createRequire} from 'node:module';
const {normalize}=createRequire(import.meta.url)('../scripts/hostinger-compat.cjs');
function fixture(t,name='generator-function',nested=false) {
  const root=fs.mkdtempSync(path.join(os.tmpdir(),'hmis-compat-')); t.after(()=>fs.rmSync(root,{recursive:true,force:true}));
  const parent=nested?path.join(root,'node_modules','parent','node_modules'):path.join(root,'node_modules');
  const dir=path.join(parent,name);fs.mkdirSync(dir,{recursive:true});
  fs.writeFileSync(path.join(dir,'package.json'),JSON.stringify({name,version:'2.0.1',exports:{'.':[{'module-sync':'./require.mjs',import:'./index.mjs',default:'./index.js'},'./index.js'],'./package.json':'./package.json'}}));
  fs.writeFileSync(path.join(dir,'index.js'),'module.exports = Object.getPrototypeOf(function*(){}).constructor;');
  fs.writeFileSync(path.join(dir,'index.mjs'),'import value from "./index.js"; export default value;');
  return {root,dir,cwd:path.dirname(parent)};
}
const run=(cwd,source)=>spawnSync(process.execPath,['-e',source],{cwd,encoding:'utf8',env:{...process.env,NODE_OPTIONS:''}});
test('missing require.mjs reproduces on module-sync runtime and compatibility patch restores require/import',t=>{
  const f=fixture(t); const before=run(f.cwd,"require('generator-function')");
  if (process.features.require_module) {assert.notEqual(before.status,0);assert.match(before.stderr,/require\.mjs/);}
  assert.deepEqual(normalize(path.join(f.root,'node_modules')),{found:1,changed:1});
  const after=run(f.cwd,"const a=require('generator-function'); import('generator-function').then(b=>{if(typeof a!=='function'||a!==b.default)process.exit(2)})");assert.equal(after.status,0,after.stderr);
  assert.deepEqual(normalize(path.join(f.root,'node_modules')),{found:1,changed:0});
});
test('nested dependencies are handled without replacing their implementation',t=>{
  const f=fixture(t,'async-function',true); const original=fs.readFileSync(path.join(f.dir,'index.js'),'utf8');
  assert.equal(normalize(path.join(f.root,'node_modules')).changed,1);
  assert.equal(fs.readFileSync(path.join(f.dir,'index.js'),'utf8'),original);
  assert.equal(run(f.cwd,"require('async-function')").status,0);
});
test('unexpected upstream export layout fails safely',t=>{
  const f=fixture(t); const file=path.join(f.dir,'package.json');const data=JSON.parse(fs.readFileSync(file));data.exports['.'][0].default='./other.js';fs.writeFileSync(file,JSON.stringify(data));
  assert.throws(()=>normalize(path.join(f.root,'node_modules')),/Unexpected export layout/);
  assert.equal(JSON.parse(fs.readFileSync(file)).exports['.'][0]['module-sync'],'./require.mjs');
});
