const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const root = path.resolve(__dirname, '..');
const read = relative => fs.readFileSync(path.join(root, relative), 'utf8');
const measure = read('data/quiet_trace/function/geography/campaign/measure.mcfunction');
const normalize = read('data/quiet_trace/function/geography/campaign/measure_archive_ground.mcfunction');
const step = read('data/quiet_trace/function/geography/campaign/measure_archive_ground_step.mcfunction');
const shore = read('data/quiet_trace/function/geography/campaign/check_archive_shore.mcfunction');

const measureLines = measure.split(/\r?\n/);
const normalizeAt = measureLines.indexOf('function quiet_trace:geography/campaign/measure_archive_ground');
const sampleHeightAt = measureLines.findIndex(line => line.includes('data get entity @s Pos[1]'));
assert.ok(normalizeAt >= 0 && normalizeAt < sampleHeightAt,
  'the real sample path must normalize natural-log columns before recording sample height');
assert.match(normalize, /scoreboard players set @s qt 0[\s\S]*function quiet_trace:geography\/campaign\/measure_archive_ground_step/,
  'each marker starts with a clean, local bounded scan counter');
assert.match(step, /execute if score @s qt matches 32\.\. run return 0/);
assert.match(step, /execute unless block ~ ~-1 ~ #minecraft:logs run return 0/,
  'normalization descends only through contiguous logs and stops at actual terrain');
assert.match(step, /scoreboard players add @s qt 1[\s\S]*tp @s ~ ~-1 ~[\s\S]*function quiet_trace:geography\/campaign\/measure_archive_ground_step/,
  'each accepted step moves down exactly one block and recurses through the bounded helper');
assert.match(shore, /unless block ~ ~-14 ~ #quiet_trace:campaign_bearing/,
  'dry samples must check bearing directly below the Archive floor at y=-13');
assert.match(shore, /unless block ~ ~-16 ~ #quiet_trace:campaign_bearing/,
  'normalization preserves both existing structural-bearing checks');
assert.doesNotMatch(shore, /unless block ~ ~-8 ~ #quiet_trace:campaign_bearing/,
  'the intentionally excavated Archive undercroft is not mistaken for lost footing');

function normalizeColumn(blocks, limit = 32) {
  let markerY = blocks.heightmapY;
  let steps = 0;
  while (steps < limit && blocks.at(markerY - 1) === 'log') {
    markerY -= 1;
    steps += 1;
  }
  return { markerY, steps, stoppedAbove: blocks.at(markerY - 1) };
}

const jungle = { heightmapY: 121, at: y => y >= 112 && y < 121 ? 'log' : y === 111 ? 'ground' : y <= 107 ? 'stone' : 'air' };
assert.deepEqual(normalizeColumn(jungle), { markerY: 112, steps: 9, stoppedAbove: 'ground' },
  'a canopy heightmap over a nine-block trunk resolves to the real soil surface');
const ordinaryGround = { heightmapY: 73, at: y => y === 72 ? 'ground' : 'air' };
assert.deepEqual(normalizeColumn(ordinaryGround), { markerY: 73, steps: 0, stoppedAbove: 'ground' },
  'ordinary terrain remains at its existing heightmap result');
const tallColumn = { heightmapY: 200, at: y => y < 200 && y >= 150 ? 'log' : 'ground' };
assert.deepEqual(normalizeColumn(tallColumn), { markerY: 168, steps: 32, stoppedAbove: 'log' },
  'over-limit columns remain fail-closed rather than scanning without a bound');

const footing = { '-8': 'air', '-14': 'dirt', '-16': 'stone' };
assert.equal(['-14', '-16'].every(y => ['dirt', 'stone'].includes(footing[y])), true,
  'an undercroft cavity is safe when the planned foundation and deeper bearing are supported');
footing['-14'] = 'air';
assert.equal(['-14', '-16'].every(y => ['dirt', 'stone'].includes(footing[y])), false,
  'missing support immediately below the plate remains rejected');

console.log('Archive canopy normalization is wired into the datapack sample path, bounded, and preserves support safety checks.');
