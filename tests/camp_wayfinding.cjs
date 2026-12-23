const assert = require('node:assert/strict');
const { model, read } = require('./geometry.cjs');

const camp = model('camp');
assert.equal(camp.get(14, 0, 2), 'spruce_planks',
  'the instruction remains supported on the existing observation-deck floor');
const sign = camp.get(14, 1, 2) || '';
assert.match(sign, /^spruce_sign\[rotation=8,waterlogged=false\]/,
  'the camp instruction is placed beside the shutter controls');
// The shared literal geometry parser tokenizes on whitespace; check the full
// raw sign command after its block placement is confirmed at the composed cell.
const signCommand = read('sites/details/interaction_camp').split(/\r?\n/)
  .find(line => line.startsWith('setblock ~14 ~1 ~2 minecraft:spruce_sign')) || '';
assert(signCommand, 'the composed control detail emits the sign at the checked cell');
assert.equal((signCommand.match(/SET BOTH LEVERS/g) || []).length, 2,
  'the operating instruction is readable from either approach side');
assert.equal((signCommand.match(/WATCH TWO LAMPS/g) || []).length, 2,
  'the visible response is identified on either side');
assert.match(signCommand, /has_glowing_text:1b/);
assert.equal(camp.get(13, 1, 1).split(/[\[{]/)[0], 'lever',
  'the west shutter lever remains in its authored location');
assert.equal(camp.get(16, 1, 1).split(/[\[{]/)[0], 'lever',
  'the east shutter lever remains in its authored location');
assert.match(camp.get(14, 1, 1), /oxidized_copper_bulb/,
  'the first response lamp remains visible');
assert.match(camp.get(15, 1, 1), /oxidized_copper_bulb/,
  'the second response lamp remains visible');
assert.match(read('sites/interact_scan'),
  /execute if entity @s\[tag=qt_camp\] unless score #v8 qt matches 1\.\. if block ~13 ~1 ~1 minecraft:lever\[powered=true\] if block ~16 ~1 ~1 minecraft:lever\[powered=true\] run function quiet_trace:story\/interaction\/camp/,
  'the local sign describes the actual two-lever completion condition');

const accessPost = camp.get(10, 0, -4) || '';
const accessSign = camp.get(10, 1, -4) || '';
assert.match(accessPost, /^stripped_spruce_log\[axis=y\]/,
  'the ground-level map-deck direction post has a solid support');
assert.match(accessSign, /^dark_oak_sign\[rotation=8,waterlogged=false\]/,
  'a supported yellow direction sign marks the mast approach');
assert.equal(camp.get(10, -1, -4), 'coarse_dirt',
  'the direction post rests on the existing site apron');
const accessCommand = read('sites/details/interaction_camp').split(/\r?\n/)
  .find(line => line.startsWith('setblock ~10 ~1 ~-4 minecraft:dark_oak_sign')) || '';
assert(accessCommand.includes('MAP DECK') && accessCommand.includes('Ladder inside mast') &&
  accessCommand.includes('Set both levers') && accessCommand.includes('Watch two lamps'),
  'the ground sign gives the objective, route and response in plain language');
assert.equal(camp.get(13, 1, 1).split(/[\[{]/)[0], 'lever',
  'the new direction post does not replace either summit control');
assert.equal(camp.get(16, 1, 1).split(/[\[{]/)[0], 'lever',
  'the second summit control remains at its authored coordinate');

console.log('Upper Survey Camp shutter controls have a readable local instruction and retain their lamp response.');
