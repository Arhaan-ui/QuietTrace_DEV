const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const root = path.join(__dirname, '..');
const fn = path.join(root, 'data', 'quiet_trace', 'function');
const read = p => fs.readFileSync(path.join(fn, p + '.mcfunction'), 'utf8');
const measure = read('geography/campaign/measure_surface');
const datum = read('geography/campaign/grade_datum');
const accept = read('geography/campaign/accept');

assert.match(measure, /matches 12 run function quiet_trace:geography\/campaign\/check_archive_shore/,
  'Archive terrain probes use their dedicated bounded foundation check');
assert.match(measure, /scoreboard players set #cp_limit qt 21/,
  'ordinary graded sites use their authored 9-block cut plus 12-block fill envelope');
assert.match(measure, /if score #cp_stage qt matches 12 run scoreboard players set #cp_limit qt 23/,
  'Archive relief limit matches its 9-block cut and 14-block foundation');
assert.match(measure, /if score #cp_stage qt matches 28\.\.31 run scoreboard players set #cp_limit qt 29/,
  'monumental terrace relief limit matches its 11-block cut and 18-block foundation');
assert.doesNotMatch(measure, /matches 21\.\. run scoreboard players set #cp_reason qt 4/,
  'the former global 20-block cap is removed');

assert.match(datum, /scoreboard players set #cp_cut qt 9[\s\S]*scoreboard players set #cp_fill qt 12/);
assert.match(datum, /if score #cp_stage qt matches 12 run scoreboard players set #cp_fill qt 14/);
assert.match(datum, /if score #cp_stage qt matches 28\.\.31 run scoreboard players set #cp_cut qt 11[\s\S]*if score #cp_stage qt matches 28\.\.31 run scoreboard players set #cp_fill qt 18/);
assert.match(datum, /#cp_low qt = #cp_max_h qt[\s\S]*#cp_low qt -= #cp_cut qt/);
assert.match(datum, /#cp_high qt = #cp_min_h qt[\s\S]*#cp_high qt \+= #cp_fill qt/);
assert.match(datum, /#cp_delta qt = #cp_high qt[\s\S]*#cp_delta qt -= #cp_low qt[\s\S]*matches \.\.-1 run scoreboard players set #cp_reason qt 4/);
assert.match(datum, /#cp_y qt > #cp_low qt[\s\S]*#cp_y qt < #cp_high qt/,
  'the selected datum is clamped inside the feasible cut/fill interval');
assert.ok(accept.indexOf('function quiet_trace:geography/campaign/grade_datum') <
  accept.indexOf('if score #cp_reason qt matches 4 run return run function quiet_trace:geography/campaign/reject'),
  'an infeasible terrain envelope rejects the candidate before it is appended to the plan');
assert.ok(accept.indexOf('if score #cp_reason qt matches 4 run return run function quiet_trace:geography/campaign/reject') <
  accept.indexOf('data modify storage quiet_trace:campaign plan.sites append from storage quiet_trace:campaign work.result'),
  'a rejected datum cannot be saved as a planned site');
assert.match(read('geography/campaign/select'), /scoreboard players set #cp_limit qt 217/,
  'terrain adaptation preserves the established finite search bound');

const archiveShore = read('geography/campaign/check_archive_shore');
assert.match(archiveShore, /block ~ ~-1 ~ minecraft:water/);
assert.match(archiveShore, /#cp_water_y qt/);
assert.match(archiveShore, /block ~ ~-13 ~ #quiet_trace:campaign_bearing/,
  'Archive water is accepted only when bearing directly supports its existing 12-block mat');
assert.match(datum, /if score #cp_stage qt matches 12 if score #cp_wet qt matches 1[\s\S]*#cp_y qt = #cp_water_y qt/,
  'a wet Archive datum stays on the surveyed water plane instead of floating above or below it');

const archivePlacement = fs.readFileSync(path.join(fn, 'install', 'place', '12.mcfunction'), 'utf8');
assert.match(archivePlacement, /fill ~-12 ~-14 ~-18 ~30 ~-1 ~12 minecraft:cobbled_deepslate replace minecraft:water/);
const archivePrep = fs.readdirSync(path.join(fn, 'geography/campaign/generated/prepare_part'))
  .filter(name => name.startsWith('12_'))
  .map(name => fs.readFileSync(path.join(fn, 'geography/campaign/generated/prepare_part', name), 'utf8'))
  .join('\n');
assert.match(archivePrep, /minecraft:cobbled_deepslate replace minecraft:water/,
  'the generated survey preparation includes the bounded Archive foundation under water');

function fittedDatum(stage, min, max, preferred) {
  const cut = stage >= 28 ? 11 : 9;
  const fill = stage >= 28 ? 18 : stage === 12 ? 14 : 12;
  const low = max - cut;
  const high = min + fill;
  if (low > high) return null;
  return Math.min(high, Math.max(low, preferred));
}
assert.equal(fittedDatum(12, 100, 123, 100), 114,
  'a stage-12 23-block relief is placed at the only safe datum');
assert.equal(fittedDatum(12, 100, 124, 100), null,
  'stage-12 relief beyond its real construction envelope remains rejected');
assert.equal(fittedDatum(29, 100, 129, 100), 118,
  'a stage-29 29-block relief is placed at the only safe datum');
assert.equal(fittedDatum(29, 100, 130, 100), null,
  'stage-29 relief beyond its real construction envelope remains rejected');
assert.equal(fittedDatum(6, 100, 121, 100), 112,
  'ordinary site datum honors the builder’s asymmetric cut/fill limits');
assert.equal(fittedDatum(6, 100, 122, 100), null);

console.log('Terrain-envelope survey and Archive shore checks passed.');
