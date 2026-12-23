const assert=require('node:assert/strict');
const fs=require('node:fs');
const {model}=require('./geometry.cjs');

const builder=fs.readFileSync('data/quiet_trace/function/sites/archive/build.mcfunction','utf8');
const galleryPath='data/quiet_trace/function/sites/archive/sorting_gallery.mcfunction';
const callOrder=[
  'function quiet_trace:sites/archive/processing_wing',
  'function quiet_trace:sites/archive/sorting_gallery',
  'function quiet_trace:sites/archive/index_tower'
];
let cursor=-1;
for(const call of callOrder){
  const next=builder.indexOf(call);
  assert.ok(next>cursor,`Records House calls ${call} in architectural build order`);
  cursor=next;
}

const gallery=fs.readFileSync(galleryPath,'utf8');
assert.doesNotMatch(gallery,/\b(?:function|playsound|item replace block)\b/,
  'the gallery changes architecture only; it does not add story, interactions, or audio');
const archive=model('archive');
assert.ok(archive.cells.size>0);
assert.deepEqual(archive.bounds[0],[ -36,-13,-17 ],'Records House stays within its surveyed minimum envelope');
assert.deepEqual(archive.bounds[1],[ 30,28,24 ],'Records House keeps its current maximum build bounds');
assert.ok(archive.bounds[0][0]>=-36&&archive.bounds[1][0]<=30
  &&archive.bounds[0][2]>=-17&&archive.bounds[1][2]<=29,
  'the rebuilt wing remains inside the planner-reserved structure envelope');

// A separate upper sorting gallery sits above the processing wing while the lower route remains open.
for(let x=10;x<=28;x++)for(let z=-15;z<=-9;z++) {
  if(x===27 && z===-9) {
    assert.equal(archive.get(x,4,z),'air','the top stair has an open dismount instead of a floor block overhead');
    continue;
  }
  assert.ok(/^(polished_andesite|stone_bricks|dark_oak_planks)$/.test(archive.get(x,4,z)),
    `upper gallery floor is continuous at ${x},4,${z}`);
}
for(const [y,z] of [[0,-6],[1,-7],[2,-8],[3,-9]])
  assert.match(archive.get(27,y,z),/stairs\[facing=north/,
    `the gallery stair advances north at ${y},${z}`);
assert.equal(archive.get(27,1,-8),'stone_bricks','the third stair has a planned support block');
assert.equal(archive.get(27,2,-9),'stone_bricks','the fourth stair has a planned support block');
for(let y=5;y<=7;y++)for(let z=-15;z<=-10;z++)
  assert.equal(archive.get(26,y,z),'air',`the elevated aisle has three-block clearance at 26,${y},${z}`);
assert.match(archive.get(12,5,-14),/bookshelf/,'the upper level contains a purposeful file rack');
assert.match(archive.get(24,8,-2),/log|planks/,'the suspended hoist has a supported overhead frame');
assert.match(archive.get(24,2,-2),/chain/,'the archive hoist hangs visibly through the main processing hall');

for(let x=9;x<=26;x++){
  assert.ok(['air','stairs[facing=north,half=bottom,shape=straight,waterlogged=false]'].some(value=>archive.get(x,1,-7).startsWith(value)),
    `the lower hall remains traversable at ${x},1,-7`);
  assert.equal(archive.get(x,2,-7),'air',`the lower hall keeps headroom at ${x},2,-7`);
}
assert.match(archive.get(0,1,5),/^iron_door\[/,'the public entry door remains in its authored position');
assert.match(archive.get(0,-11,14),/^polished_blackstone_button\[face=floor/,
  'the separate lower Copy Bay key remains at its authored position');

const generated='data/quiet_trace/function/geography/campaign/generated/construct_part';
assert.ok(fs.readdirSync(generated).filter(name=>/^12_\d+\.mcfunction$/.test(name))
  .some(name=>fs.readFileSync(`${generated}/${name}`,'utf8').includes('function quiet_trace:sites/archive/sorting_gallery')),
  'staged campaign construction dispatches the new Records House gallery pass');
const stageDispatch=fs.readFileSync('data/quiet_trace/function/geography/campaign/generated/dispatch/construct.mcfunction','utf8');
const batchDispatch=fs.readFileSync('data/quiet_trace/function/geography/campaign/generated/construct/12.mcfunction','utf8');
assert.match(stageDispatch,/if score #cp_build_stage qt matches 12 run return run function quiet_trace:geography\/campaign\/generated\/construct\/12/,
  'the campaign construction dispatcher reaches Records House stage 12');
assert.match(batchDispatch,/if score #cp_batch qt matches 18 run return run function quiet_trace:geography\/campaign\/generated\/construct_part\/12_18/,
  'the bounded site dispatcher reaches the new gallery batch');

console.log('Records House two-level sorting gallery, stairs, hoist, reserved envelope and existing progression controls pass builder replay.');
