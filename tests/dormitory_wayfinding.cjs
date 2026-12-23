const assert = require('node:assert/strict');
const fs = require('node:fs');
const { model } = require('./geometry.cjs');
const layout = require('../tools/campaign-layout.json');

const builder = fs.readFileSync('data/quiet_trace/function/sites/dormitory/build.mcfunction', 'utf8');
const helperPath = 'data/quiet_trace/function/sites/dormitory/wayfinding.mcfunction';
const helper = fs.existsSync(helperPath) ? fs.readFileSync(helperPath, 'utf8') : '';
const scan = fs.readFileSync('data/quiet_trace/function/sites/interact_scan.mcfunction', 'utf8');
const interaction = fs.readFileSync('data/quiet_trace/function/story/interaction/dormitory.mcfunction', 'utf8');
const visit = fs.readFileSync('data/quiet_trace/function/story/visit/dormitory.mcfunction', 'utf8');
const stage = layout.sites.find(site => site.builder === 'dormitory')?.stage;
assert.ok(Number.isInteger(stage), 'the canonical Dormitory builder has a planned stage');

function checkDormitory(m) {
  assert.match(m.get(1, 2, 9), /^dark_oak_sign\[/, 'the roster instruction stands beside the floor key');
  assert.equal(m.get(1, 1, 9), 'stone_bricks', 'the sign uses the existing solid trim for support');
  assert.equal(m.get(1, 3, 9), 'air', 'the sign retains overhead clearance');
  assert.match(m.get(0, 1, 9), /^stone_button\[/, 'the existing floor key remains in place');
  assert.match(m.get(0, 1, 7), /^bell\[/, 'the separate roster bell remains in place');
  for (const x of [-9, 6])
    assert.match(m.get(x, 1, -6), /^gray_bed\[/, 'the assigned bunks remain unchanged');
  for (let dx = -2; dx <= 2; dx++)
    for (let dz = -8; dz <= -6; dz++)
      assert.match(m.get(dx, 1, dz), /^spruce_fence$|^air$|^stone_bricks$|^polished_deepslate$|^spruce_planks$/,
        'the central empty frame remains architectural space, not an added bed or fifth identity');
  assert.match(m.get(18, 1, 0), /^iron_bars|^rail\[/, 'the east gate remains on its original rail line');
}

const dormitory = model('dormitory');
checkDormitory(dormitory);
const unsupported = model('dormitory');
unsupported.cells.set('1,1,9', 'air');
assert.throws(() => checkDormitory(unsupported), /solid trim/, 'an unsupported instruction fixture fails');
const blocked = model('dormitory');
blocked.cells.set('1,3,9', 'stone_bricks');
assert.throws(() => checkDormitory(blocked), /overhead clearance/, 'blocked sign clearance is rejected');

assert.match(helper, /messages:\["ROSTER KEY","Press floor button","East rail opens","Follow it out"\]/,
  'the label explains the existing simple input and immediate feedback');
assert.ok(builder.indexOf('function quiet_trace:sites/dormitory/wayfinding') > builder.indexOf('function quiet_trace:sites/dormitory/roof'),
  'wayfinding is placed after the original room and roof');
assert.match(scan,
  /if entity @s\[tag=qt_dormitory\] unless score #v12 qt matches 1\.\. if block ~0 ~1 ~9 minecraft:stone_button\[powered=true\] run function quiet_trace:story\/interaction\/dormitory/,
  'the instruction points to the original roster button trigger');
assert.match(interaction, /^function quiet_trace:story\/visit\/dormitory/m,
  'the existing button response remains connected');
assert.match(visit, /unless score #v12 qt matches 1\.\. run scoreboard players add #visits qt 1[\s\S]*?scoreboard players set #v12 qt 1/,
  'the existing site credit remains once-only');
const root = 'data/quiet_trace/function/geography/campaign/generated';
const part = fs.readdirSync(`${root}/construct_part`).find(name =>
  new RegExp(`^${stage}_\\d+\\.mcfunction$`).test(name) &&
  fs.readFileSync(`${root}/construct_part/${name}`, 'utf8').includes('function quiet_trace:sites/dormitory/wayfinding'));
assert.ok(part, 'the generated installer contains the roster label');
assert.ok(fs.readFileSync(`${root}/construct/${stage}.mcfunction`, 'utf8')
  .includes(`construct_part/${part.replace('.mcfunction', '')}`),
  'the construction dispatcher reaches its generated fragment');

console.log('Dormitory roster key instructions, supported placement, original bell/rail interaction, and the unassigned empty frame pass replay and negative fixtures.');
