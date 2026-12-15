// Check the Junction anchor mapping and staged route dispatch without a world.
const assert = require('node:assert/strict');
const fs = require('node:fs');
const base = 'data/quiet_trace/function/';
const read = file => fs.readFileSync(base + file + '.mcfunction', 'utf8');
const zSlots = [4128, 4256, 4000, 4384, 3872];
const anchor = read('install/route_anchor');
for (let i = 0; i < 23; i++) {
  const candidate = read(`install/terrain/14_${i}`);
  const slot = Number(candidate.match(/set #candidate_z_idx qt (\d+)/)[1]);
  const anchorZ = Number(anchor.match(new RegExp(`matches ${slot} positioned ~-6400 ~ ~(-?\\d+)`))[1]);
  assert.equal(-anchorZ, zSlots[slot - 1], `Junction candidate ${i} has an inconsistent Z anchor`);
}
const junction = read('install/place/14');
assert.match(junction, /#prev_z_idx qt = #candidate_z_idx qt/);
assert.doesNotMatch(junction, /set #prev_z_idx qt/);
const staged = read('install/route_stage/build');
for (let site = 15; site <= 22; site++) for (let src = 1; src <= 5; src++) for (let dst = 1; dst <= 5; dst++) {
  const name = `route_${site}_${src}_${dst}`;
  assert.ok(staged.split(/\r?\n/).some(line => line.endsWith(`run function quiet_trace:rail/link/${name}`)), name);
  assert.match(read(`rail/link/${name}`), /unless score #route_staged qt matches 1 run forceload add/);
}
for (let n = 23; n <= 27; n++) {
  assert.match(read(`install/place/${n}`), /run function quiet_trace:install\/route_stage\/start_late/);
  assert.match(read(`install/place/${n}`), /matches 1 run function quiet_trace:install\/foundation\/underground_caisson/);
}
const late = read('install/route_stage/build_late');
for (const [id, name] of [[28,'return_beacon'],[29,'relay_hamlet'],[30,'mirror_observatory'],[31,'last_survey_gate']]) {
  assert.match(read('install/place/' + id), /run function quiet_trace:install\/route_stage\/start_late/);
  for (let distance = 800; distance <= 1824; distance += 128) {
    assert.ok(late.includes(`matches ${id} if score #route_distance qt matches ${distance} run function quiet_trace:rail/link/surface_${name}_${distance}`));
    assert.match(read(`rail/link/surface_${name}_${distance}`), /unless score #route_staged qt matches 1 run execute positioned/);
  }
}
assert.doesNotMatch(read('install/route_stage/start_late'), /set #route_mode qt 1/);
console.log('Junction anchors, 200 underground links and 36 surface link dispatches passed.');
