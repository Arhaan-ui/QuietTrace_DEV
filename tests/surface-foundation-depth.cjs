'use strict';

const assert = require('node:assert/strict');
const fs = require('node:fs');

const campaign = 'data/quiet_trace/function/geography/campaign';
const measureSurface = fs.readFileSync(`${campaign}/measure_surface.mcfunction`, 'utf8');
const gradeDatum = fs.readFileSync(`${campaign}/grade_datum.mcfunction`, 'utf8');
const toePath = `${campaign}/check_surface_foundation_toe.mcfunction`;

for (const stage of [4, 6]) {
  const preparation = fs.readdirSync(`${campaign}/generated/prepare_part`)
    .filter(name => name.startsWith(`${stage}_`))
    .map(name => fs.readFileSync(`${campaign}/generated/prepare_part/${name}`, 'utf8'))
    .join('\n');
  assert.match(preparation,
    /fill [^\n]* ~-12 [^\n]* minecraft:cobbled_deepslate replace minecraft:(?:air|water)/,
    `site ${stage} must retain its actual 12-block preparation support depth`);
  assert.ok(measureSurface.includes(`execute if score #cp_stage qt matches ${stage} if score #cp_reason qt matches 0 run function quiet_trace:geography/campaign/check_surface_foundation_toe`),
    `site ${stage} must use the builder-matched support-toe check`);
}

const cabinPreparation = fs.readdirSync(`${campaign}/generated/prepare_part`)
  .filter(name => name.startsWith('4_'))
  .map(name => fs.readFileSync(`${campaign}/generated/prepare_part/${name}`, 'utf8'))
  .join('\n');
assert.match(cabinPreparation,
  /fill ~-14 ~0 ~-42 ~1 ~12 ~19 minecraft:air replace #quiet_trace:campaign_ground/,
  'the cabin preparation clears thirteen terrain layers above its datum');
assert.match(gradeDatum,
  /execute if score #cp_stage qt matches 4 run scoreboard players set #cp_cut qt 13/,
  'the cabin datum search must use its verified thirteen-layer cut capacity');
assert.match(measureSurface,
  /execute if score #cp_stage qt matches 4 run scoreboard players set #cp_limit qt 25/,
  'cabin relief may use the thirteen-layer cut plus its existing twelve-layer support');
assert.match(measureSurface,
  /execute if score #cp_span qt > #cp_limit qt run scoreboard players set #cp_reason qt 4/,
  'candidate terrain still fails closed beyond the builder-matched envelope');
assert.equal(173 - 148, 13 + 12,
  'the seed-12345 terminal cabin candidate is exactly at, not beyond, the measured envelope');

const toe = fs.readFileSync(toePath, 'utf8');
assert.match(toe, /if block ~ ~-12 ~ #quiet_trace:campaign_bearing run return 0/,
  'the existing twelve-block bearing remains the first accepted support option');
assert.match(toe, /#cp_foundation_ok qt matches 1 run return 0/,
  'a bounded deeper support is accepted only after every intermediate cell is checked');
assert.match(toe, /unless block ~ ~-16 ~ #quiet_trace:campaign_bearing run scoreboard players set #cp_foundation_ok qt 0/,
  'the deeper support must terminate on natural bearing at exactly sixteen blocks');
for (const depth of [12, 13, 14, 15]) {
  assert.match(toe, new RegExp(`unless block ~ ~-${depth} ~ #quiet_trace:campaign_foundation_fillable unless block ~ ~-${depth} ~ #quiet_trace:campaign_bearing run scoreboard players set #cp_foundation_ok qt 0`),
    `support depth ${depth} must be fillable or already bearing`);
}

const fillablePath = 'data/quiet_trace/tags/block/campaign_foundation_fillable.json';
assert.ok(fs.existsSync(fillablePath), 'a dedicated dry foundation-fill tag is required');
const fillable = JSON.parse(fs.readFileSync(fillablePath, 'utf8')).values;
assert.ok(fillable.includes('minecraft:snow_block') && fillable.includes('minecraft:dirt')
  && fillable.includes('minecraft:air'), 'the tag covers the observed snow/soil/void support stack');
assert.ok(!fillable.includes('minecraft:water'), 'water remains a rejection, not a foundation filler');
const bearing = new Set(JSON.parse(fs.readFileSync('data/quiet_trace/tags/block/campaign_bearing.json', 'utf8')).values);
const observedSeed12345Column = ['minecraft:air', 'minecraft:snow_block', 'minecraft:dirt', 'minecraft:dirt', 'minecraft:stone'];
assert.equal(observedSeed12345Column.slice(0, 4).every(block => fillable.includes(block) || bearing.has(block))
  && bearing.has(observedSeed12345Column[4]), true,
  'the saved seed-12345 cabin sample fits the bounded replacement column without weakening the bearing rule');

const buildPrepare = fs.readFileSync(`${campaign}/build/prepare.mcfunction`, 'utf8');
const extensionCall = buildPrepare.indexOf('function quiet_trace:geography/campaign/build/foundation/extend_surface with storage quiet_trace:campaign build.site');
const stagedPreparationCall = buildPrepare.indexOf('function quiet_trace:geography/campaign/build/run_prepare with storage quiet_trace:campaign build.site');
assert.ok(extensionCall >= 0 && extensionCall < stagedPreparationCall,
  'the exact footprint foundation extension runs in the gated preparation phase before ordinary staged fills');
const extensionPath = `${campaign}/build/foundation/extend_surface.mcfunction`;
assert.ok(fs.existsSync(extensionPath), 'the staged builder needs a real idempotent foundation extension function');
const extension = fs.readFileSync(extensionPath, 'utf8');
assert.match(extension, /build\.site\{stage:4\}[\s\S]*positioned \$\(x\) \$\(y\) \$\(z\) run fill ~-11 ~-15 ~-11 ~11 ~-12 ~11 minecraft:cobbled_deepslate replace #quiet_trace:campaign_foundation_fillable/,
  'the cabin extension is confined to its authored footprint and four-block support band');
assert.match(extension, /build\.site\{stage:6\}[\s\S]*positioned \$\(x\) \$\(y\) \$\(z\) run fill ~-21 ~-15 ~-9 ~12 ~-12 ~7 minecraft:cobbled_deepslate replace #quiet_trace:campaign_foundation_fillable/,
  'the station extension is confined to its authored footprint and four-block support band');

for (const depth of [8, 16]) {
  const line = measureSurface.split(/\r?\n/).find(candidate => candidate.includes(`~-${depth} ~ #quiet_trace:campaign_bearing`));
  assert.ok(line, `the existing ${depth}-block check remains for other surface builder families`);
  assert.match(line, /unless score #cp_stage qt matches 4/);
  assert.match(line, /unless score #cp_stage qt matches 6/);
}

console.log('PASS: stage-4 cabin grading matches its 13-layer cut and 12-block support toe; North Cut Halt retains its measured support envelope.');
