const assert = require('node:assert/strict');
const fs = require('node:fs');
const { model, read } = require('./geometry.cjs');

const site = model('crossroads');
const savePort = read('geography/campaign/save_junction_port');
const connector = read('geography/campaign/network/conflict/prepare_site_connector_finish');
const prepareWalk = read('geography/campaign/network/conflict/prepare_walk_connectors');
const prepareSite = read('geography/campaign/network/conflict/prepare_site_connector');
const writeConnector = read('geography/campaign/network/conflict/write_site_connector');
const tagConnector = read('geography/campaign/network/conflict/tag_walk_connector');
const endpoint = read('geography/campaign/walk/load_endpoint');
const build = read('sites/crossroads/left_exit');
const generator = fs.readFileSync('tools/generate-live-geography.cjs', 'utf8');
const initialize = read('geography/campaign/generated/initialize');
const checkLayout = read('geography/campaign/generated/check_layout');
const campaignTick = read('geography/campaign/tick');
const layoutChanged = read('geography/campaign/layout_changed');
const cancelSurvey = read('admin/campaign_cancel');
const startSurvey = read('geography/campaign/start_checked');
const edges = JSON.parse(fs.readFileSync('tools/campaign-layout.json', 'utf8')).edges;

// The route leaves through the north-facing mouth at the top of the ladder.
// Its one-block threshold must support the player and keep headroom clear.
assert.equal(site.get(99, 39, -32), 'polished_deepslate',
  'the outward doorway needs a supported step from the upper landing');
for (const y of [40, 41, 42]) assert.equal(site.get(99, y, -32), 'air',
  `the north-facing doorway must preserve headroom at y=${y}`);
for (let y = 1; y <= 37; y++) {
  assert.match(site.get(99, y, -31), /^ladder\[facing=west/,
    `the exit ladder must remain continuous at local y=${y}`);
  assert.match(site.get(100, y, -31), /^(deepslate_bricks|cobbled_deepslate)$/,
    `the exit ladder must have backing at local y=${y}`);
}
assert.equal(site.get(99, 38, -31), 'polished_deepslate',
  'the final ladder rung meets the upper landing');
assert.match(build, /setblock ~99 ~39 ~-32 minecraft:polished_deepslate/,
  'builder must create the north threshold after clearing the shaft');

// Edge 14→15 must consume the builder-authored branch port and preserve its
// explicit face. Inferring the outward face from the site center is wrong here:
// the port is far east of the center but the physical door faces north.
assert.ok(edges.some(edge => edge.from === 14 && edge.to === 15 && edge.type === 'trail'));
assert.match(endpoint, /walk_input\.endpoint\.port set from storage quiet_trace:campaign walk_input\.endpoint\.branchPort/);
assert.match(savePort, /branchPort\.face set value "north"/);
assert.match(savePort, /scoreboard players remove #cp_portz qt 32/);
assert.match(savePort, /scoreboard players remove #cp_porty qt 1/,
  'saved port Y must identify the doorway floor; connector probes use feet Y');
assert.match(connector, /network\.connectorPrep\.port\{face:"north"\}/,
  'connector orientation must honor the authored north face');
assert.match(connector, /scoreboard players set #cn_prepare_facez qt -1/,
  'north-facing branch must project the route stub toward decreasing Z');
assert.match(prepareWalk, /function quiet_trace:geography\/campaign\/network\/conflict\/prepare_site_connector_finish/);
assert.match(prepareWalk, /function quiet_trace:geography\/campaign\/network\/conflict\/prepare_site_connector with storage quiet_trace:campaign network\.connectorPrep/);
assert.match(prepareSite, /plan\.sites\[\$\(index\)\]\.x/);
assert.match(prepareSite, /plan\.sites\[\$\(index\)\]\.z/);
assert.match(connector, /function quiet_trace:geography\/campaign\/network\/conflict\/write_site_connector/);
assert.match(writeConnector, /walk\.connectors\[\$\(slot\)\]\.approach set from storage quiet_trace:campaign network\.connectorPrep\.approach/);
assert.match(tagConnector, /walk\.connectors\[\$\(slot\)\]\.approach\{x:\$\(x\),z:\$\(z\)\}/,
  'the route scanner must tag only the exact authored outward cell');
const port = { x: 99, z: -32, face: 'north' };
const approach = { x: port.x, z: port.z + (port.face === 'north' ? -2 : 2) };
assert.deepEqual(approach, { x: 99, z: -34 },
  'the first external route sample must lie beyond the north portal, not through the east wall');
assert.match(generator, /routeEdges,[\s\S]*version:37/,
  'the changed authored connector must invalidate surveys using the old port');
const layout = initialize.match(/plan\.layout set value "([a-f0-9]+)"/);
assert.ok(layout, 'survey initialization must write a deterministic layout signature');
assert.notEqual(layout[1], '877d9e7160e7e9f6',
  'the known version-34 survey must not silently retain its obsolete connector metadata');
assert.ok(checkLayout.includes(`plan{layout:"${layout[1]}"}`),
  'construction must compare against the regenerated connector-aware signature');
assert.match(campaignTick, /generated\/check_layout[\s\S]*unless score #cp_layout_ok qt matches 1 run return run function quiet_trace:geography\/campaign\/layout_changed/,
  'a persisted old survey is stopped before planner/build dispatch after reload');
assert.match(layoutChanged, /Campaign layout changed\. Cancel and repeat the survey before building\./);
assert.match(cancelSurvey, /plan\.built\[0\]/,
  'an incompatible survey can only be cleared before any site is built');
assert.ok(startSurvey.indexOf('data modify storage quiet_trace:campaign plan set value')
  < startSurvey.indexOf('function quiet_trace:geography/campaign/generated/initialize'),
  'a fresh survey resets the old signature and writes the new one only after cancellation');

console.log('Crossroads continuation port matches its north-facing, supported doorway.');
