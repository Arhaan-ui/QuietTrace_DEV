'use strict';

const assert = require('node:assert/strict');
const fs = require('node:fs');

const pier = fs.readFileSync('data/quiet_trace/function/geography/campaign/check_pier.mcfunction', 'utf8');
const generator = fs.readFileSync('tools/generate-live-geography.cjs', 'utf8');

function checksAllNineCellsAt(depth) {
  const cells = [];
  for (let dx = -1; dx <= 1; dx++) {
    for (let dz = -1; dz <= 1; dz++) {
      const line = `execute unless block ~${dx} ~${depth} ~${dz} #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1`;
      cells.push(line);
    }
  }
  let cursor = -1;
  for (const line of cells) {
    const next = pier.indexOf(line, cursor + 1);
    if (next < 0) return false;
    cursor = next;
  }
  return true;
}

assert.ok(checksAllNineCellsAt(-4), 'shallow footing still requires bearing across all nine cells');
assert.ok(checksAllNineCellsAt(-16), 'the existing intermediate footing tier remains checked');
assert.ok(checksAllNineCellsAt(-20), 'the first deep tier must require a complete nine-cell bearing plane');
assert.ok(checksAllNineCellsAt(-27), 'the extended deep tier must require a complete nine-cell bearing plane');

const deepAccepts = pier.match(/execute if score #cp_pier_bad qt matches 0 run return run scoreboard players set #cp_deep qt 1/g) || [];
assert.equal(deepAccepts.length, 3,
  'any complete -16, -20, or -27 bearing plane may accept a supported deep footing');
assert.match(pier, /execute if score #cp_pier_bad qt matches 1 run return run scoreboard players set #cp_reason qt 3/,
  'a footing with no complete safe bearing plane still fails closed');
assert.match(generator,
  /fill ~\$\{x-1\} ~-86 ~\$\{z-1\} ~\$\{x\+1\} ~-64 ~\$\{z\+1\} minecraft:cobbled_deepslate replace/,
  'the deep builder must reach from floor-26 through floor-4 so it can rest on bearing at floor-27');

function supportedDepth(levels) {
  if (levels[-4]?.every(block => block === 'bearing')) return 'shallow';
  if (levels[-16]?.every(block => block === 'bearing')) return 'deep-16';
  if (levels[-20]?.every(block => block === 'bearing')) return 'deep-20';
  if (levels[-27]?.every(block => block === 'bearing')) return 'deep-27';
  return null;
}

const waterBasin = {
  [-4]: Array(9).fill('air'),
  [-16]: ['water', 'water', 'stone', 'water', 'water', 'stone', 'water', 'stone', 'stone'],
  [-20]: ['water', 'water', 'stone', 'water', 'water', 'stone', 'water', 'stone', 'stone'],
  [-27]: Array(9).fill('bearing')
};
assert.equal(supportedDepth(waterBasin), 'deep-27',
  'a continuous safe shelf at the builder-supported depth is accepted despite shallower water');
waterBasin[-27][4] = 'air';
assert.equal(supportedDepth(waterBasin), null,
  'one unsupported cell still prevents deep footing acceptance');

console.log('Crossroads deep footing checks match the generated support fill and remain fail-closed.');
