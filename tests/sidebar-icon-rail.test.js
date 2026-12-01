import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
const read=p=>readFileSync(p,'utf8');
test('collapsed staff layout keeps a real rail and explicitly positions main content',()=>{
 const global=read('app/globals.css'),css=read('components/enterprise-dashboard.css');
 for(const source of [global,css]){
  assert.match(source,/\.workspace\.collapsed\{grid-template-columns:76px minmax\(0,1fr\)\}/);
  assert.doesNotMatch(source,/\.workspace\.collapsed\{grid-template-columns:0 minmax\(0,1fr\)\}/);
  assert.doesNotMatch(source,/\.workspace\.collapsed \.sidebar\{display:none\}/);
 }
 assert.match(css,/\.workspace > \.workspace-main\{grid-column:2;grid-row:1;width:100%;min-width:0\}/);
 assert.match(css,/@media\(max-width:900px\)\{\.workspace > \.workspace-main\{grid-column:1\}\}/);
});
test('desktop rail hides text but preserves labelled navigation and department access',()=>{
 const css=read('components/enterprise-dashboard.css'),shell=read('components/Shell.jsx');
 assert.match(css,/@media screen and \(min-width:901px\)/);
 assert.match(css,/\.workspace\.collapsed \.sidebar\{display:flex;width:76px/);
 assert.match(css,/\.workspace\.collapsed \.side-link-label.*\{display:none\}/);
 assert.match(css,/\.workspace\.collapsed \.side-link svg,\.workspace\.collapsed \.sidebar summary svg\{width:21px;height:21px;flex-shrink:0\}/);
 assert.match(shell,/title=\{label\} aria-label=\{label\}/);
 assert.match(shell,/title="Hospital services" aria-label="Hospital services"/);
 assert.match(shell,/onClick=\{expandDepartment\}/);
 assert.match(shell,/e\.currentTarget\.parentElement\.open=true;setCollapsed\(false\)/);
 assert.match(shell,/window\.innerWidth<=900\)setMobile/);
});
