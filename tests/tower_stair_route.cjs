const assert = require('node:assert/strict');
const { model } = require('./geometry.cjs');
const tower = model('tower');
const starts = [
  [-3, 3, 'east'], [3, 2, 'north'], [2, -3, 'west'], [-3, -2, 'south'],
  [-2, 3, 'east'], [3, 2, 'north'], [2, -3, 'west'], [-3, -2, 'south'],
  [-2, 3, 'east'], [3, 2, 'north'],
];
const directions = { east: [1, 0], north: [0, -1], west: [-1, 0], south: [0, 1] };
for (const [flight, [x, z, facing]] of starts.entries()) {
  const [dx, dz] = directions[facing];
  for (let step = 0; step < 4; step++) {
    const p = [x + dx * step, flight * 4 + step + 1, z + dz * step];
    assert.equal(tower.get(...p), `dark_oak_stairs[facing=${facing},half=bottom,shape=straight]`, `stair ${p}`);
    assert.equal(tower.get(p[0], p[1] - 1, p[2]), 'dark_oak_planks', `support ${p}`);
    for (let dy = 1; dy <= 2; dy++) assert.equal(tower.get(p[0], p[1] + dy, p[2]), 'air', `clearance ${p}`);
  }
  if (flight === starts.length - 1) continue;
  const level = (flight + 1) * 4;
  const end = [x + dx * 3, z + dz * 3];
  const [nx, nz, nf] = starts[flight + 1];
  const [ndx, ndz] = directions[nf];
  const destination = [nx - ndx, nz - ndz];
  const queue = [end], seen = new Set();
  while (queue.length) {
    const [px, pz] = queue.shift();
    if (seen.has(`${px},${pz}`)) continue;
    seen.add(`${px},${pz}`);
    for (const [sx, sz] of Object.values(directions)) {
      const a = px + sx, b = pz + sz;
      if (tower.get(a, level, b) === 'dark_oak_planks' && tower.get(a, level + 1, b) === 'air' && tower.get(a, level + 2, b) === 'air') queue.push([a, b]);
    }
  }
  assert.ok(seen.has(destination.join(',')), `landing between flights ${flight + 1} and ${flight + 2}`);
}
for (let y = 1; y <= 40; y++) {
  assert.equal(tower.get(-4, y, -3), 'ladder[facing=south]', `backup ladder ${y}`);
  assert.ok(!['air', '?'].includes(tower.get(-4, y, -4)), `ladder support ${y}`);
}
assert.match(tower.get(0, 41, 1), /^stone_button\[face=floor/);
for (const x of [-1, 1]) assert.match(tower.get(x, 41, 0), /^oxidized_copper_bulb\[/);
for (const x of [-3, 3]) assert.match(tower.get(x, 1, 0), /^barrel\[/);
console.log('Signal Tower ten flights, nine connected landings, supports, two-block clearance, backup ladder and relay passed.');
