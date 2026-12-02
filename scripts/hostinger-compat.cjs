'use strict';
// Target only the three known packages and their known export layout.
const fs = require('node:fs');
const path = require('node:path');
const names = new Set(['generator-function', 'async-function', 'async-generator-function']);
function normalize(root) {
  const seen = new Set();
  let found = 0, changed = 0;
  function modules(dir) {
    if (!fs.existsSync(dir)) return;
    const real = fs.realpathSync(dir);
    if (seen.has(real)) return;
    seen.add(real);
    for (const e of fs.readdirSync(dir, {withFileTypes:true})) {
      if (!e.isDirectory() || e.name.startsWith('.')) continue;
      const p = path.join(dir,e.name);
      if (e.name.startsWith('@')) {
        for (const scoped of fs.readdirSync(p,{withFileTypes:true})) if (scoped.isDirectory()) pkg(path.join(p,scoped.name));
      } else pkg(p);
    }
  }
  function pkg(dir) {
    if (names.has(path.basename(dir))) {
      const file = path.join(dir,'package.json');
      const data = JSON.parse(fs.readFileSync(file,'utf8'));
      if (!names.has(data.name)) throw new Error(`Unexpected package at ${dir}`);
      found++;
      const entry = data.exports?.['.'];
      const conditions = Array.isArray(entry) ? entry : [entry];
      let dirty = false;
      for (const item of conditions) {
        if (!item || typeof item !== 'object' || Array.isArray(item) || !Object.hasOwn(item,'module-sync')) continue;
        if (item['module-sync'] !== './require.mjs' || item.default !== './index.js' || data.type === 'module' || !fs.existsSync(path.join(dir,'index.js'))) {
          throw new Error(`Unexpected export layout for ${data.name}@${data.version}; refusing automatic change`);
        }
        delete item['module-sync'];
        dirty = true;
      }
      if (dirty) {
        fs.writeFileSync(file,JSON.stringify(data,null,2)+'\n');
        changed++;
        console.log(`[hmis-compat] ${data.name}@${data.version}: removed module-sync preference; existing CommonJS fallback retained`);
      }
    }
    modules(path.join(dir,'node_modules'));
  }
  modules(root);
  console.log(`[hmis-compat] ${root}: ${found} target packages found, ${changed} updated`);
  return {found,changed};
}
module.exports = {normalize};
if (require.main === module) {
  const root = path.resolve(__dirname,'..');
  const after = process.argv.includes('--after-build');
  if (after) {
    const standalone = path.join(root,'.next','standalone');
    if (fs.existsSync(standalone)) normalize(path.join(standalone,'node_modules'));
    else console.log('[hmis-compat] no standalone output; source dependency manifests already processed');
  } else {
    const installed = path.join(root,'node_modules');
    if (!fs.existsSync(installed)) throw new Error('Run npm install before building');
    normalize(installed);
  }
}
