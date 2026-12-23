const assert = require('node:assert/strict');
const fs = require('node:fs');
const { model } = require('./geometry.cjs');

const builder = fs.readFileSync('data/quiet_trace/function/sites/false_platform/build.mcfunction', 'utf8');
const scanner = fs.readFileSync('data/quiet_trace/function/sites/interact_scan.mcfunction', 'utf8');
const start = fs.readFileSync('data/quiet_trace/function/encounter/false_start.mcfunction', 'utf8');
const step3 = fs.readFileSync('data/quiet_trace/function/encounter/false_step_3.mcfunction', 'utf8');
const completion = fs.readFileSync('data/quiet_trace/function/story/interaction/false_platform.mcfunction', 'utf8');
const visit = fs.readFileSync('data/quiet_trace/function/story/visit/false_platform.mcfunction', 'utf8');
const generatedRoot = 'data/quiet_trace/function/geography/campaign/generated';
const stagedBuild = fs.readFileSync(`${generatedRoot}/construct/24.mcfunction`, 'utf8');
const stagedParts = fs.readdirSync(`${generatedRoot}/construct_part`).filter(name => /^24_\d+\.mcfunction$/.test(name));
const wayfindingPart = stagedParts.find(name => fs.readFileSync(`${generatedRoot}/construct_part/${name}`, 'utf8')
  .includes('function quiet_trace:sites/false_platform/wayfinding'));

function checkPlatform(m) {
  // The west-end rail stays stationary until a player boards and pushes east.
  assert.equal(m.get(-23, 1, 0), 'rail[shape=east_west]', 'the cart pickup point must not launch the cart immediately');
  assert.equal(m.get(-23, 0, 0), 'polished_deepslate', 'the stationary rail has a solid support');
  assert.equal(m.get(-21, 0, 0), 'redstone_block', 'the first acceleration rail has its intended power source');
  assert.match(m.get(-21, 1, 0), /^powered_rail\[shape=east_west,powered=true\]$/);

  const detectors = [];
  for (let x = -48; x <= 48; x++) {
    const state = m.get(x, 1, 0);
    if (state.startsWith('detector_rail')) detectors.push(x);
    if (x >= -23 && x < 18) {
      assert.ok(state.startsWith('rail') || state.startsWith('powered_rail') || state.startsWith('detector_rail'),
        `the station line is continuous at x=${x}`);
      for (const y of [2, 3]) assert.equal(m.get(x, y, 0), 'air', `cart and rider clearance at ${x},${y},0`);
      assert.notEqual(m.get(x, 0, 0), 'air', `the station rail is supported at x=${x}`);
    }
  }
  assert.deepEqual(detectors, [-15, 0, 15], 'the ride keeps exactly three ordered detector marks');
  assert.equal(m.get(18, 1, 0), 'iron_bars', 'the existing east gate remains closed before ticket confirmation');
  assert.equal(m.get(-23, 1, -1), 'air', 'a player can stand beside the stationary cart pickup point');
  assert.equal(m.get(-23, 0, -1), 'polished_deepslate', 'the boarding position has a walkable floor');

  assert.match(m.get(0, 2, 11), /^stone_button\[face=floor/,
    'the separate ticket confirmation key remains at its original location');
  assert.match(m.get(3, 2, 11), /^barrel\[/, 'the cart remains available in its original store');
  assert.match(m.get(4, 2, 11), /^dark_oak_sign\[/, 'the cart store has direct instructions');
  assert.match(m.get(-23, 1, -5), /^dark_oak_sign\[/, 'the west boarding point has direct instructions');
  assert.match(m.get(1, 2, 11), /^dark_oak_sign\[/, 'the final ticket key has direct instructions');
  assert.equal(m.get(4, 1, 11), 'spruce_planks', 'the cart-store sign is supported by the existing counter');
  assert.equal(m.get(-23, 0, -5), 'polished_deepslate', 'the boarding sign is supported by the station floor');
  assert.equal(m.get(1, 1, 11), 'spruce_planks', 'the ticket sign is supported by the existing counter');
}

const station = model('false_platform');
checkPlatform(station);

const runawayCart = model('false_platform');
runawayCart.cells.set('-23,1,0', 'powered_rail[shape=east_west,powered=true]');
assert.throws(() => checkPlatform(runawayCart), /must not launch the cart immediately/,
  'a permanently powered pickup rail is rejected');

const blockedRider = model('false_platform');
blockedRider.cells.set('-23,2,0', 'stone');
assert.throws(() => checkPlatform(blockedRider), /cart and rider clearance/,
  'blocked rider clearance is rejected');

const unsupportedSign = model('false_platform');
unsupportedSign.cells.set('-23,0,-5', 'air');
assert.throws(() => checkPlatform(unsupportedSign), /boarding sign is supported/,
  'the board instruction cannot float without its floor support');

assert.match(builder, /function quiet_trace:sites\/false_platform\/wayfinding\s*$/,
  'the guidance pass must run after all station construction');
assert.ok(wayfindingPart, 'a generated campaign batch must execute the station guidance');
assert.ok(stagedBuild.includes(`construct_part/${wayfindingPart.replace('.mcfunction', '')}`),
  'the staged campaign dispatcher must reach the generated wayfinding batch');
assert.match(scanner,
  /# 21 — False Platform[\s\S]*?encounter\/false_scan[\s\S]*?if score #false_step qt matches 3[\s\S]*?story\/interaction\/false_platform/,
  'the live site scan must require all three detector events before ticket confirmation');
assert.match(start, /tag @s add qt_false_cart[\s\S]*?scoreboard players set @s qt_echo 1/,
  'the first detector associates a single cart with the ride');
assert.match(step3, /scoreboard players set #false_step qt 3[\s\S]*?tag @s remove qt_false_cart/,
  'the final detector completes and releases the tracked cart');
assert.match(completion, /function quiet_trace:story\/visit\/false_platform/,
  'ticket confirmation uses the existing site completion path');
assert.match(completion, /fill ~18 ~1 ~-2 ~18 ~3 ~2 minecraft:air/,
  'only successful ticket confirmation opens the east gate');
assert.match(visit, /unless score #v21 qt matches 1\.\.[\s\S]*?#v21 qt 1/,
  'the independent False Platform completion remains guarded against duplicate credit');

assert.match(builder, /title":"Unlisted Timetable"/, 'the existing station book remains present');
assert.match(builder, /Take a cart from the box\. Place it on the west rail and get aboard before pushing east\. Ride over all three marks\./i,
  'the book remains consistent with the physical boarding sequence');

console.log('False Platform boarding, three detector marks, ticket gate, direct wayfinding, and independent credit pass builder replay and negative fixtures.');
