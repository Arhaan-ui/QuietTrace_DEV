const assert = require('node:assert/strict');
const fs = require('node:fs');
const { model } = require('./geometry.cjs');
const layout = require('../tools/campaign-layout.json');

const builder = fs.readFileSync('data/quiet_trace/function/sites/pump/build.mcfunction', 'utf8');
const helperPath = 'data/quiet_trace/function/sites/pump/finish_vault.mcfunction';
const interaction = fs.readFileSync('data/quiet_trace/function/story/interaction/pump.mcfunction', 'utf8');
const visit = fs.readFileSync('data/quiet_trace/function/story/visit/pump.mcfunction', 'utf8');
const scan = fs.readFileSync('data/quiet_trace/function/sites/interact_scan.mcfunction', 'utf8');
const stage = layout.sites.find(site => site.builder === 'pump')?.stage;
assert.ok(Number.isInteger(stage), 'the canonical pump builder has a generated stage');

function checkPump(m) {
  assert.equal(m.get(0, 0, -6), 'polished_deepslate', 'the instruction stands on the existing control-deck floor');
  assert.match(m.get(0, 1, -6), /^dark_oak_sign\[/, 'the control instruction is centered at handle height');
  assert.equal(m.get(0, 2, -6), 'air', 'the instruction retains rider and view clearance');
  for (const x of [-5, 5]) {
    assert.match(m.get(x, 2, -7), /^lever\[/, `north handle at ${x} remains interactive`);
    assert.match(m.get(x, 3, -6), /^oxidized_copper_bulb\[/, `indicator at ${x} remains readable`);
  }
  assert.equal(m.get(0, 0, 0), 'glass', 'the basin viewing floor remains intact');
}

const pump = model('pump', ['sites/underground/cavern']);
checkPump(pump);
const noSupport = model('pump', ['sites/underground/cavern']);
noSupport.cells.set('0,0,-6', 'air');
assert.throws(() => checkPump(noSupport), /existing control-deck floor/,
  'an unsupported instruction is rejected');
const blockedControl = model('pump', ['sites/underground/cavern']);
blockedControl.cells.set('0,2,-6', 'stone_bricks');
assert.throws(() => checkPump(blockedControl), /clearance/,
  'blocked overhead space is rejected');

const helper = fs.readFileSync(helperPath, 'utf8');
assert.match(helper, /messages:\["TWO NORTH KEYS","Turn both on","Read both lamps","Then view glass"\]/,
  'the label gives the existing two-lever sequence in short steps');
const construction = fs.readFileSync('data/quiet_trace/function/sites/pump/construct_vault.mcfunction','utf8');
assert.ok(construction.trim().endsWith('function quiet_trace:sites/pump/finish_vault'),
  'wayfinding is placed after the complete exported geometry');
assert.match(interaction, /^function quiet_trace:story\/visit\/pump/m,
  'the original interaction still dispatches its visit response');
assert.match(visit, /unless score #v6 qt matches 1\.\. run scoreboard players add #visits qt 1[\s\S]*?scoreboard players set #v6 qt 1/,
  'the existing site credit remains once-only');
assert.match(scan,
  /unless score #v6 qt matches 1\.\. if block ~-5 ~2 ~-7 minecraft:lever\[powered=true\] if block ~5 ~2 ~-7 minecraft:lever\[powered=true\] run function quiet_trace:story\/interaction\/pump/,
  'the label points to the unchanged paired-handle trigger');
assert.match(interaction, /Both sluice handles are set/,
  'the original completion feedback remains unchanged');
const generatedRoot = 'data/quiet_trace/function/geography/campaign/generated';
const staged = fs.readdirSync(`${generatedRoot}/construct_part`).find(name =>
  new RegExp(`^${stage}_\\d+\\.mcfunction$`).test(name) &&
  fs.readFileSync(`${generatedRoot}/construct_part/${name}`, 'utf8').includes('function quiet_trace:sites/pump/finish_vault'));
assert.ok(staged, 'the generated campaign contains the control instruction');
assert.ok(fs.readFileSync(`${generatedRoot}/construct/${stage}.mcfunction`, 'utf8')
  .includes(`construct_part/${staged.replace('.mcfunction', '')}`),
  'the staged installer dispatcher reaches the instruction pass');

console.log('Low Water’s two-handle control label, supported placement, original controls, and generated installer path pass builder replay and negative fixtures.');
