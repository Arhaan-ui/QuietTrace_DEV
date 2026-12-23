const assert = require('node:assert/strict');
const fs = require('node:fs');
const { model } = require('./geometry.cjs');
const layout = require('../tools/campaign-layout.json');

const builder = fs.readFileSync('data/quiet_trace/function/sites/relay_exchange/build.mcfunction', 'utf8');
const helperPath = 'data/quiet_trace/function/sites/relay_exchange/wayfinding.mcfunction';
const helper = fs.existsSync(helperPath) ? fs.readFileSync(helperPath, 'utf8') : '';
const scan = fs.readFileSync('data/quiet_trace/function/sites/interact_scan.mcfunction', 'utf8');
const interaction = fs.readFileSync('data/quiet_trace/function/story/interaction/relay_exchange.mcfunction', 'utf8');
const visit = fs.readFileSync('data/quiet_trace/function/story/visit/relay_exchange.mcfunction', 'utf8');
const stage = layout.sites.find(site => site.builder === 'relay_exchange')?.stage;
assert.ok(Number.isInteger(stage), 'the canonical Relay Exchange builder has a planned stage');

function checkRelay(m) {
  assert.match(m.get(2, 2, 5), /^dark_oak_sign\[/, 'the short instruction is beside the recording key');
  assert.equal(m.get(2, 1, 5), 'deepslate_bricks', 'the sign uses existing solid wall trim');
  assert.equal(m.get(2, 3, 5), 'air', 'the instruction has overhead clearance');
  assert.match(m.get(0, 1, 5), /^stone_button\[/, 'the original single recording key remains');
  for (const [x, z] of [[-9, -8], [9, -8], [-9, 8], [9, 8]])
    assert.match(m.get(x, 1, z), /^oxidized_copper_bulb\[/, `indicator at ${x},${z} remains`);
  assert.equal(m.get(-8, 1, 0), 'detector_rail[shape=east_west,powered=false,waterlogged=false]',
    'the independent trolley detector remains unchanged');
}

const relay = model('relay_exchange');
checkRelay(relay);
const unsupported = model('relay_exchange');
unsupported.cells.set('2,1,5', 'air');
assert.throws(() => checkRelay(unsupported), /solid wall trim/, 'an unsupported label fixture fails');
const blocked = model('relay_exchange');
blocked.cells.set('2,3,5', 'stone_bricks');
assert.throws(() => checkRelay(blocked), /overhead clearance/, 'blocked sign clearance is rejected');

assert.match(helper, /messages:\["RECORD KEY","Press once","Watch four lamps","Look below key"\]/,
  'the sign explains the existing single-key response without replacing the journal');
assert.ok(builder.indexOf('function quiet_trace:sites/relay_exchange/wayfinding') > builder.indexOf('function quiet_trace:sites/relay_exchange/bus_wall'),
  'the label runs after the existing builder setup');
assert.match(scan,
  /if entity @s\[tag=qt_relay_exchange\] unless score #v13 qt matches 1\.\. if block ~0 ~1 ~5 minecraft:stone_button\[powered=true\] run function quiet_trace:story\/interaction\/relay_exchange/,
  'the label points to the existing recording key trigger');
assert.match(interaction, /^function quiet_trace:story\/visit\/relay_exchange/m,
  'the existing one-key interaction still reaches its visit handler');
assert.match(visit, /unless score #v13 qt matches 1\.\. run scoreboard players add #visits qt 1[\s\S]*?scoreboard players set #v13 qt 1/,
  'the site completion credit remains once-only');
const root = 'data/quiet_trace/function/geography/campaign/generated';
const part = fs.readdirSync(`${root}/construct_part`).find(name =>
  new RegExp(`^${stage}_\\d+\\.mcfunction$`).test(name) &&
  fs.readFileSync(`${root}/construct_part/${name}`, 'utf8').includes('function quiet_trace:sites/relay_exchange/wayfinding'));
assert.ok(part, 'the generated campaign contains the instruction pass');
assert.ok(fs.readFileSync(`${root}/construct/${stage}.mcfunction`, 'utf8')
  .includes(`construct_part/${part.replace('.mcfunction', '')}`),
  'the generated dispatcher reaches the instruction pass');

console.log('Relay Exchange’s single-key instructions, supported trim placement, four indicators, independent trolley control, and generated installer path pass replay and negative fixtures.');
