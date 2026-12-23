const assert = require('node:assert/strict');
const fs = require('node:fs');
const { model } = require('./geometry.cjs');

const gate = model('last_survey_gate');
const supports = [
  [-10, 10], [10, 10], [-10, 24], [10, 24]
];

for (const [x, z] of supports) {
  for (let y = 1; y <= 16; y++) {
    for (let dx = -1; dx <= 1; dx++) for (let dz = -1; dz <= 1; dz++) {
      assert.equal(gate.get(x + dx, y, z + dz), 'polished_blackstone_bricks',
        `the court lintel pier is continuous at ${x + dx},${y},${z + dz}`);
    }
  }
  for (let dx = -2; dx <= 2; dx++) for (let dz = -1; dz <= 1; dz++) {
    assert.equal(gate.get(x + dx, 0, z + dz), 'polished_blackstone_bricks',
      `the court pier has a grounded footing at ${x + dx},0,${z + dz}`);
    assert.equal(gate.get(x + dx, 17, z + dz), 'polished_blackstone_bricks',
      `the court pier has a capital under the lintel at ${x + dx},17,${z + dz}`);
  }
  assert.match(gate.get(x, 18, z), /^dark_oak_log\[axis=x\]/,
    `the pier meets the timber lintel at ${x},18,${z}`);
  assert.equal(gate.get(x, 19, z), 'deepslate_tiles',
    `the lintel roof remains over the pier at ${x},19,${z}`);
}

const consoleControls = [
  [-21, -16, 'E. VALE'], [21, -16, 'MARA BELL'],
  [-21, 18, 'ILYAN ROOK'], [21, 18, 'ADA DYER']
];
for (const [x, z, name] of consoleControls) {
  assert.match(gate.get(x, 1, z), /^lever\[/, `${name} console remains usable`);
  const sign = gate.get(x, 1, z + 1);
  assert.match(sign, /dark_oak_sign/, `${name} console has an adjacent sign`);
  assert(sign.includes(name), `${name} sign identifies its console`);
  assert(sign.includes('SET MARK'), `${name} sign explains the local action`);
}

assert.match(gate.get(0, 1, 24), /^stone_button\[/,
  'the separate record key remains at the south court plinth');
const keySign = gate.get(0, 1, 26);
assert(keySign.includes('SET FOUR MARKS') && keySign.includes('PRESS KEY AFTER') && keySign.includes('ALL FOUR'),
  'the court key sign explains that all four marks precede the separate key');
for (let x = -48; x <= 48; x++) {
  if (x === 18) assert.equal(gate.get(x, 0, 0), 'iron_bars',
    'the existing finale gate remains closed across the rail before its solved state');
  else assert.match(gate.get(x, 0, 0), /rail\[shape=east_west/,
    `court supports do not interrupt the through-rail at ${x},0,0`);
}

const constructionParts = fs.readdirSync('data/quiet_trace/function/geography/campaign/generated/construct_part')
  .filter(file => file.endsWith('.mcfunction'))
  .map(file => fs.readFileSync(`data/quiet_trace/function/geography/campaign/generated/construct_part/${file}`, 'utf8'));
assert(constructionParts.some(text => text.includes('function quiet_trace:sites/last_survey_gate/arch_supports')),
  'the campaign dispatcher reaches the new Gate court supports');

console.log('Last Survey Gate court supports, clear control labels, and the unchanged rail/key interfaces passed literal builder replay.');
