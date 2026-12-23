'use strict';

const assert = require('node:assert/strict');
const fs = require('node:fs');

const generator = fs.readFileSync('tools/generate-live-geography.cjs', 'utf8');
const initialize = fs.readFileSync('data/quiet_trace/function/geography/campaign/generated/initialize.mcfunction', 'utf8');
const offsetDispatch = fs.readFileSync('data/quiet_trace/function/geography/campaign/generated/offset.mcfunction', 'utf8');

function readOffsetList(name) {
  const prefix = `data modify storage quiet_trace:campaign ${name} set value `;
  const line = initialize.split(/\r?\n/).find(candidate => candidate.startsWith(prefix));
  assert.ok(line, `generated initializer must persist ${name}`);
  return [...line.matchAll(/\{x:(-?\d+),z:(-?\d+)\}/g)]
    .map(([, x, z]) => ({ x: Number(x), z: Number(z) }));
}

const archiveOffsets = readOffsetList('archiveOffsets');
assert.equal(archiveOffsets.length, 217, 'Archive retains the bounded 217-candidate budget');
assert.equal(new Set(archiveOffsets.map(({ x, z }) => `${x},${z}`)).size, 217, 'Archive offsets are unique');
assert.ok(archiveOffsets.every(({ x, z }) => Math.hypot(x, z) <= 320), 'Archive search remains within the declared 320-block radius');

const compact = archiveOffsets.slice(0, 177);
const outer = archiveOffsets.slice(177);
assert.equal(compact.length, 177, 'The existing compact candidate set is preserved');
assert.equal(outer.length, 40, 'Only the bounded outer sector receives additional probes');
assert.ok(compact.every(({ x, z }) => Math.hypot(x, z) <= 224), 'Compact probes stay within the existing site search');
assert.ok(outer.every(({ x, z }) => Math.hypot(x, z) >= 240 && Math.hypot(x, z) <= 320), 'Fallback probes remain inside the bounded 240–320 block band');
assert.ok(outer.some(({ x, z }) => Math.hypot(x, z) < 288), 'Fallback probes cover the previously unsampled 240–288 block gap');
const sectors = new Set(outer.map(({ x, z }) => Math.floor(((Math.atan2(z, x) + Math.PI * 2) % (Math.PI * 2)) / (Math.PI / 4))));
assert.equal(sectors.size, 8, 'The fallback sweep samples every compass octant');

assert.match(generator, /archiveOffsets[^\n]*217|217[^\n]*archiveOffsets/);
assert.match(generator, /archiveOffsets,crossroadsOffsets,stationOffsets,routeEdges/);
assert.match(generator, /archiveOffsets[\s\S]*version:37/);
assert.match(offsetDispatch, /work\{stage:12\}.*archiveOffsets/);
assert.match(offsetDispatch, /siteOffsets/);

console.log('PASS: Archive search uses 177 compact and 40 compass-sweep fallback probes (217 unique candidates total).');
