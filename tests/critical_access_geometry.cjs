const assert = require('node:assert/strict');
const fs = require('node:fs');
const { model } = require('./geometry.cjs');
const functionRoot = 'data/quiet_trace/function/';
const readFunction = name => fs.readFileSync(functionRoot + name + '.mcfunction', 'utf8');

function checkQuarry(m) {
  for (let z = -33; z <= 6; z++) {
    const y = 39 - (z + 33);
    for (let x = -1; x <= 1; x++) {
      assert.match(m.get(x, y, z), /polished_deepslate_stairs\[facing=north\]/,
        `Morrow Cut stair tread missing at ${x},${y},${z}`);
      assert.notEqual(m.get(x, y - 1, z), '?',
        `Morrow Cut stair has no constructed support at ${x},${y},${z}`);
      assert.equal(m.get(x, y + 1, z), 'air',
        `Morrow Cut stair is blocked at player height at ${x},${y},${z}`);
      assert.equal(m.get(x, y + 2, z), 'air',
        `Morrow Cut stair lacks second-block clearance at ${x},${y},${z}`);
    }
  }

  for (let z = -39; z <= -34; z++) {
    for (let x = -1; x <= 1; x++) {
      const floor = z === -39 && x === 0 ? 'yellow_terracotta' : 'polished_deepslate';
      assert.equal(m.get(x, 39, z), floor,
        `Morrow Cut surface landing or route-port marker is missing at ${x},39,${z}`);
      for (const y of [40, 41]) assert.equal(m.get(x, y, z), 'air',
        `Morrow Cut surface landing is obstructed at ${x},${y},${z}`);
    }
  }

  for (let z = 7; z <= 9; z++) {
    assert.notEqual(m.get(0, 0, z), '?', `Morrow Cut lower landing is missing at 0,0,${z}`);
    for (const y of [1, 2]) assert.equal(m.get(0, y, z), 'air',
      `Morrow Cut lower landing is obstructed at 0,${y},${z}`);
  }
}

function checkQuarryInspection(m) {
  const slit = readFunction('sites/quarry/inspection_slit');
  assert.match(slit, /setblock ~-11 ~-2 ~0 minecraft:dark_oak_wall_sign\[facing=east\].*LINE ZERO.*LOOK THROUGH.*GLASS BELOW/s,
    'the overlook gives a clear, diegetic instruction toward the rail visible below');
  assert.equal(m.get(-12, -2, 0), 'tuff', 'the overlook sign is mounted to the existing retaining wall');
  assert.equal(m.get(-10, -3, 0), 'light_gray_stained_glass', 'the sightline remains walk-safe');
  for (let y = -11; y <= -4; y++) assert.equal(m.get(-10, y, 0), 'air',
    `the inspection shaft stays open to the rail at ${-10},${y},0`);
  assert.match(m.get(-10, -12, 0), /^(?:rail|powered_rail)\[/,
    'the glass sightline terminates on the actual Line Zero travel rail');
  const arrival = m.reachable([0, 40, -39]);
  assert(arrival.has('-10,-2,0'), 'the player can walk from the Quarry arrival to the inspection point');
  assert(readFunction('sites/quarry/build').trimEnd().endsWith('function quiet_trace:sites/quarry/inspection_slit'),
    'the inspection sign and lens are written in the canonical final pass');
}

function checkTerminus(m) {
  for (let x = -40; x <= -35; x++) {
    const y = x + 41;
    for (let z = -13; z <= -11; z++) {
      assert.match(m.get(x, y, z), /polished_tuff_stairs\[facing=east\]/,
        `Terminus gallery stair tread missing at ${x},${y},${z}`);
      assert.notEqual(m.get(x, y - 1, z), '?',
        `Terminus stair has no constructed support at ${x},${y},${z}`);
      assert.equal(m.get(x, y + 1, z), 'air',
        `Terminus stair is blocked at player height at ${x},${y},${z}`);
      assert.equal(m.get(x, y + 2, z), 'air',
        `Terminus stair lacks second-block clearance at ${x},${y},${z}`);
    }
  }
  for (const z of [-13, -12, -11]) {
    assert.equal(m.get(-34, 6, z), 'dark_oak_planks',
      `Terminus stair does not meet the gallery at -34,6,${z}`);
  }
  for (let y = 1; y <= 39; y++) {
    assert.match(m.get(11, y, -18), /ladder\[facing=south\]/,
      `Terminus surface ladder is discontinuous at 11,${y},-18`);
    assert.equal(m.get(11, y, -19), 'stone_bricks',
      `Terminus ladder has no backing at 11,${y},-19`);
  }
  assert.match(m.get(11, 40, -18), /iron_trapdoor/,
    'Terminus ladder reaches the surface hatch');

  // The full through-track must remain continuous from the west portal to
  // the buffer approach. Check the actual ordered build replay, including all
  // later detail writers, so a screen or fixture cannot silently replace it.
  for (let x = -48; x <= 46; x++) {
    assert.match(m.get(x, 1, 0), /(?:rail|powered_rail)\[shape=east_west/,
      `Terminus through-rail is obstructed at ${x},1,0`);
    for (let z = -1; z <= 1; z++) {
      if (z !== 0) assert.match(m.get(x, 1, z), /^(?:air|light\[)/,
        `Terminus rail side clearance is obstructed at ${x},1,${z}`);
      for (const y of [2, 3]) assert.match(m.get(x, y, z), /^(?:air|light\[)/,
        `Terminus rail clearance is obstructed at ${x},${y},${z}`);
    }
  }
  assert.equal(m.get(47, 1, 0), 'polished_blackstone_bricks',
    'Terminus track ends at its authored east buffer');
  for (const z of [-2, 2]) for (const y of [1, 2, 3]) assert.equal(m.get(18, y, z), 'iron_bars',
    `Terminus transfer screen remains supported beside the rail at 18,${y},${z}`);
  assert.equal(m.get(0, 3, 0), 'air',
    'Terminus central rail headroom stays open');
  assert.equal(m.get(0, 3, -2), 'oxidized_copper_bulb[lit=false,powered=false]',
    'Terminus indicator remains visible outside the rail envelope');
}

const quarry = model('quarry');
checkQuarry(quarry);
checkQuarryInspection(quarry);
const blockedQuarryHeadroom = model('quarry');
blockedQuarryHeadroom.cells.set('0,40,-33', 'stone');
assert.throws(() => checkQuarry(blockedQuarryHeadroom), /surface landing|stair is blocked/,
  'a later stone fill in the Quarry stair throat is detected');
const blockedQuarryLanding = model('quarry');
blockedQuarryLanding.cells.set('0,1,7', 'stone');
assert.throws(() => checkQuarry(blockedQuarryLanding), /lower landing is obstructed/,
  'a stone-filled Quarry landing is detected');

const terminus = model('last_underground_terminus');
checkTerminus(terminus);
const blockedTerminusLanding = model('last_underground_terminus');
blockedTerminusLanding.cells.set('-34,6,-12', 'stone');
assert.throws(() => checkTerminus(blockedTerminusLanding), /does not meet the gallery/,
  'a later stone fill at the Terminus stair landing is detected');
const blockedTerminusHeadroom = model('last_underground_terminus');
blockedTerminusHeadroom.cells.set('-38,4,-12', 'stone');
assert.throws(() => checkTerminus(blockedTerminusHeadroom), /stair is blocked/,
  'a stone fill in the Terminus stair headroom is detected');
const blockedTerminusRail = model('last_underground_terminus');
blockedTerminusRail.cells.set('18,1,0', 'iron_bars');
assert.throws(() => checkTerminus(blockedTerminusRail), /through-rail is obstructed/,
  'a screen placed across the Terminus rail is detected');
const blockedTerminusRailClearance = model('last_underground_terminus');
blockedTerminusRailClearance.cells.set('18,2,0', 'iron_bars');
assert.throws(() => checkTerminus(blockedTerminusRailClearance), /rail clearance is obstructed/,
  'an iron bar in the Terminus cart clearance is detected');

const terminusBuild = readFunction('sites/last_underground_terminus/build').split(/\r?\n/);
const expectedTerminusBatches = [
  ...[0,1,2,3].map(i => `function quiet_trace:sites/last_underground_terminus/foundation_${i}`),
  ...[0,1,2,3].map(i => `function quiet_trace:sites/last_underground_terminus/shell_lower_${i}`),
  ...[0,1,2,3].map(i => `function quiet_trace:sites/last_underground_terminus/shell_middle_${i}`),
  ...[0,1].map(i => `function quiet_trace:sites/last_underground_terminus/shell_upper_${i}`),
  'function quiet_trace:sites/last_underground_terminus/shell_seams'
];
const terminusBatchCalls = terminusBuild.filter(line =>
  /^function quiet_trace:sites\/last_underground_terminus\/(?:foundation_[0-3]|shell_lower_[0-3]|shell_middle_[0-3]|shell_upper_[01]|shell_seams)$/.test(line));
assert.deepEqual(terminusBatchCalls, expectedTerminusBatches,
  'foundation and all three vault tiers are explicitly scheduled before detail placement');
const foundationEnd = terminusBuild.indexOf('fill ~-48 ~ ~-22 ~48 ~ ~22 minecraft:polished_andesite');
assert(expectedTerminusBatches.slice(0,4).every(line => terminusBuild.indexOf(line) < foundationEnd),
  'all foundation lifts precede the floor');
const shellStart = terminusBuild.indexOf(expectedTerminusBatches[4]);
const firstInteriorCut = terminusBuild.indexOf('fill ~-47 ~1 ~-21 ~47 ~1 ~21 minecraft:air');
assert(terminusBuild.indexOf('fill ~-48 ~ ~-22 ~48 ~ ~22 minecraft:polished_andesite') < shellStart &&
  terminusBatchCalls.slice(4).every(line => terminusBuild.indexOf(line) < firstInteriorCut),
  'the original floor remains under the shell and all shell joins clear before interior cuts');
const batchFillSizes = [];
for (const call of expectedTerminusBatches) {
  const name = call.split(':')[1];
  for (const line of readFunction(name).split(/\r?\n/)) {
    if (!line.startsWith('fill ')) continue;
    const words = line.split(' ');
    const values = words.slice(1,7).map(token => Number(token.slice(1)) || 0);
    const size = (Math.abs(values[0]-values[3])+1) * (Math.abs(values[1]-values[4])+1) * (Math.abs(values[2]-values[5])+1);
    batchFillSizes.push(size);
  }
}
assert(batchFillSizes.length >= 18, 'all shell and seam cells are represented by bounded fills');
assert(Math.max(...batchFillSizes) <= 8192, `oversized Terminus construction fill: ${Math.max(...batchFillSizes)}`);
const seamCuts = [
  'fill ~-47 ~1 ~-21 ~47 ~1 ~21 minecraft:air',
  'fill ~-47 ~6 ~-17 ~47 ~6 ~17 minecraft:air',
  'fill ~-47 ~12 ~-12 ~47 ~12 ~12 minecraft:air'
];
assert(seamCuts.every(line => terminusBuild.includes(line)), 'original platform/vault seam cuts remain after the bounded shell');
function replayFillLines(lines) {
  const cells = new Map();
  for (const line of lines) {
    const words = line.split(' ');
    if (words[0] !== 'fill') continue;
    const values = words.slice(1,7).map(token => Number(token.slice(1)) || 0);
    const [x0,y0,z0,x1,y1,z1] = values;
    const [xmin,xmax] = [Math.min(x0,x1),Math.max(x0,x1)];
    const [ymin,ymax] = [Math.min(y0,y1),Math.max(y0,y1)];
    const [zmin,zmax] = [Math.min(z0,z1),Math.max(z0,z1)];
    const blockId = words[7].replace('minecraft:','');
    const hollow = words.at(-1) === 'hollow';
    for(let x=xmin;x<=xmax;x++)for(let y=ymin;y<=ymax;y++)for(let z=zmin;z<=zmax;z++) {
      const boundary = x===xmin||x===xmax||y===ymin||y===ymax||z===zmin||z===zmax;
      cells.set(`${x},${y},${z}`,hollow&&!boundary?'air':blockId);
    }
  }
  return cells;
}
const actualShellLines = expectedTerminusBatches.slice(4)
  .flatMap(call => readFunction(call.split(':')[1]).split(/\r?\n/)).concat(seamCuts);
const originalShellLines = [
  'fill ~-48 ~1 ~-22 ~48 ~6 ~22 minecraft:tuff_bricks hollow',
  'fill ~-48 ~6 ~-18 ~48 ~12 ~18 minecraft:stone_bricks hollow',
  'fill ~-48 ~12 ~-13 ~48 ~16 ~13 minecraft:deepslate_tiles hollow',
  ...seamCuts
];
const actualShell = replayFillLines(actualShellLines);
const originalShell = replayFillLines(originalShellLines);
for(let x=-48;x<=48;x++)for(let y=1;y<=16;y++)for(let z=-22;z<=22;z++)
  assert.equal(actualShell.get(`${x},${y},${z}`),originalShell.get(`${x},${y},${z}`),
    `bounded Terminus shell preserves the original block at ${x},${y},${z}`);
const generatedPartsDir = 'geography/campaign/generated/construct_part';
const generatedTerminusParts = fs.readdirSync(functionRoot + generatedPartsDir)
  .filter(file => file.endsWith('.mcfunction'))
  .map(file => [file, fs.readFileSync(functionRoot + generatedPartsDir + '/' + file, 'utf8').split(/\r?\n/)])
  .filter(([,lines]) => lines.some(line => expectedTerminusBatches.includes(line)))
  .sort((a,b) => Number(a[0].match(/_(\d+)\.mcfunction$/)?.[1]||0)-Number(b[0].match(/_(\d+)\.mcfunction$/)?.[1]||0));
assert.deepEqual(generatedTerminusParts.map(([,lines]) => lines.find(line => expectedTerminusBatches.includes(line))),
  expectedTerminusBatches, 'every Terminus shell batch has its own ordered generated campaign construction part');
assert.equal(new Set(generatedTerminusParts.map(([file]) => file)).size, expectedTerminusBatches.length,
  'Terminus foundation and vault batches advance in distinct campaign parts');

console.log('Quarry descent, surface and lower landings, and Terminus stair/ladder geometry passed literal builder replay; blocked fixtures were rejected.');
