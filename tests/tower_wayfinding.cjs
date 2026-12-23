const assert = require('node:assert/strict');
const fs = require('node:fs');
const { model } = require('./geometry.cjs');
const tower = model('tower');
const root = 'data/quiet_trace/function/';
const read = path => fs.readFileSync(`${root}${path}.mcfunction`, 'utf8');
const wayfinding = read('sites/tower/wayfinding');
for (const [x, y, z, label] of [[3, 1, 2, 'TOWER CLIMB'], [2, 41, 1, 'SUMMIT RELAY']]) {
  assert.match(tower.get(x, y, z), /dark_oak_sign\[/);
  const line = wayfinding.split(/\r?\n/).find(value => value.startsWith(`setblock ~${x} ~${y} ~${z} `));
  assert.ok(line && line.includes(label) && line.includes('color:"yellow"'));
  assert.match(tower.get(x, y - 1, z), /^(dark_oak_planks|polished_andesite|waxed_oxidized_cut_copper)$/);
}
for (const instruction of ['Main stairs inside', 'Ladder is backup', 'Press key once']) assert.ok(wayfinding.includes(instruction));
assert.match(read('sites/tower/build'), /function quiet_trace:sites\/tower\/construct/);
assert.match(read('sites/tower/construct').trimEnd(), /function quiet_trace:sites\/tower\/wayfinding$/);
assert.match(read('geography/campaign/generated/construct/7'), /function quiet_trace:sites\/tower\/construct/);
assert.match(read('runtime/tick'), /qt_tower.*~ ~41 ~.*stone_button\[powered=true\].*positioned ~ ~24 ~ run function quiet_trace:story\/interaction\/tower/);
console.log('Signal Tower ground and raised-summit wayfinding, canonical construction, and relay scan passed.');
