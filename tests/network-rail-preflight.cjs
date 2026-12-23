const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const root = path.resolve(__dirname, '..');
const fn = name => fs.readFileSync(path.join(root, 'data/quiet_trace/function', name + '.mcfunction'), 'utf8');

const dispatch = fn('geography/campaign/network/rail/tick');
const preflight = fn('geography/campaign/network/preflight_rail');
const scan = fn('geography/campaign/network/rail/scan_tick');
const point = fn('geography/campaign/network/rail/scan_point');
const column = fn('geography/campaign/network/rail/scan_column');
const supports = fn('geography/campaign/network/rail/stage_supports');
const loadSupport = fn('geography/campaign/network/rail/load_support');
const stageSupport = fn('geography/campaign/network/rail/stage_support');
const stage = fn('geography/campaign/network/rail/stage_cell');
const compare = fn('geography/campaign/network/rail/check_cell');
const commitTick = fn('geography/campaign/network/rail/commit_tick');
const commit = fn('geography/campaign/network/rail/commit_cell');
const finalize = fn('geography/campaign/network/rail/finalize');
const blocked = fn('geography/campaign/network/blocked');
const gate = fn('geography/campaign/network/preflight_complete');
const pedestrianCompare = fn('geography/campaign/network/conflict/check_pedestrian');
const walkSupportScan = fn('geography/campaign/network/conflict/scan_walk_supports');
const walkSupportStage = fn('geography/campaign/network/conflict/stage_walk_support');

assert.match(dispatch, /cn_preflight qt matches 1 run return run function quiet_trace:geography\/campaign\/network\/preflight_rail/);
assert.ok(preflight.indexOf('rail/scan_tick') < preflight.indexOf('rail/commit_tick'));
assert.ok(preflight.indexOf('rail/commit_tick') < preflight.indexOf('rail/finalize'));
assert.match(scan, /load_point[\s\S]*scan_point[\s\S]*stage_supports[\s\S]*cn_rail_index qt 1/);
assert.match(scan, /cn_rail_bad qt 0[\s\S]*scan_point[\s\S]*stage_supports[\s\S]*cn_rail_bad qt matches 1[\s\S]*network\/blocked/,
  'a conflict at any corridor cell, including the last sample in a point, survives later successful cell checks and fails the candidate');
assert.equal((point.match(/function quiet_trace:geography\/campaign\/network\/rail\/scan_column/g) || []).length, 9,
  'every sampled rail point expands to all nine cells in the built X/Z corridor');
assert.equal((column.match(/stage_cell with storage/g) || []).length, 4,
  'each corridor cell stages the occupied cell and three clearance cells');
assert.match(supports, /railPoint\.support\[0\][\s\S]*railPoint\.support\[1\][\s\S]*railPoint\.support\[2\]/);
assert.match(loadSupport, /railPoint\.support\[\$\(index\)\]/);
assert.match(stageSupport, /role:"rail_support"[\s\S]*network\/rail\/check_cell[\s\S]*candidateReservation append/);
assert.match(stage, /network\/rail\/check_cell[\s\S]*if score #cn_conflict qt matches 1[\s\S]*unless score #cn_conflict qt matches 1 run data modify storage quiet_trace:campaign network\.candidateReservation append/);

// The real comparator checks every relevant accepted reservation role. Tests
// assert the datapack command predicates, not the separate Node envelope model.
for (const role of ['surface', 'clearance', 'support', 'rail_support'])
  assert.match(compare, new RegExp(`network\\.railCell\\{role:"corridor"\\}[\\s\\S]*role:"${role}"`),
    `rail travel cells conflict with accepted pedestrian ${role} cells`);
assert.match(compare, /network\.railCell\{role:"corridor"\}[\s\S]*role:"corridor"/,
  'rail travel cells compare with accepted rail routes');
for (const role of ['corridor', 'surface', 'clearance', 'support', 'rail_support'])
  assert.match(compare, new RegExp(`network\\.railCell\\{role:"rail_support"\\}[\\s\\S]*role:"${role}"`),
    `actual rail support cells conflict with accepted ${role} cells`);
assert.match(compare, /connectorId:\$\(connectorId\)/);
assert.match(compare, /routeType:"rail"/);
assert.match(compare, /unless score #cn_connector qt matches 1\.\./,
  'an unassigned or mismatched connector cannot authorize shared rail cells');
assert.match(compare, /unless data storage quiet_trace:campaign network\.reservations\[\{x:\$\(x\),y:\$\(y\),z:\$\(z\),role:"corridor",routeType:"rail",connectorId:\$\(connectorId\)\}\]/,
  'same-cell rail sharing requires exact coordinates, matching rail type, and matching site-port ID');
assert.match(pedestrianCompare, /role:"corridor"[\s\S]*role:"rail_support"/,
  'pedestrian scan also sees accepted rail corridor and support reservations');
assert.match(walkSupportScan, /~-2[\s\S]*~-3[\s\S]*~-4/);
assert.match(walkSupportStage, /role:"support"[\s\S]*check_walk_support[\s\S]*candidateReservation append/,
  'pedestrian reservations include only support cells the builder places, for rail comparisons');

assert.match(commitTick, /load_candidate_cell[\s\S]*unless data storage quiet_trace:campaign network\.conflictCell\.x run scoreboard players set #cn_rail_phase qt 3[\s\S]*rail\/commit_cell/);
assert.match(commit, /unless data storage quiet_trace:campaign network\.reservations\[\{x:\$\(x\),y:\$\(y\),z:\$\(z\),role:"\$\(role\)",edge:\$\(edge\)\}\] run data modify storage quiet_trace:campaign network\.reservations append/,
  'commit replays are idempotent by exact edge, cell and role');
assert.match(blocked, /candidateReservation set value \[\][\s\S]*cn_rail_phase qt 0/,
  'a failed candidate drops all staged rail cells and resets the scan phase');
assert.match(fn('geography/campaign/network/start'), /reservations:\[\],candidateReservation:\[\],conflictValidation:"pending"[\s\S]*cn_rail_phase qt 0/,
  'a new preflight rebuilds reservation state and scan indices from a deterministic empty baseline');
assert.match(commit, /unless data storage quiet_trace:campaign network\.reservations\[\{x:\$\(x\),y:\$\(y\),z:\$\(z\),role:"\$\(role\)",edge:\$\(edge\)\}\]/,
  'a restart during commit cannot duplicate already accepted cells');
assert.match(finalize, /plannedEdges append[\s\S]*candidateReservation set value \[\][\s\S]*network\/advance/,
  'no edge is archived or advanced until candidate commit finishes');
const replan = fn('admin/campaign_network_replan');
assert.match(replan, /cn_state qt matches 1 unless score #cn_preflight qt matches 1/,
  'an interrupted active survey may be reset only while its authoritative preflight flag is active');
assert.match(replan, /cw_owned qt matches 1[\s\S]*walk\/release with storage quiet_trace:campaign walk\.point[\s\S]*scoreboard players set #cn_state qt 0/,
  'replanning releases the interrupted survey ticket before clearing its session state');
assert.match(replan, /cp_build_stage qt matches 0[\s\S]*installed qt matches 0[\s\S]*plan\.built\[0\] run return/,
  'the recovery path stays unavailable after construction has started or a site has been built');
assert.match(gate, /plannedEdges\[31\][\s\S]*cn_edge qt matches 32[\s\S]*conflictValidation set value "clear"/);
assert.match(gate, /plannedEdges\[30\][\s\S]*cn_edge qt matches 31[\s\S]*conflictValidation set value "clear"/);
assert.equal((gate.match(/conflictValidation set value "clear"/g) || []).length, 2,
  'clear is set only for the complete 32-link or 31-link plan');
const siteBuild = fn('geography/campaign/build/start');
assert.match(siteBuild,/cn_preflight_done qt matches 1/,
  'campaign structure construction requires a completed route preflight');
assert.match(siteBuild,/network\{status:"preflight_complete",conflictValidation:"clear"\}/,
  'a stale or blocked network state cannot authorize structure construction');
assert.match(siteBuild,/plannedEdges\[31\]/);
assert.match(siteBuild,/plannedEdges\[30\]/);
assert.match(fn('admin/campaign_build_site'),/geography\/campaign\/build\/start/);
assert.match(fn('admin/campaign_build_sites'),/geography\/campaign\/build\/next/);
assert.match(fn('geography/campaign/build/next'),/geography\/campaign\/build\/start/);
const manualNetworkStart=fn('admin/campaign_network_start');
assert.match(manualNetworkStart,/cp_state qt matches 4/);
assert.match(manualNetworkStart,/cn_preflight_done qt matches 1[\s\S]*plan\.built\[27\]/,
  'manual flow can preflight before construction, but only begins route construction after all sites exist');
const cancel=fn('admin/campaign_cancel');
assert.match(cancel,/cn_state qt 0[\s\S]*cn_preflight_done qt 0[\s\S]*data remove storage quiet_trace:campaign network/,
  'cancelling an unbuilt plan clears cached route approval before a replacement survey');
assert.match(fn('geography/campaign/start_checked'),/cn_preflight_done qt 0[\s\S]*data remove storage quiet_trace:campaign network/,
  'every new native survey starts without stale route preflight state');
console.log('Datapack rail reservation call-path and fail-closed gate checks passed.');
