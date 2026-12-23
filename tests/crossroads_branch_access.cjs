const assert = require('node:assert/strict');
const fs = require('node:fs');
const { model, read } = require('./geometry.cjs');

const site = model('crossroads');
const build = read('sites/crossroads/build');
const wayfinding = read('sites/crossroads/wayfinding');
const interaction = read('story/interaction/crossroads');

// The north approach must physically reach the left-side key and the track must
// pass through both bulkheads after the junction interaction opens its gate.
assert.match(site.get(4, 2, -4), /^stone_pressure_plate\[/,
  'left gate key must sit on the bulkhead floor, not inside its solid base');
assert.match(site.get(4, 1, -4), /deepslate_bricks|polished_andesite/,
  'left gate key must have a full supporting block');
for (const x of [4, 16]) {
  for (let y = 2; y <= 4; y++) {
    for (let z = -7; z <= -5; z++) {
      assert.equal(site.get(x, y, z), 'air', `rail envelope blocked at ${x},${y},${z}`);
    }
  }
}
for (let y = 3; y <= 4; y++) {
  assert.equal(site.get(4, y, -4), 'air', `left gate key headroom blocked at 4,${y},-4`);
}
assert.match(interaction, /setblock ~17 ~1 ~-6 minecraft:rail\[shape=east_west\]/,
  'the left interaction must restore the rail after clearing the door');

const throughKey = site.reachable([0, 1, -6]);
assert.ok(throughKey.has(String([4, 2, -4])),
  'player must be able to reach the left gate key from the north approach');

const open = model('crossroads');
open.cells.set('17,1,-6', 'rail[shape=east_west]');
open.cells.set('17,2,-6', 'air');
const leftRoute = open.reachable([0, 1, -6]);
assert.ok(leftRoute.has(String([27, 1, -6])),
  'the left rail must reach the continuation tunnel after the interaction');

// The west/right service branch must physically return to the same hall and
// remain absent from the narrative campaign graph.
const rightRoute = site.reachable([-12, 2, -6]);
assert.ok(rightRoute.has(String([0, 1, 6])), 'the right branch must return into the junction hall');
for (const name of ['sites/crossroads/seal_return', 'sites/crossroads/clear_return_water', 'sites/crossroads/clear_return_water_at']) {
  assert.doesNotMatch(read(name), /story\/(?:visit|interaction)\/crossroads|scoreboard players/i,
    `${name} must not grant or trigger progression on the return branch`);
}
const layout = JSON.parse(fs.readFileSync('tools/campaign-layout.json', 'utf8'));
const outgoing = layout.edges.filter(edge => edge.from === 14);
assert.deepEqual(outgoing.map(({ to, type }) => ({ to, type })), [{ to: 15, type: 'trail' }],
  'only the left/east continuation is part of campaign geography');
assert.ok(wayfinding.includes('DONT turn left.'), 'the exact canonical warning must remain');

console.log('Crossroads left-key access, rail clearance, right return loop and graph direction passed source geometry checks.');
