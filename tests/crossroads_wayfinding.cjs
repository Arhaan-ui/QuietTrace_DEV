const assert=require('node:assert/strict');
const fs=require('node:fs');
const {model}=require('./geometry.cjs');

const crossroads=model('crossroads');
const build=fs.readFileSync('data/quiet_trace/function/sites/crossroads/build.mcfunction','utf8');
const wayfinding=fs.readFileSync('data/quiet_trace/function/sites/crossroads/wayfinding.mcfunction','utf8');

const branches=[
  {x:8,y:2,z:-4,text:'DONT turn left.',rotation:8,message:'Rail continues'},
  {x:-8,y:2,z:-4,text:'RIGHT BRANCH',rotation:8,message:'Loops back here'}
];
for(const branch of branches) {
  assert.match(crossroads.get(branch.x,branch.y,branch.z),/^dark_oak_sign\[/,
    `${branch.text} plaque must be placed at the branch entrance`);
  assert.match(crossroads.get(branch.x,branch.y-1,branch.z),/polished_andesite/,
    `${branch.text} plaque must stand on the authored branch floor`);
  const line=wayfinding.split(/\r?\n/).find(value=>value.startsWith(`setblock ~${branch.x} ~${branch.y} ~${branch.z} `));
  assert.ok(line&&line.includes(branch.text)&&line.includes(branch.message)&&line.includes('has_glowing_text:1b'));
  assert.ok(line.includes(`rotation=${branch.rotation}`),'both signs face the incoming expedition');
}

assert.ok(wayfinding.includes('DONT turn left.'),'the canonical misleading warning must remain exact');
assert.match(crossroads.get(8,1,-6),/^rail\[/,'the east/left continuation rail remains clear');
assert.match(crossroads.get(-8,1,-6),/^polished_andesite$/,'the west/right branch remains a walkable path');
assert.equal(crossroads.get(8,2,-6),'air','left-branch signs stay outside the minecart corridor');
assert.doesNotMatch(wayfinding,/\b(visit|progress|scoreboard)\b/i,
  'branch guidance must not award or alter progression credit');
assert.ok(build.indexOf('function quiet_trace:sites/crossroads/wayfinding') < build.indexOf('function quiet_trace:sites/crossroads/rail_clearance'),
  'branch signs are placed before the final rail-envelope clearance pass');
assert.ok(build.trimEnd().endsWith('function quiet_trace:sites/crossroads/rail_clearance'),
  'rail clearance runs after all crossroads construction');
assert.ok(fs.readFileSync('data/quiet_trace/function/geography/campaign/generated/construct_part/14_23.mcfunction','utf8')
  .includes('function quiet_trace:sites/crossroads/wayfinding'),
  'staged campaign construction must include the junction guidance pass');

console.log('Crossroads branch plaques preserve the warning, separate rail from return walk, and leave progression untouched.');
