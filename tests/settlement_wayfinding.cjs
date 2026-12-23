const assert = require('node:assert/strict');
const fs = require('node:fs');
const { model } = require('./geometry.cjs');
const layout = require('../tools/campaign-layout.json');

const builder = fs.readFileSync('data/quiet_trace/function/sites/settlement/build.mcfunction', 'utf8');
const interaction = fs.readFileSync('data/quiet_trace/function/story/interaction/settlement.mcfunction', 'utf8');
const scan = fs.readFileSync('data/quiet_trace/function/sites/interact_scan.mcfunction', 'utf8');
const visit = fs.readFileSync('data/quiet_trace/function/story/visit/settlement.mcfunction', 'utf8');
const generatedRoot = 'data/quiet_trace/function/geography/campaign/generated';
const stage = layout.sites.find(site => site.builder === 'settlement')?.stage;
assert.ok(Number.isInteger(stage), 'the canonical settlement builder must have a planned stage');
const stagedBuild = fs.readFileSync(`${generatedRoot}/construct/${stage}.mcfunction`, 'utf8');
const stagedParts = fs.readdirSync(`${generatedRoot}/construct_part`).filter(name =>
  new RegExp(`^${stage}_\\d+\\.mcfunction$`).test(name));
const wayfindingPart = stagedParts.find(name => fs.readFileSync(`${generatedRoot}/construct_part/${name}`, 'utf8')
  .includes('function quiet_trace:sites/settlement/wayfinding'));

function checkSettlement(m) {
  assert.equal(m.get(0, 1, 0), 'water', 'the central well retains its single source block');
  for (const [x, z] of [[0, -1], [0, 1], [-1, 0], [1, 0]])
    assert.equal(m.get(x, 1, z), 'stone_bricks', `the well contains water at ${x},1,${z}`);
  assert.match(m.get(1, 1, 1), /^iron_trapdoor\[/, 'the adjacent hatch remains the real cellar access');
  assert.match(m.get(1, 0, 1), /^ladder\[facing=west\]/, 'the hatch opens onto the top of the ladder');
  for (let y = -10; y <= 0; y++) {
    assert.match(m.get(1, y, 1), /^ladder\[facing=west\]/, `the well ladder is continuous at y=${y}`);
    assert.equal(m.get(2, y, 1), 'polished_deepslate', `the ladder remains backed at y=${y}`);
  }
  assert.equal(m.get(0, -9, -4), 'stone_button[face=floor,facing=north,powered=false]',
    'the low key stays at the original interaction coordinate');
  assert.match(m.get(0, -10, -4), /^barrel\[/, 'Mara’s existing book container remains below the key');
  assert.match(m.get(2, 2, 1), /^dark_oak_sign\[/, 'the well hatch has a visible supported instruction');
  assert.equal(m.get(2, 1, 1), 'polished_deepslate', 'the upper well sign rests on the existing ladder backing');
  assert.match(m.get(-2, -9, -4), /^dark_oak_sign\[/, 'the low key has a nearby instruction');
  assert.equal(m.get(-2, -10, -4), 'polished_deepslate', 'the lower sign rests on a built cellar plinth');
  assert.equal(m.get(-2, -8, -4), 'air', 'the cellar instruction keeps head clearance');
  assert.equal(m.get(0, -8, -5), 'black_stained_glass', 'the dark viewing pane remains before activation');
}

const village = model('settlement');
checkSettlement(village);

const brokenLadder = model('settlement');
brokenLadder.cells.set('1,-5,1', 'air');
assert.throws(() => checkSettlement(brokenLadder), /ladder is continuous/,
  'a missing ladder rung is detected');

const unsupportedLowerSign = model('settlement');
unsupportedLowerSign.cells.set('-2,-10,-4', 'air');
assert.throws(() => checkSettlement(unsupportedLowerSign), /built cellar plinth/,
  'an unsupported lower instruction is rejected');

const interactionBuilderCall = builder.indexOf('function quiet_trace:sites/details/interaction_settlement');
const lastJournalWrite = builder.lastIndexOf('item replace block');
const wayfindingBuilderCall = builder.indexOf('function quiet_trace:sites/settlement/wayfinding');
assert.ok(interactionBuilderCall >= 0 && lastJournalWrite > interactionBuilderCall && wayfindingBuilderCall > lastJournalWrite,
  'well instructions run after the original key, houses and journal containers');
assert.ok(wayfindingPart, 'the generated campaign contains the settlement instructions');
assert.ok(stagedBuild.includes(`construct_part/${wayfindingPart.replace('.mcfunction', '')}`),
  'the generated campaign dispatcher reaches the instruction fragment');
assert.match(scan,
  /execute if entity @s\[tag=qt_settlement\] unless score #v7 qt matches 1\.\.[^\r\n]*block ~0 ~-9 ~-4 minecraft:stone_button\[powered=true\] run function quiet_trace:story\/interaction\/settlement/,
  'the low key remains the actual site interaction');
assert.match(interaction, /story\/visit\/settlement[\s\S]*?minecraft:air[\s\S]*?minecraft:air/,
  'the key reveals the existing window opening');
assert.match(visit, /unless score #v7 qt matches 1\.\.[\s\S]*?#v7 qt 1/,
  'the existing site credit remains once-only');

console.log('Larkfield well access, contained water, supported ladder, direct low-key instructions and the existing copy-window interaction pass replay and blocking fixtures.');
