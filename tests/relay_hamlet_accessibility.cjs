const assert = require('node:assert/strict');
const fs = require('node:fs');
const { model } = require('./geometry.cjs');
const layout = require('../tools/campaign-layout.json');

const site = model('relay_hamlet');
const build = fs.readFileSync('data/quiet_trace/function/sites/relay_hamlet/build.mcfunction', 'utf8');

// Stage 29 must survey the real builder plus its southern route port. The
// generic 10-block northern margin contained no Relay Hamlet blocks and could
// reject a valid plateau based on terrain outside the construction envelope.
const relayPlan = layout.sites.find(s => s.stage === 29);
assert.deepEqual(relayPlan.bounds, { minX: -50, maxX: 50, minZ: -24, maxZ: 39 });
assert.deepEqual(relayPlan.port, { dx: 0, dz: 38 });
assert.deepEqual(relayPlan.access, [0, 32, 38]);
const [[siteMinX, , siteMinZ], [siteMaxX, , siteMaxZ]] = site.bounds;
assert.ok(relayPlan.bounds.minX <= siteMinX && relayPlan.bounds.maxX >= siteMaxX,
  'the surveyed envelope must contain both authored rail ends');
assert.ok(relayPlan.bounds.minZ <= siteMinZ && relayPlan.bounds.maxZ >= siteMaxZ,
  'the surveyed envelope must contain the complete village footprint');
const generatedSite = fs.readFileSync('data/quiet_trace/function/geography/campaign/generated/site/29.mcfunction', 'utf8');
const approach = fs.readFileSync('data/quiet_trace/function/sites/relay_hamlet/approach.mcfunction', 'utf8');
const prepareDir = 'data/quiet_trace/function/geography/campaign/generated/prepare_part';
const accessPrep = fs.readdirSync(prepareDir).filter(name => /^29_\d+\.mcfunction$/.test(name))
  .map(name => fs.readFileSync(`${prepareDir}/${name}`, 'utf8')).join('\n');
assert.match(generatedSite, /bounds:\{minX:-50,maxX:50,minZ:-24,maxZ:39\}.*port:\{dx:0,dz:38\}/);
assert.match(accessPrep, /fill ~-1 ~-6 ~32 ~1 ~-2 ~38 minecraft:cobbled_deepslate/);
assert.match(accessPrep, /fill ~-1 ~-1 ~32 ~1 ~-1 ~38 minecraft:gravel/,
  'the access support and floor must still reach the surveyed port');

// Regression: the three house keys and final bell must be legible at their actual controls.
for (const [x, y, z] of [[-25, 1, -10], [25, 1, -10], [0, 1, 17], [0, 1, 5]]) {
  assert.match(site.get(x, y, z), /^stone_button\[face=floor/,
    `expected an operable floor key at ${x},${y},${z}`);
}
for (const [x, y, z, face] of [
  [-25, 2, -9, 'north'], [25, 2, -9, 'north'], [0, 2, 19, 'north'], [2, 2, 4, 'east']
]) {
  assert.match(site.get(x, y, z), new RegExp(`^dark_oak_wall_sign\\[facing=${face}`),
    `a nearby instruction sign must be built at ${x},${y},${z}`);
}
const details = fs.readFileSync('data/quiet_trace/function/sites/relay_hamlet/wayfinding.mcfunction', 'utf8');
assert.match(details, /messages:\["POST ROOM","Press key once","At each house","Bell is last"\]/);
assert.match(details, /messages:\["MAP ROOM","Press key once","At each house","Bell is last"\]/);
assert.match(details, /messages:\["KEEPER HOUSE","Press key once","At each house","Bell is last"\]/);
assert.match(details, /messages:\["THREE KEYS","Press bell once","After all three","Then follow the line"\]/);
assert.match(build, /function quiet_trace:sites\/relay_hamlet\/wayfinding\s*$/,
  'the final detail pass must run after the compound is constructed');
const wayfindingParts = fs.readdirSync('data/quiet_trace/function/geography/campaign/generated/construct_part')
  .filter(name => /^29_\d+\.mcfunction$/.test(name))
  .filter(name => fs.readFileSync(`data/quiet_trace/function/geography/campaign/generated/construct_part/${name}`, 'utf8')
    .includes('function quiet_trace:sites/relay_hamlet/wayfinding'));
assert.equal(wayfindingParts.length, 1, 'the staged campaign builder includes the final wayfinding pass once');

// The chart-room roof stays restrained while retaining a raised profile and a supported chimney.
assert.equal(site.get(20, 6, -13), 'deepslate_tiles');
assert.equal(site.get(20, 7, -13), 'lantern[hanging=true]');
assert.equal(site.get(20, 8, -13), 'dark_oak_planks');
assert.equal(site.get(28, 9, -18), 'bricks');
assert.equal(site.get(28, 10, -18), 'polished_blackstone_bricks');
assert.notEqual(site.get(20, 7, -13), 'waxed_weathered_cut_copper');
assert.notEqual(site.get(20, 8, -13), 'waxed_exposed_cut_copper');

// The settlement's foot crossing must meet the east-west local railway at a
// short right angle. The rail itself stays intact; the wall openings and their
// approach floors must be level, supported and clear for a walking player.
function checkHamletCrossing(model) {
  for (let z = -4; z <= 4; z++) {
    for (let x = 6; x <= 8; x++) {
      const expected = z === 0 ? 'rail[shape=east_west]'
        : Math.abs(z) === 4 ? 'yellow_terracotta'
        : Math.abs(z) >= 2 ? 'polished_deepslate_slab[type=bottom]' : 'air';
      assert.equal(model.get(x, 0, z), expected,
        `crossing floor must be level and rail-preserving at ${x},0,${z}`);
      if (Math.abs(z) >= 2 && Math.abs(z) <= 3)
        assert.equal(model.get(x, -1, z), 'polished_deepslate',
          `crossing shelf must be supported at ${x},-1,${z}`);
      for (const y of [1, 2, 3]) assert.equal(model.get(x, y, z), 'air',
        `three-wide crossing must retain body clearance at ${x},${y},${z}`);
    }
  }
  for (let z = -4; z <= 4; z++) {
    assert.ok(['air', 'rail'].includes(model.get(7, 1, z)),
      `crossing foot space must be open at 7,1,${z}`);
    for (const y of [2, 3]) assert.equal(model.get(7, y, z), 'air',
      `crossing needs three-block clearance at 7,${y},${z}`);
    assert.notEqual(model.get(7, 0, z), '?',
      `crossing must have a built floor or rail beneath 7,1,${z}`);
  }
  const walkingHeight = z => z === 0 ? 0.0625
    : Math.abs(z) === 4 ? 1
    : Math.abs(z) >= 2 ? 0.5 : 0;
  for (let z = -4; z < 4; z++)
    assert.ok(Math.abs(walkingHeight(z + 1) - walkingHeight(z)) <= 0.5,
      `the crossing must not require a jump between z=${z} and z=${z + 1}`);
  assert.equal(model.get(7, 0, 0), 'rail[shape=east_west]',
    'the pedestrian route crosses on the existing railway without replacing its rail');
  for (const z of [-3, -2, 2, 3])
    assert.equal(model.get(7, 0, z), 'polished_deepslate_slab[type=bottom]');
  assert.equal(model.get(7, 1, -4), 'air');
  assert.equal(model.get(7, 1, 4), 'air');
  for (const x of [-8, -7, -6]) {
    assert.equal(model.get(x, 1, -3), 'deepslate_bricks',
      'the obsolete northern opening remains closed at '+x);
    assert.equal(model.get(x, 1, 3), 'deepslate_bricks',
      'the obsolete southern opening remains closed at '+x);
  }
  assert.match(model.get(5, 2, -4), /^dark_oak_wall_sign\[facing=north/,
    'the north approach has a readable cart-crossing warning');
  assert.match(model.get(9, 2, 4), /^dark_oak_wall_sign\[facing=south/,
    'the south approach has a readable cart-crossing warning');
  assert.equal(model.get(5, 2, -3), 'deepslate_bricks',
    'the north warning sign is attached to the side wall, outside the walk path');
  assert.equal(model.get(9, 2, 3), 'deepslate_bricks',
    'the south warning sign is attached to the side wall, outside the walk path');
  assert.match(approach, /messages:\["RAIL CROSSING","Watch for carts","Cross straight","Keep track clear"\]/);
  assert.match(approach, /messages:\["RAIL CROSSING","Watch for carts","Follow gravel","Keep track clear"\]/);
  assert.equal(model.get(18, 0, 0), 'iron_bars',
    'the route gate remains separate from the pedestrian crossing');
  for (let x = -36; x <= 36; x++) {
    if (x === 18) continue;
    assert.match(model.get(x, 0, 0), /^rail\[shape=east_west/,
      `the crossing must preserve the continuous local rail at ${x},0,0`);
  }
}

checkHamletCrossing(site);
const blockedCrossing = model('relay_hamlet');
blockedCrossing.cells.set('7,2,-3', 'stone');
assert.throws(() => checkHamletCrossing(blockedCrossing), /three-wide crossing must retain body clearance/,
  'a later block in the pedestrian crossing headroom is detected');
const damagedCrossing = model('relay_hamlet');
damagedCrossing.cells.set('7,-1,-2', 'air');
assert.throws(() => checkHamletCrossing(damagedCrossing), /crossing shelf must be supported/,
  'an unsupported half-step shelf is detected');
const railObstruction = model('relay_hamlet');
railObstruction.cells.set('7,1,0', 'iron_bars');
assert.throws(() => checkHamletCrossing(railObstruction), /three-wide crossing must retain body clearance/,
  'an iron bar in the crossing sweep is detected');
const lostRail = model('relay_hamlet');
lostRail.cells.set('7,0,0', 'polished_deepslate');
assert.throws(() => checkHamletCrossing(lostRail), /crossing floor must be level and rail-preserving/,
  'a later route write that replaces the railway is detected');

console.log('Relay Hamlet controls, rail crossing geometry, and the chart-room roof/chimney are checked with positive and blocking fixtures.');
