const assert = require('node:assert/strict');
const { model, read } = require('./geometry.cjs');

const quarry = model('quarry');
const fasciaXs = [-24, -17, -9, -1, 8, 13, 24];
for (const x of fasciaXs) for (const z of [-6, 4])
  assert.equal(quarry.get(x, -12, z), 'waxed_exposed_cut_copper',
    `Line Zero's long edge fascia uses subdued aged copper at ${x},-12,${z}`);

for (const x of [-11, -4]) for (const z of [-6, 3]) {
  assert.equal(quarry.get(x, 1, z), 'deepslate_bricks', `headframe base shoe ${x},1,${z}`);
  assert.equal(quarry.get(x, 7, z), 'waxed_weathered_cut_copper', `single patina band ${x},7,${z}`);
  assert.equal(quarry.get(x, 12, z), 'dark_oak_log[axis=x]', `headframe top beam ${x},12,${z}`);
}

for (const x of [16, 22]) for (const z of [7, 12])
  assert.equal(quarry.get(x, 2, z), 'waxed_exposed_cut_copper',
    `loading-stage hoist shoe retains a restrained metal accent at ${x},2,${z}`);

for (let x = -23; x <= -13; x++) for (let z = 5; z <= 15; z++)
  assert.equal(quarry.get(x, 5, z), 'deepslate_tiles',
    `the west relay shelter roof is a restrained mineral surface at ${x},5,${z}`);

for (let x = -13; x <= -3; x++) for (const z of [9, 10]) {
  assert.equal(quarry.get(x, 0, z), x === -13 ? 'yellow_terracotta' : 'polished_deepslate',
    `the west relay service apron is continuous at ${x},0,${z}`);
  for (const y of [1, 2, 3]) assert.equal(quarry.get(x, y, z), 'air',
    `the west relay apron keeps its headroom at ${x},${y},${z}`);
}
assert(quarry.reachable([-13,1,9]).has('0,1,9'),
  'a player can walk from the west relay shelter threshold to the stair landing');
const relayHutParts = require('node:fs').readdirSync('data/quiet_trace/function/geography/campaign/generated/construct_part')
  .filter(name => /^8_\d+\.mcfunction$/.test(name))
  .filter(name => require('node:fs').readFileSync(`data/quiet_trace/function/geography/campaign/generated/construct_part/${name}`, 'utf8')
    .includes('function quiet_trace:sites/details/relay_hut'));
assert.equal(relayHutParts.length, 1, 'campaign stage 8 dispatches the same relay hut and apron builder once');

for (const x of [-15, -5, 5, 15])
  assert.equal(quarry.get(x, -9, 2), 'waxed_weathered_cut_copper',
    `the four detector housings retain their shared patina signal at ${x},-9,2`);

console.log('Morrow Cut patina is reduced on broad structural bands while functional detector accents remain distinct.');
