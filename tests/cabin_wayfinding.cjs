const assert = require('node:assert/strict');
const fs = require('node:fs');
const { model } = require('./geometry.cjs');

const builder = fs.readFileSync('data/quiet_trace/function/sites/cabin/build.mcfunction', 'utf8');
const interaction = fs.readFileSync('data/quiet_trace/function/story/interaction/cabin.mcfunction', 'utf8');
const scan = fs.readFileSync('data/quiet_trace/function/sites/interact_scan.mcfunction', 'utf8');
const generatedRoot = 'data/quiet_trace/function/geography/campaign/generated';
const stagedBuild = fs.readFileSync(`${generatedRoot}/construct/4.mcfunction`, 'utf8');
const stagedParts = fs.readdirSync(`${generatedRoot}/construct_part`).filter(name => /^4_\d+\.mcfunction$/.test(name));
const wayfindingPart = stagedParts.find(name => fs.readFileSync(`${generatedRoot}/construct_part/${name}`, 'utf8')
  .includes('function quiet_trace:sites/cabin/wayfinding'));
const entryRackPart = stagedParts.find(name => fs.readFileSync(`${generatedRoot}/construct_part/${name}`, 'utf8')
  .includes('function quiet_trace:sites/cabin/entry_rack'));

function checkCabin(m) {
  // Wet field gear hangs just inside the main entrance; the drip tray is off
  // the authored centerline so the recorder route stays jump-free.
  assert.equal(m.get(3, 1, 6), 'stripped_spruce_log[axis=y]',
    'the entry rack has a supported west upright');
  assert.equal(m.get(3, 3, 6), 'stripped_spruce_log[axis=y]',
    'the west upright reaches the suspended rail');
  assert.equal(m.get(6, 1, 6), 'stripped_spruce_log[axis=y]',
    'the entry rack has a supported east upright');
  assert.equal(m.get(6, 3, 6), 'stripped_spruce_log[axis=y]',
    'the east upright reaches the suspended rail');
  for (let x = 3; x <= 6; x++)
    assert.equal(m.get(x, 4, 6), 'spruce_log[axis=x]',
      `the drying rail is continuous at x=${x}`);
  for (const x of [4, 5]) assert.equal(m.get(x, 3, 6), 'iron_chain[axis=y]',
    `the rack has a hanging hook at x=${x}`);
  assert.equal(m.get(4, 1, 7), 'cauldron', 'a drip tray sits beside the rack');
  assert.equal(m.get(3, 0, 6), 'spruce_planks', 'rack posts stand on the porch-to-entry floor');

  assert.equal(m.get(0, 1, 0), 'chiseled_deepslate', 'the recorder remains on its original central plinth');
  assert.match(m.get(0, 2, 0), /^stone_button\[face=floor/,
    'the existing recorder key remains at its original coordinate');
  assert.match(m.get(-3, 2, 0), /^dark_oak_sign\[/,
    'a player approaching the recorder gets direct instructions beside the control');
  assert.equal(m.get(-3, 1, 0), 'polished_deepslate', 'the instruction sign has a real support plinth');
  assert.equal(m.get(-3, 3, 0), 'air', 'the sign has unobstructed headroom');
  assert.equal(m.get(-3, 3, 0), 'air', 'the sign does not conflict with the ceiling');
  for (const z of [6, 5, 4, 3, 2]) {
    assert.ok(['air', 'spruce_door'].includes(m.get(0, 1, z)), `the main path stays open at z=${z}`);
    assert.equal(m.get(0, 2, z), 'air', `the main path keeps headroom at z=${z}`);
  }
  for (const x of [-2, 2])
    assert.match(m.get(x, 1, 0), /^oxidized_copper_bulb\[/,
      'both original recorder response lamps remain beside the button');
}

const cabin = model('cabin');
checkCabin(cabin);

const unsupported = model('cabin');
unsupported.cells.set('-3,1,0', 'air');
assert.throws(() => checkCabin(unsupported), /real support plinth/,
  'an instruction sign without support is rejected');

const blockedApproach = model('cabin');
blockedApproach.cells.set('0,2,4', 'stone');
assert.throws(() => checkCabin(blockedApproach), /main path keeps headroom/,
  'a later obstruction over the recorder approach is detected');

assert.match(builder, /function quiet_trace:sites\/details\/interaction_cabin\s*\nfunction quiet_trace:sites\/cabin\/wayfinding\s*\nfunction quiet_trace:sites\/cabin\/entry_rack\s*$/,
  'the labels are written after the recorder and its response lamps');
assert.ok(wayfindingPart, 'a generated campaign batch contains the site wayfinding pass');
assert.ok(stagedBuild.includes(`construct_part/${wayfindingPart.replace('.mcfunction', '')}`),
  'the campaign construction dispatcher reaches the generated wayfinding batch');
assert.ok(entryRackPart, 'a generated campaign batch constructs the entry drying rack');
assert.ok(stagedBuild.includes(`construct_part/${entryRackPart.replace('.mcfunction', '')}`),
  'the campaign construction dispatcher reaches the generated entry rack batch');
assert.match(scan,
  /execute if entity @s\[tag=qt_cabin\] if score #trail3 qt matches 1\.\.[^\r\n]*block ~0 ~2 ~0 minecraft:stone_button\[powered=true\] run function quiet_trace:story\/interaction\/cabin/,
  'the recorder still waits for all three non-progressive trail marks');
assert.match(interaction, /story\/visit\/cabin[\s\S]*?four notes[\s\S]*?fifth interval is silent/,
  'the existing response and visit path remain intact');

console.log('Field Cabin recorder label, open approach, trail prerequisite and existing four-note response pass builder replay and blocking fixtures.');
