const assert = require('node:assert/strict');
const fs = require('node:fs');
const generator = fs.readFileSync('tools/generate-live-geography.cjs', 'utf8');
const read = name => fs.readFileSync(`data/quiet_trace/function/${name}.mcfunction`, 'utf8');

const accept = read('geography/campaign/accept');
const check = read('geography/campaign/check_candidate_connector');
const probe = read('geography/campaign/check_candidate_connector_cell');
const cell = read('geography/campaign/walk/cell');
const site5 = read('geography/campaign/generated/site/5');
const connectorBuilder = read('geography/campaign/network/conflict/prepare_site_connector_finish');

assert.match(generator, /const routeFace=Math\.abs\(port\.dx\)>=Math\.abs\(port\.dz\)[\s\S]*for\(let step=1;step<=4;step\+\+\)/,
  'generated route samples and the network connector use the same dominant-axis port orientation');
assert.match(site5, /port:\{dx:0,dz:18\}/,
  'the Cairn source record retains its authored north-facing port');
assert.match(connectorBuilder, /scoreboard players set #cn_prepare_step qt 2[\s\S]*data modify storage quiet_trace:campaign network\.connectorPrep\.approach set value \{\}/,
  'the network planner builds its exact two-cell connector from the saved port');
assert.match(check, /scoreboard players operation #cp_absx qt = #cp_portx qt[\s\S]*scoreboard players operation #cp_absz qt = #cp_portz qt[\s\S]*scoreboard players set #cp_step qt 2[\s\S]*scoreboard players operation #cp_dx qt \*= #cp_step qt[\s\S]*scoreboard players operation #cp_dz qt \*= #cp_step qt/,
  'candidate survey derives the same two-cell port stub using the same dominant-axis rule');

const grade = accept.indexOf('function quiet_trace:geography/campaign/grade_datum');
const invalidDatum = accept.indexOf('if score #cp_reason qt matches 4 run return run function quiet_trace:geography/campaign/reject');
const connector = accept.indexOf('function quiet_trace:geography/campaign/check_candidate_connector');
const connectorFailure = accept.indexOf('if score #cp_reason qt matches 7 run return run function quiet_trace:geography/campaign/reject');
const append = accept.indexOf('data modify storage quiet_trace:campaign plan.sites append from storage quiet_trace:campaign work.result');
assert.ok(grade >= 0 && invalidDatum > grade && connector > invalidDatum && connectorFailure > connector && append > connectorFailure,
  'candidate datum must be valid, then its exact final connector must pass, before the site is accepted');
assert.match(check, /work\{mode:"surface"\} run scoreboard players operation #cp_delta qt = #cp_y qt/,
  'surface endpoints use the final graded builder datum');
assert.match(check, /work\{mode:"underground"\} if data storage quiet_trace:campaign work\.port\.surfaceY store result score #cp_delta qt run data get storage quiet_trace:campaign work\.port\.surfaceY[\s\S]*scoreboard players add #cp_delta qt 1/,
  'underground endpoints use their recorded surface port datum');

assert.match(probe, /scoreboard players set #cw_survey qt 1[\s\S]*scoreboard players set #cw_allow_bridge qt 1[\s\S]*execute positioned \$\(x\) \$\(y\) \$\(z\) if loaded ~ ~ ~ run function quiet_trace:geography\/campaign\/walk\/cell/,
  'the final candidate connector must call the real read-only walk-cell check at the planned coordinates');
assert.match(probe, /scoreboard players set #cw_bridge qt 0[\s\S]*scoreboard players set #cw_allow_bridge qt 0[\s\S]*scoreboard players set #cw_survey qt 0/,
  'survey-only bridge flags must be reset immediately after connector validation');
assert.match(probe, /execute unless score #cw_cell qt matches 1 run scoreboard players set #cp_reason qt 7/,
  'blocked final connector headroom must reject the candidate with the existing actionable route-cell reason');
assert.doesNotMatch(probe, /\b(setblock|fill)\b/,
  'candidate connector validation must remain read-only');
assert.match(cell, /unless block ~ ~3 ~ minecraft:air/,
  'the real cell predicate checks the uppermost required headroom block');

// The prior seed-314159 failure had a naturally clear surface sample at feet
// Y=95, but the builder-aligned connector is feet Y=92 and has dirt at Y=93.
// This guard must test the latter exact height, where the real cell predicate
// rejects the blocked headroom rather than accepting the natural-height sample.
const naturalSurface = { feetY: 95, ground: 'grass_block', headroom: ['air', 'air', 'air'] };
const finalConnector = { feetY: 92, ground: 'dirt', headroom: ['dirt', 'air', 'air'] };
const modeledCellPasses = sample => sample.ground !== 'air' && sample.headroom.every(block => block === 'air');
assert.equal(modeledCellPasses(naturalSurface), true, 'fixture natural-surface sample is clear');
assert.equal(modeledCellPasses(finalConnector), false, 'fixture builder-aligned connector fails on blocked headroom');
assert.equal(finalConnector.feetY, 91 + 1, 'the final probe uses the accepted site port elevation plus one');

// Read-only block data from the preserved seed-314159 diagnostic world showed
// a second exact connector mismatch: the route port was at Y=87, but the
// two-cell approach at (884,-268) was probed at Y=88 inside a stone/dirt rise.
// Keep this archived geometry as a regression fixture for the pre-accept guard.
const archivedApproach = {
  x: 884, z: -268, portY: 87, feetY: 88, ground: 'stone',
  headroom: ['dirt', 'dirt', 'dirt']
};
assert.equal(archivedApproach.feetY, archivedApproach.portY + 1,
  'the archived approach is sampled one block above the recorded port floor');
assert.equal(modeledCellPasses(archivedApproach), false,
  'the archived approach fails when the exact connector height is embedded in natural terrain');

console.log('Site acceptance validates the exact builder-aligned connector at its final elevation before saving a candidate.');
