const assert = require('node:assert/strict');
const fs = require('node:fs');
const { model } = require('./geometry.cjs');
const layout = require('../tools/campaign-layout.json');

const builder = fs.readFileSync('data/quiet_trace/function/sites/switchyard/build.mcfunction', 'utf8');
const helperPath = 'data/quiet_trace/function/sites/switchyard/wayfinding.mcfunction';
const helper = fs.existsSync(helperPath) ? fs.readFileSync(helperPath, 'utf8') : '';
const scan = fs.readFileSync('data/quiet_trace/function/sites/interact_scan.mcfunction', 'utf8');
const interaction = fs.readFileSync('data/quiet_trace/function/story/interaction/switchyard.mcfunction', 'utf8');
const visit = fs.readFileSync('data/quiet_trace/function/story/visit/switchyard.mcfunction', 'utf8');
const stage = layout.sites.find(site => site.builder === 'switchyard')?.stage;
assert.ok(Number.isInteger(stage), 'the canonical Switchyard builder has a planned stage');

function checkSwitchyard(m) {
  assert.match(m.get(2, 2, 10), /^dark_oak_sign\[/, 'the instruction is beside the independent confirmation key');
  assert.equal(m.get(2, 1, 10), 'deepslate_bricks', 'the sign uses the existing solid floor-shell trim');
  assert.equal(m.get(2, 3, 10), 'air', 'the sign keeps clear headroom');
  assert.match(m.get(0, 1, 10), /^stone_button\[/, 'the original separate confirmation key remains');
  for (const x of [-4, 0, 4])
    assert.match(m.get(x, 3, 5), /^lever\[/, `the existing route lever at ${x} remains`);
  assert.equal(m.get(0, 1, 0), 'detector_rail[shape=east_west,powered=false]',
    'the centre detector track remains unchanged');
  for (const z of [-8, 8]) assert.match(m.get(0, 1, z), /^rail\[/, 'both outer sidings remain rails');
}

const yard = model('switchyard');
checkSwitchyard(yard);
const unsupported = model('switchyard');
unsupported.cells.set('2,1,10', 'air');
assert.throws(() => checkSwitchyard(unsupported), /solid floor-shell trim/,
  'an unsupported sign fixture fails');
const blocked = model('switchyard');
blocked.cells.set('2,3,10', 'stone_bricks');
assert.throws(() => checkSwitchyard(blocked), /clear headroom/,
  'blocked sign clearance is rejected');

assert.match(helper, /messages:\["SWITCH KEY","Turn 3 levers on","Press button","Middle track opens"\]/,
  'the label describes only the three existing route levers and separate key');
assert.ok(builder.indexOf('function quiet_trace:sites/switchyard/wayfinding') > builder.indexOf('function quiet_trace:sites/switchyard/roof'),
  'the sign runs after the existing roof and control-room construction');
assert.match(scan,
  /if entity @s\[tag=qt_switchyard\] unless score #v16 qt matches 1\.\. if block ~-4 ~3 ~5 minecraft:lever\[powered=true\] if block ~0 ~3 ~5 minecraft:lever\[powered=true\] if block ~4 ~3 ~5 minecraft:lever\[powered=true\] if block ~0 ~1 ~10 minecraft:stone_button\[powered=true\] run function quiet_trace:story\/interaction\/switchyard/,
  'the original three-lever-plus-key trigger remains unchanged');
assert.match(interaction, /^function quiet_trace:story\/visit\/switchyard/m,
  'the existing successful interaction still reaches its visit handler');
assert.match(visit, /unless score #v16 qt matches 1\.\. run scoreboard players add #visits qt 1[\s\S]*?scoreboard players set #v16 qt 1/,
  'the site completion credit remains once-only');
const root = 'data/quiet_trace/function/geography/campaign/generated';
const part = fs.readdirSync(`${root}/construct_part`).find(name =>
  new RegExp(`^${stage}_\\d+\\.mcfunction$`).test(name) &&
  fs.readFileSync(`${root}/construct_part/${name}`, 'utf8').includes('function quiet_trace:sites/switchyard/wayfinding'));
assert.ok(part, 'the generated campaign contains the new instruction pass');
assert.ok(fs.readFileSync(`${root}/construct/${stage}.mcfunction`, 'utf8')
  .includes(`construct_part/${part.replace('.mcfunction', '')}`),
  'the generated dispatcher reaches the instruction pass');

console.log('Switchyard control guidance, supported placement, all three existing levers, distinct confirmation key, and generated installer path pass replay and negative fixtures.');
