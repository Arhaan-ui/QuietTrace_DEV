const assert=require('node:assert/strict');
const fs=require('node:fs');
const {model}=require('./geometry.cjs');

const cairn=model('cairn');
const build=fs.readFileSync('data/quiet_trace/function/sites/cairn/construct.mcfunction','utf8');
const wayfinding=fs.readFileSync('data/quiet_trace/function/sites/cairn/wayfinding.mcfunction','utf8');
const stations=[
  {name:'NORTH MARK',x:0,y:3,z:-3,facing:'south',support:[0,3,-4],button:[0,1,-2]},
  {name:'EAST MARK',x:3,y:3,z:0,facing:'west',support:[4,3,0],button:[2,1,0]},
  {name:'SOUTH MARK',x:0,y:3,z:3,facing:'north',support:[0,3,4],button:[0,1,2]},
  {name:'WEST MARK',x:-3,y:3,z:0,facing:'east',support:[-4,3,0],button:[-2,1,0]}
];
for(const station of stations) {
  const {name,x,y,z,facing,support,button}=station;
  const placed=cairn.get(x,y,z);
  assert.match(placed,/dark_oak_wall_sign\[/,`${name} sign missing`);
  assert.ok(placed.includes(`facing=${facing}`),`${name} sign faces away from its controls`);
  const command=wayfinding.split(/\r?\n/).find(line=>line.startsWith(`setblock ~${x} ~${y} ~${z} `));
  assert.ok(command&&command.includes(name)&&command.includes('Press once')&&command.includes('Any order'));
  assert.match(cairn.get(...support),/chiseled_stone_bricks/);
  assert.match(cairn.get(support[0],support[1]+1,support[2]),/oxidized_copper_bulb\[lit=true,powered=false\]/,
    `${name} post keeps its lit indicator above the final plaque support`);
  assert.match(cairn.get(...button),/^stone_button\[face=floor/);
  assert.equal(y,3,'wayfinding plaques stay above the interactive button level');
}
assert.ok(build.indexOf('function quiet_trace:sites/cairn/wayfinding')>build.indexOf('function quiet_trace:sites/details/interaction_cairn'));
const staged=fs.readFileSync('data/quiet_trace/function/geography/campaign/generated/construct/5.mcfunction','utf8');
assert.ok(staged.includes('function quiet_trace:sites/cairn/construct'),'staged site 5 must call the checked Ring construction');
for(let y=0;y<=5;y++){
  assert.ok(['?','air'].includes(cairn.get(0,y,0)), 'the open center has no constructed obstruction at height '+y);
}
assert.doesNotMatch(cairn.get(0,4,0),/oxidized_copper_bulb/,'the center does not receive a fifth indicator');
console.log('Four Marks labels, original controls, and untouched center passed literal builder replay.');
