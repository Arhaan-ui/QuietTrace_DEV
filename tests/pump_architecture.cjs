const assert = require('node:assert/strict');
const fs = require('node:fs');
const { model } = require('./geometry.cjs');

const builder = fs.readFileSync('data/quiet_trace/function/sites/pump/build.mcfunction', 'utf8');
assert.match(builder, /function quiet_trace:sites\/pump\/construct_vault/,
  'the GenMC vault is reachable from its canonical builder');
const construct = fs.readFileSync('data/quiet_trace/function/sites/pump/construct_vault.mcfunction', 'utf8');
assert.match(construct, /function quiet_trace:sites\/pump\/vault_part\/0/);
assert.ok(construct.trim().endsWith('function quiet_trace:sites/pump/finish_vault'),
  'journal and control wayfinding are restored after the geometry');

// The canonical installer excavates the shared underground cavern immediately
// before the Pump builder. Include that real predecessor so inherited air is
// distinguished from unknown, untouched terrain in the geometry model.
const pump = model('pump');
for (const x of [-5, 5]) {
  for (const z of [-11, -10, -9, -8])
    assert.match(pump.get(x, -1, z), /^water(?:\[|$)/,
      `sluice channel at ${x},${z} must physically join the basin`);
  for (const z of [-11, -10, -9])
    assert.equal(pump.get(x, 0, z), 'light_gray_stained_glass',
      `water remains visible beneath the safe inspection cover at ${x},${z}`);
}
for (const z of [-11, -10, -9]) {
  for (const x of [-6, -4, 4, 6])
    assert.match(pump.get(x, -1, z), /deepslate_bricks/,
      `inlet side wall is continuous at ${x},${z}`);
}
for (const x of [-6, 6]) {
  assert.match(pump.get(x, -2, 2), /polished_deepslate/,
    `inspection grate has a floor-bearing pier at ${x},2`);
  assert.match(pump.get(x, -1, 2), /polished_deepslate/,
    `inspection grate pier reaches the underside at ${x},2`);
}
for (let x = -6; x <= 6; x++) {
  for (let z = 1; z <= 3; z++)
    assert.equal(pump.get(x, 0, z), [-2,4].includes(x) ? 'polished_andesite' : 'waxed_weathered_copper_grate',
      `supported inspection surface missing at ${x},${z}`);
  for (const y of [1, 2, 3])
    assert.equal(pump.get(x, y, 2), 'air', `inspection headroom blocked at ${x},${y},2`);
}
for (const x of [-9, 9]) {
  assert.match(pump.get(x < 0 ? -10 : 10, 2, 0), /polished_deepslate/,
    `level gauge backing missing at x=${x}`);
  for (const y of [1, 2, 3])
    assert.equal(pump.get(x, y, 0), 'white_concrete',
      `white level mark missing at ${x},${y},0`);
}

assert.match(pump.get(-5, 2, -7), /^lever\[/, 'left sluice handle remains in place');
assert.match(pump.get(5, 2, -7), /^lever\[/, 'right sluice handle remains in place');
assert.match(pump.get(-5, 3, -6), /copper_bulb/, 'left state indicator remains intact');
assert.match(pump.get(5, 3, -6), /copper_bulb/, 'right state indicator remains intact');
assert.equal(pump.get(-7, 0, 2), 'yellow_terracotta', 'left grate entry stays marked');
assert.equal(pump.get(7, 0, 2), 'yellow_terracotta', 'right grate entry stays marked');

console.log('Low Water channels, visible flowline, level marks and supported inspection grate passed literal builder replay.');
