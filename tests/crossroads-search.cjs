'use strict';

const assert = require('node:assert/strict');
const fs = require('node:fs');

const generator = fs.readFileSync('tools/generate-live-geography.cjs', 'utf8');
const initialize = fs.readFileSync('data/quiet_trace/function/geography/campaign/generated/initialize.mcfunction', 'utf8');
const offsetDispatch = fs.readFileSync('data/quiet_trace/function/geography/campaign/generated/offset.mcfunction', 'utf8');
const layout = JSON.parse(fs.readFileSync('tools/campaign-layout.json', 'utf8'));

function readOffsetList(name) {
  const prefix = `data modify storage quiet_trace:campaign ${name} set value `;
  const line = initialize.split(/\r?\n/).find(candidate => candidate.startsWith(prefix));
  assert.ok(line, `generated initializer must persist ${name}`);
  return [...line.matchAll(/\{x:(-?\d+),z:(-?\d+)\}/g)]
    .map(([, x, z]) => ({ x: Number(x), z: Number(z) }));
}

const compactOffsets = readOffsetList('siteOffsets').slice(0, 177);
const crossroadsOffsets = readOffsetList('crossroadsOffsets');
assert.equal(crossroadsOffsets.length, 217, 'Crossroads keeps the existing bounded 217-candidate budget');
assert.equal(new Set(crossroadsOffsets.map(({ x, z }) => `${x},${z}`)).size, 217,
  'Crossroads candidates do not repeat');
assert.deepEqual(crossroadsOffsets.slice(0, 177), compactOffsets,
  'the original compact first-pass candidates remain unchanged');
const extended = crossroadsOffsets.slice(177);
assert.equal(extended.length, 40, 'only forty deterministic fallback candidates are added');
const fallbackBands = [
  extended.filter(({ x, z }) => Math.hypot(x, z) >= 224 && Math.hypot(x, z) < 240).length,
  extended.filter(({ x, z }) => Math.hypot(x, z) >= 240 && Math.hypot(x, z) < 256).length,
  extended.filter(({ x, z }) => Math.hypot(x, z) >= 256 && Math.hypot(x, z) <= 272).length
];
assert.deepEqual(fallbackBands, [14, 13, 13],
  'fallback probes distribute the fixed 40-candidate budget across three adjacent distance bands');
for (const band of [224, 240, 256]) {
  const points = extended.filter(({ x, z }) => {
    const radius = Math.hypot(x, z);
    return radius >= band && radius < band + 16;
  });
  const sectors = new Set(points.map(({ x, z }) => Math.floor(((Math.atan2(z, x) + Math.PI * 2) % (Math.PI * 2)) / (Math.PI / 4))));
  assert.ok(sectors.size >= 6, `the ${band}–${band + 16} fallback band covers at least six compass octants`);
}
assert.match(generator, /crossroadsOffsets[\s\S]*version:37/,
  'the deterministic layout signature includes the Crossroads search revision');
assert.match(offsetDispatch, /work\{stage:14\}[^\n]*crossroadsOffsets/,
  'the real datapack offset dispatcher selects the special list only for Crossroads');
assert.equal(layout.version, 8, 'the machine-readable layout version is bumped');

console.log('PASS: Crossroads search remains bounded at 217 candidates with a deterministic multi-radius compass fallback.');
