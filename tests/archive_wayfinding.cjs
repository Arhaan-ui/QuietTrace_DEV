const assert=require('node:assert/strict');
const fs=require('node:fs');
const {model}=require('./geometry.cjs');

const archive=model('archive');
const build=fs.readFileSync('data/quiet_trace/function/sites/archive/build.mcfunction','utf8');
const wayfinding=fs.readFileSync('data/quiet_trace/function/sites/archive/wayfinding.mcfunction','utf8');
const interaction=fs.readFileSync('data/quiet_trace/function/sites/details/interaction_archive.mcfunction','utf8');
const scan=fs.readFileSync('data/quiet_trace/function/sites/interact_scan.mcfunction','utf8');
const stagedDirectory='data/quiet_trace/function/geography/campaign/generated/construct_part';

function signAt(x,y,z,needle) {
  const block=archive.get(x,y,z);
  assert.match(block,/dark_oak_wall_sign\[/,`sign missing at ${x},${y},${z}`);
  const command=wayfinding.split(/\r?\n/).find(line=>line.startsWith(`setblock ~${x} ~${y} ~${z} `));
  assert.ok(command,`wayfinding command missing at ${x},${y},${z}`);
  assert.match(command,/has_glowing_text:1b,color:"yellow"/);
  assert.ok(command.includes(needle),`expected sign text ${needle} at ${x},${y},${z}`);
}

signAt(3,1,0,'LOWER INDEX');
signAt(3,-10,0,'TWO FILES');
signAt(2,-10,14,'COPY BAY');
assert.match(archive.get(3,1,0),/facing=east/);
assert.match(archive.get(2,1,0),/deepslate_bricks/,'upper sign has solid backing');
assert.match(archive.get(3,-10,0),/facing=east/);
assert.match(archive.get(2,-10,0),/deepslate_bricks/,'lower sign has solid backing');
assert.match(archive.get(2,-10,14),/facing=west/);
assert.ok(interaction.includes('setblock ~0 ~-11 ~14 minecraft:polished_blackstone_button[face=floor'),
  'the floor key must occupy the walk surface');
assert.ok(scan.includes('if block ~0 ~-11 ~14 minecraft:polished_blackstone_button[powered=true]'),
  'the site controller must scan the floor-mounted key at its placed coordinate');

// The signs stay to the side of the ladder and widened lower throat; the floor key remains clear.
for(const y of [-11,-10,-9]) assert.match(archive.get(1,y,0),/^ladder\[facing=west/);
for(let z=9;z<=15;z++) for(let x=-1;x<=1;x++) for(let y=-11;y<=-9;y++)
  if(!(x===0&&y===-11&&z===14)) assert.equal(archive.get(x,y,z),'air',`lower throat blocked at ${x},${y},${z}`);
for(let z=9;z<=15;z++) for(let x=-1;x<=1;x++)
  assert.equal(archive.get(x,-12,z),'polished_deepslate',`lower throat floor/support missing at ${x},-12,${z}`);
assert.equal(archive.get(0,-11,14),'polished_blackstone_button[face=floor,facing=north,powered=false]');
assert.equal(archive.get(0,-12,14),'polished_deepslate','the floor key has a solid support');
for(let y=-13;y<=-9;y++) assert.equal(archive.get(3,y,14),'tuff_bricks');
assert.match(archive.get(0,-11,16),/^iron_door\[/,'existing Copy Bay door remains in place');

assert.ok(build.indexOf('function quiet_trace:sites/archive/wayfinding')<build.indexOf('function quiet_trace:sites/details/interaction_archive'),
  'the clearance pass must precede placement of the lower floor key');
const stagedContainsWayfinding=fs.readdirSync(stagedDirectory)
  .filter(name=>name.endsWith('.mcfunction'))
  .some(name=>fs.readFileSync(`${stagedDirectory}/${name}`,'utf8').includes('function quiet_trace:sites/archive/wayfinding'));
assert.ok(stagedContainsWayfinding,
  'campaign staged construction must invoke the same wayfinding pass');
console.log('Records House ladder, lower archive and Copy Bay guidance is visible, supported, and outside the travel line.');
