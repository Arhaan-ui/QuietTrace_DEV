const assert = require('node:assert/strict');
const fs = require('node:fs');
const { model } = require('./geometry.cjs');

const buildPath = 'data/quiet_trace/function/sites/fifth_ledger/build.mcfunction';
const guidePath = 'data/quiet_trace/function/sites/fifth_ledger/index_wall.mcfunction';
const build = fs.readFileSync(buildPath, 'utf8');
const guide = fs.readFileSync(guidePath, 'utf8');
const ledger = model('fifth_ledger');
const stations = [
  { name: 'NORTHWEST KEY', x: -13, z: -4, sign: [-13, 1, -6] },
  { name: 'NORTHEAST KEY', x: 13, z: -4, sign: [13, 1, -6] },
  { name: 'SOUTHWEST KEY', x: -13, z: 4, sign: [-13, 1, 6] },
  { name: 'SOUTHEAST KEY', x: 13, z: 4, sign: [13, 1, 6] }
];

assert.ok(build.includes('function quiet_trace:sites/fifth_ledger/index_wall'),
  'the canonical builder reaches the local four-key guidance');
assert.ok(fs.readFileSync('data/quiet_trace/function/geography/campaign/generated/construct_part/26_20.mcfunction', 'utf8')
  .includes('function quiet_trace:sites/fifth_ledger/index_wall'),
  'staged campaign construction reaches the four-key guidance');

for (const station of stations) {
  const [sx, sy, sz] = station.sign;
  const command = guide.split(/\r?\n/).find(line =>
    line.startsWith(`setblock ~${sx} ~${sy} ~${sz} minecraft:dark_oak_sign`)) || '';
  assert.ok(command.includes(station.name), `${station.name} has a local label`);
  assert.ok(command.includes('Press once') && command.includes('Any order') && command.includes('One of four'),
    `${station.name} states the simple, order-independent action`);
  assert.match(ledger.get(sx, sy, sz), /^dark_oak_sign\[rotation=8,waterlogged=false\]/,
    `${station.name} is present in the builder replay`);
  assert.equal(ledger.get(sx, sy - 1, sz), 'polished_deepslate',
    `${station.name} stands on the authored hall floor`);
  assert.match(ledger.get(station.x, 2, station.z), /^stone_button\[/,
    `${station.name} leaves its original index key in place`);
}

assert.equal((guide.match(/minecraft:dark_oak_sign\[/g) || []).length, 4,
  'the signage labels exactly four keys');
assert.equal(ledger.get(0, 1, 0), 'lectern[facing=north,has_book=false]',
  'the central recess remains an unassigned, bookless position');
assert.equal(ledger.get(0, 2, 14), 'stone_button[face=floor,facing=north,powered=false]',
  'the recorder button remains separate from all four index keys');
assert.doesNotMatch(guide, /setblock ~0 ~[12] ~0 .*sign/,
  'no fifth sign or signature is added at the central recess');

console.log('Four Ledger key labels, authored floor supports, original controls, blank center and staged builder call pass literal replay.');
