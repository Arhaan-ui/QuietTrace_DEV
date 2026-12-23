// Literal builder replay only. Rendered appearance and ladder operation require a client.
const assert=require('node:assert/strict');
const {model,read}=require('./geometry.cjs');
const archive=model('archive');
assert.match(read('geography/campaign/generated/construct_part/12_16'),
  /function quiet_trace:sites\/archive\/dispatch_hall/,
  'campaign construction dispatches the same final archive roof builder');
for(let y=6;y<=20;y++) {
  assert.match(archive.get(-21,y,-5),/^ladder\[facing=east/);
  assert.match(archive.get(-22,y,-5),/^(stripped_)?dark_oak_log/);
}
assert.equal(archive.get(-20,19,-5),'dark_oak_planks','the upper ladder dismount has a floor');
assert.equal(archive.get(-20,20,-5),'air','the upper ladder dismount has body clearance');
assert.equal(archive.get(-20,21,-5),'air','the upper ladder dismount has head clearance');
assert.equal(archive.get(-21,23,-5),'stone_bricks','the ladder stops below the intact tower ceiling');
assert.equal(archive.get(-21,12,-8),'dark_oak_planks',
  'Records House skylight foundation reads as structural timber');
assert.equal(archive.get(-15,13,0),'glass',
  'Records House retains its central archive skylight');
assert.equal(archive.get(-12,14,4),'deepslate_tiles',
  'Records House skylight cap uses restrained mineral detailing');
assert.match(archive.get(-18,24,-3),/deepslate_tiles/);
const gate=model('last_survey_gate');
for(const side of [-1,1]) {
  for(let y=1;y<=22;y++) {
    assert.match(gate.get(side*33,y,10),/^ladder/);
    assert.match(gate.get(side*34,y,10),/^polished_basalt/);
  }
  for(const y of [6,12,18]) assert.equal(gate.get(side*30,y,17),'dark_oak_planks');
  assert.equal(gate.get(side*26,1,15),'air');
}
const terminus=model('last_underground_terminus');
// The west-platform stair must climb continuously onto the upper gallery.
// Assert the complete three-wide stair flight, its backing, headroom and both landings.
for(let x=-40;x<=-35;x++) {
  const y=x+41;
  for(let z=-13;z<=-11;z++) {
    assert.match(terminus.get(x,y,z),/^polished_tuff_stairs\[facing=east/,
      `Terminus stair tread missing or misoriented at ${x},${y},${z}`);
    assert.equal(terminus.get(x,y+1,z),'air',
      `Terminus stair has blocked first headroom cell at ${x},${y+1},${z}`);
    assert.equal(terminus.get(x,y+2,z),'air',
      `Terminus stair has blocked second headroom cell at ${x},${y+2},${z}`);
    assert.equal(terminus.get(x,0,z),'polished_andesite',
      `Terminus stair flight lost its foundation at ${x},0,${z}`);
    for(let supportY=1;supportY<y;supportY++)
      assert.equal(terminus.get(x,supportY,z),'tuff_bricks',
        `Terminus stair support missing at ${x},${supportY},${z}`);
  }
}
for(let z=-13;z<=-11;z++) {
  assert.equal(terminus.get(-41,0,z),'polished_andesite');
  assert.equal(terminus.get(-41,1,z),'air');
  assert.equal(terminus.get(-41,2,z),'air');
  assert.equal(terminus.get(-34,6,z),'dark_oak_planks');
  assert.equal(terminus.get(-34,7,z),'air');
  assert.equal(terminus.get(-34,8,z),'air');
}
const tower=model('tower');
const towerBuild=require('fs').readFileSync('data/quiet_trace/function/sites/tower/build.mcfunction','utf8');
assert.ok(towerBuild.lastIndexOf('function quiet_trace:sites/tower/circulation')>towerBuild.lastIndexOf('item replace block'),
  'the ladder correction is the final tower block writer');
for(let y=1;y<=16;y++) {
  assert.match(tower.get(0,y,-2),/^ladder\[facing=south/,
    `Signal Tower climb line is interrupted at local 0,${y},-2`);
  assert.match(tower.get(0,y,-3),/^(stripped_spruce_log(?:\[axis=y\])?|spruce_planks)$/,
    `Signal Tower ladder backing is missing at local 0,${y},-3`);
}
console.log('Landmark ladders, the repaired Signal Tower climb line and the complete Terminus gallery stair passed literal replay.');
