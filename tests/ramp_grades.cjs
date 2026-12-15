// Static grade composition checks. Minecraft rail updates still require runtime testing.
const fs = require('node:fs'), assert = require('node:assert/strict');
const root = 'data/quiet_trace/function/rail/ramp/';
const read = name => fs.readFileSync(root + name + '.mcfunction', 'utf8');
for (const direction of ['up', 'down']) for (let n = 1; n <= 64; n++) {
  let remaining = n, x = 0, previous = direction === 'up' ? -n + 1 : n + 1;
  while (remaining) {
    const size = Math.min(8, remaining);
    const anchor = direction === 'up' ? -remaining + size : remaining - size;
    const segment = read('underground_' + direction + '_' + size);
    const rails = [...segment.matchAll(/setblock ~(\d+) ~(-?\d+) ~0 minecraft:powered_rail/g)];
    assert.equal(rails.length, size);
    for (const [, localX, localY] of rails) {
      const y = anchor + Number(localY);
      assert(Math.abs(y - previous) <= 1, 'Grade discontinuity at ' + (x + Number(localX)));
      previous = y;
    }
    x += size;
    remaining -= size;
  }
  assert(Math.abs(previous - 1) <= 1, 'Destination discontinuity');
}
assert(64 * (64 + 9) * 7 <= 32768, 'Sealed grade must fit the fill limit');
console.log('Up and down grades of 1–64 blocks compose with continuous rail heights.');
