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
const compactFallback = readOffsetList('siteOffsets').slice(177);
const openingOffsets = readOffsetList('offsets');
assert.equal(openingOffsets.length, 217, 'the global campaign translation retains its bounded 217-candidate budget');
assert.deepEqual(openingOffsets.slice(0, 177), compactOffsets,
  'the opening keeps the existing near-field candidate order');
assert.deepEqual(openingOffsets.slice(177), compactFallback,
  'the opening fallback uses the compact 192–224-block annulus');
assert.ok(openingOffsets.slice(177).every(({ x, z }) => {
  const radius = Math.hypot(x, z);
  return radius >= 192 && radius <= 224;
}), 'the global translation never adds an outer 288–320-block shift');
const stationOffsets = readOffsetList('stationOffsets');
assert.equal(stationOffsets.length, 217, 'North Cut Halt retains the bounded 217-candidate budget');
assert.equal(new Set(stationOffsets.map(({ x, z }) => `${x},${z}`)).size, 217,
  'station candidates are unique');
assert.deepEqual(stationOffsets.slice(0, 177), compactOffsets,
  'the compact initial search is unchanged');
const fallback = stationOffsets.slice(177);
assert.equal(fallback.length, 40);
assert.deepEqual(fallback, compactFallback,
  'station fallback samples the same bounded 192–224-block compact band as other sites');
assert.ok(fallback.every(({ x, z }) => {
  const radius = Math.hypot(x, z);
  return radius >= 192 && radius <= 224;
}), 'station fallback fills the 192–224-block gap without moving the site farther out');
const sectors = new Set(fallback.map(({ x, z }) => Math.floor(((Math.atan2(z, x) + Math.PI * 2) % (Math.PI * 2)) / (Math.PI / 4))));
assert.ok(sectors.size >= 7, 'station fallback covers at least seven compass octants');
assert.match(generator, /stationOffsets[\s\S]*version:37/,
  'the campaign layout signature includes the compact opening and station search revisions');
assert.match(offsetDispatch, /work\{stage:6\}[^\n]*stationOffsets/,
  'the actual datapack offset dispatcher selects this list only for stage 6');
assert.equal(layout.version, 8, 'the machine-readable layout schema is updated');

console.log('PASS: opening and station searches keep 217 unique attempts inside the compact directional fallback band.');
