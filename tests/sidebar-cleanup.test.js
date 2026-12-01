import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
const shell=readFileSync('components/Shell.jsx','utf8');
test('shared staff layout removes redundant workspace and account cards and global search',()=>{
 for(const name of ['workspace-switch','side-account','global-search','command-backdrop','setSearch','setQuery','Find a module','Ctrl K']) assert.ok(!shell.includes(name),name);
});
test('top profile account actions, navigation, theme, notifications and patient report remain',()=>{
 for(const name of ['className="profile"','/dashboard/account','Sign out','/api/auth/logout','side-scroll','Toggle sidebar','Toggle theme','Notifications','/dashboard/patient-reports']) assert.ok(shell.includes(name),name);
});
