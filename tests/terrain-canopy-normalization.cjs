'use strict';

const assert = require('node:assert/strict');
const fs = require('node:fs');

const read = (name) => fs.readFileSync(`data/quiet_trace/function/geography/campaign/${name}.mcfunction`, 'utf8');
const measure = read('measure');
const normalize = read('measure_archive_ground');
const step = read('measure_archive_ground_step');

const generalNormalization = 'function quiet_trace:geography/campaign/measure_archive_ground';
const measureLines = measure.split(/\r?\n/);
const normalizeAt = measureLines.indexOf(generalNormalization);
const heightAt = measureLines.findIndex(line => line.includes('data get entity @s Pos[1]'));
const routeSampleAt = measureLines.findIndex(line => line.includes('work.samples[0].route'));
assert.ok(normalizeAt >= 0, 'surface candidate probes must enter the bounded natural-log normalization path, not only one named site');
assert.ok(normalizeAt < heightAt && normalizeAt < routeSampleAt,
  'tree normalization must happen before surface height, approach grade, and route-cell checks');
assert.match(normalize, /function quiet_trace:geography\/campaign\/measure_archive_ground_step/,
  'normalization must use the existing bounded scan');
assert.match(step, /matches 32\.\. run return 0/,
  'the natural-log descent stays bounded at 32 cells');
assert.match(step, /unless block ~ ~-1 ~ #minecraft:logs run return 0/,
  'only a contiguous natural-log column may be normalized');
assert.doesNotMatch(step, /\b(setblock|fill|place)\b/,
  'survey normalization must not alter terrain');

console.log('PASS: campaign terrain probes normalize natural log trunks before all footprint and route measurements.');
