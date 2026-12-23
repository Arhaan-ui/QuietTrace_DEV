const assert = require('node:assert/strict');
const fs = require('node:fs');
const { model } = require('./geometry.cjs');
const layout = require('../tools/campaign-layout.json');

const builder = fs.readFileSync('data/quiet_trace/function/sites/carriage_hall/build.mcfunction', 'utf8');
const helperPath = 'data/quiet_trace/function/sites/carriage_hall/wayfinding.mcfunction';
const helper = fs.existsSync(helperPath) ? fs.readFileSync(helperPath, 'utf8') : '';
const scan = fs.readFileSync('data/quiet_trace/function/sites/interact_scan.mcfunction', 'utf8');
const interaction = fs.readFileSync('data/quiet_trace/function/story/interaction/carriage_hall.mcfunction', 'utf8');
const visit = fs.readFileSync('data/quiet_trace/function/story/visit/carriage_hall.mcfunction', 'utf8');
const stage = layout.sites.find(site => site.builder === 'carriage_hall')?.stage;
assert.ok(Number.isInteger(stage), 'the canonical Carriage Hall builder has a planned stage');

function checkHall(m) {
  assert.match(m.get(-20, 2, -14), /^dark_oak_sign\[/, 'the cart instructions sit beside the cart locker');
  assert.equal(m.get(-20, 1, -14), 'deepslate_bricks', 'the cart label uses existing solid wall trim');
  assert.equal(m.get(-20, 3, -14), 'air', 'the cart label retains overhead clearance');
  assert.match(m.get(-21, 1, -14), /^barrel\[/, 'the original cart and timetable locker remains');
  assert.match(m.get(2, 2, 13), /^dark_oak_sign\[/, 'the completion instruction sits beside the south key');
  assert.equal(m.get(2, 1, 13), 'spruce_planks', 'the south label stands on the existing coach floor');
  assert.equal(m.get(2, 3, 13), 'air', 'the south label retains overhead clearance');
  assert.match(m.get(0, 1, 13), /^stone_button\[/, 'the original separate completion key remains');
  assert.equal(m.get(-41, 1, 0), 'rail[shape=east_west]', 'the cart has ordinary rail west of the first booster');
  assert.equal(m.get(-40, 1, 0), 'powered_rail[shape=east_west,powered=true,waterlogged=false]',
    'the authored first launch booster remains powered');
  for (const x of [-15, 0, 15])
    assert.match(m.get(x, 1, 0), /^detector_rail\[/, `detector at ${x} remains in sequence`);
}

const hall = model('carriage_hall');
checkHall(hall);
const brokenSupport = model('carriage_hall');
brokenSupport.cells.set('-20,1,-14', 'air');
assert.throws(() => checkHall(brokenSupport), /solid wall trim/, 'an unsupported locker sign fixture fails');
const blockedHeadroom = model('carriage_hall');
blockedHeadroom.cells.set('2,3,13', 'stone_bricks');
assert.throws(() => checkHall(blockedHeadroom), /overhead clearance/, 'blocked south-key label clearance is rejected');

assert.match(helper, /messages:\["CARRIAGE CART","Place west of boost","Board while still","Ride 3 plates"\]/,
  'the cart label identifies the stationary ordinary-rail pickup before the boost');
assert.match(helper, /messages:\["SOUTH KEY","After 3 plates","Press once","East gate opens"\]/,
  'the second label describes the existing completion input');
assert.ok(builder.indexOf('function quiet_trace:sites/carriage_hall/wayfinding') > builder.indexOf('function quiet_trace:sites/carriage_hall/timetable_wall'),
  'the wayfinding is placed after the original timetable and rail construction');
assert.match(builder, /container\.12 with minecraft:minecart 1[\s\S]*?container\.13 with minecraft:written_book/,
  'the cart and existing timetable remain in their original barrel slots');
assert.match(scan,
  /if score #car_step qt matches 3 unless score #v17 qt matches 1\.\. if block ~0 ~1 ~13 minecraft:stone_button\[powered=true\] run function quiet_trace:story\/interaction\/carriage_hall/,
  'the gate key still requires all three detector steps');
assert.match(interaction, /^function quiet_trace:story\/visit\/carriage_hall/m,
  'the existing completion response remains connected');
assert.match(visit, /unless score #v17 qt matches 1\.\. run scoreboard players add #visits qt 1[\s\S]*?scoreboard players set #v17 qt 1/,
  'the site completion credit remains once-only');
const root = 'data/quiet_trace/function/geography/campaign/generated';
const part = fs.readdirSync(`${root}/construct_part`).find(name =>
  new RegExp(`^${stage}_\\d+\\.mcfunction$`).test(name) &&
  fs.readFileSync(`${root}/construct_part/${name}`, 'utf8').includes('function quiet_trace:sites/carriage_hall/wayfinding'));
assert.ok(part, 'the generated campaign contains the new instruction pass');
assert.ok(fs.readFileSync(`${root}/construct/${stage}.mcfunction`, 'utf8')
  .includes(`construct_part/${part.replace('.mcfunction', '')}`),
  'the generated dispatcher reaches the instruction pass');

console.log('Carriage Hall’s cart and key guidance, stationary ordinary-rail pickup, three detectors, gated key, and generated installer path pass replay and negative fixtures.');
