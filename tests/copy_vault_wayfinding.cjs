const assert = require('node:assert/strict');
const fs = require('node:fs');
const { model } = require('./geometry.cjs');
const layout = require('../tools/campaign-layout.json');

const builder = fs.readFileSync('data/quiet_trace/function/sites/copy_vault/build.mcfunction', 'utf8');
const helperPath = 'data/quiet_trace/function/sites/copy_vault/wayfinding.mcfunction';
const helper = fs.existsSync(helperPath) ? fs.readFileSync(helperPath, 'utf8') : '';
const scan = fs.readFileSync('data/quiet_trace/function/sites/interact_scan.mcfunction', 'utf8');
const interaction = fs.readFileSync('data/quiet_trace/function/story/interaction/copy_vault.mcfunction', 'utf8');
const visit = fs.readFileSync('data/quiet_trace/function/story/visit/copy_vault.mcfunction', 'utf8');
const stage = layout.sites.find(site => site.builder === 'copy_vault')?.stage;
assert.ok(Number.isInteger(stage), 'the canonical Copy Vault builder has a planned stage');

function checkVault(m) {
  assert.match(m.get(0, 2, -7), /^dark_oak_sign\[/, 'the instruction is above the center of the four-key work area');
  assert.equal(m.get(0, 1, -7), 'deepslate_bricks', 'the sign stands on the authored lower shell floor');
  assert.equal(m.get(0, 3, -7), 'air', 'the sign keeps clear headroom');
  for (const [x, z] of [[-6, -3], [6, -3], [-6, 3], [6, 3]])
    assert.match(m.get(x, 1, z), /^stone_button\[/, `desk key at ${x},${z} remains in place`);
  assert.match(m.get(0, 1, -3), /^stone_button\[/, 'the middle gate button remains separate from the four desk keys');
  assert.equal(m.get(0, 1, 0), 'rail[shape=east_west]', 'the central travel rail is unchanged');
}

const vault = model('copy_vault');
checkVault(vault);
const unsupported = model('copy_vault');
unsupported.cells.set('0,1,-7', 'air');
assert.throws(() => checkVault(unsupported), /lower shell floor/, 'an unsupported sign fixture fails');
const blocked = model('copy_vault');
blocked.cells.set('0,3,-7', 'stone_bricks');
assert.throws(() => checkVault(blocked), /headroom/, 'a blocked instruction fixture fails');

assert.match(helper, /messages:\["FOUR DESK KEYS","Any order","Read side slip","Then middle gate"\]/,
  'the label states the existing four-key sequence without replacing the journal');
assert.ok(builder.indexOf('function quiet_trace:sites/copy_vault/duplicate_wall') >= 0,
  'the original duplicate-wall architecture remains in the builder');
assert.ok(builder.indexOf('function quiet_trace:sites/copy_vault/wayfinding') > builder.indexOf('function quiet_trace:sites/copy_vault/duplicate_wall'),
  'the label is placed after the existing structure details');
for (const [flag, x, z, fn] of [
  ['#copy_a', -6, -3, 'copy_a'], ['#copy_b', 6, -3, 'copy_b'],
  ['#copy_c', -6, 3, 'copy_c'], ['#copy_d', 6, 3, 'copy_d']
]) {
  assert.match(scan, new RegExp(`unless score ${flag} qt matches 1\\.\\. if block ~${x} ~1 ~${z} minecraft:stone_button\\[powered=true\\] run function quiet_trace:story/mechanism/${fn}`),
    `${flag} remains tied to its original button`);
}
assert.match(scan,
  /if score #copy_a qt matches 1 if score #copy_b qt matches 1 if score #copy_c qt matches 1 if score #copy_d qt matches 1 unless score #v15 qt matches 1\.\./,
  'the unchanged scanner still requires the four existing keys');
assert.match(interaction, /^function quiet_trace:story\/visit\/copy_vault/m,
  'the original completion response remains connected');
assert.match(visit, /unless score #v15 qt matches 1\.\. run scoreboard players add #visits qt 1[\s\S]*?scoreboard players set #v15 qt 1/,
  'the existing completion credit remains once-only');

const generatedRoot = 'data/quiet_trace/function/geography/campaign/generated';
const part = fs.readdirSync(`${generatedRoot}/construct_part`).find(name =>
  new RegExp(`^${stage}_\\d+\\.mcfunction$`).test(name) &&
  fs.readFileSync(`${generatedRoot}/construct_part/${name}`, 'utf8').includes('function quiet_trace:sites/copy_vault/wayfinding'));
assert.ok(part, 'the generated campaign contains the new instruction pass');
assert.ok(fs.readFileSync(`${generatedRoot}/construct/${stage}.mcfunction`, 'utf8')
  .includes(`construct_part/${part.replace('.mcfunction', '')}`),
  'the generated dispatcher reaches the instruction');

console.log('Copy Vault key instructions, supported central placement, all original controls, and the generated installer path pass literal replay and negative fixtures.');
