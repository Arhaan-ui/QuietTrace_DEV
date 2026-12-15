// Verify that staged foundation operations preserve the original fill bounds and order.
const fs = require('node:fs');
const assert = require('node:assert/strict');
const base = 'data/quiet_trace/function/install/';
const read = name => fs.readFileSync(base + name + '.mcfunction', 'utf8').split(/\r?\n/);
const original = read('foundation/underground_caisson');
const staged = read('foundation/dispatch');
const fills = original.filter(l => l.startsWith('fill '));
let step = 15;
for (const line of fills) {
  const match = line.match(/^fill ~-36 (\S+) ~-36 ~36 (\S+) ~36 (.*)$/);
  const parts = match ? [
    `fill ~-36 ${match[1]} ~-36 ~-1 ${match[2]} ~36 ${match[3]}`,
    `fill ~0 ${match[1]} ~-36 ~36 ${match[2]} ~36 ${match[3]}`
  ] : [line];
  for (const part of parts) {
    assert.ok(staged.includes(`execute if score #foundation_step qt matches ${step} run ${part}`), `step ${step}`);
    step++;
  }
}
assert.equal(step, 61);
assert.match(read('foundation/tick').join('\n'), /#foundation_step qt matches 61\.\./);
for (let site=15; site<=27; site++) {
  assert.match(read(`check_water/${site}`).join('\n'), /run function quiet_trace:install\/foundation\/queue/);
  assert.match(read(`place/${site}`).join('\n'), /unless score #foundation_ready qt matches 1/);
}
console.log('61 foundation steps preserve fill coverage and site queue guards.');
