// Saved blocks from the isolated shoreline fixture world, after a clean stop.
// Usage: node tests/check-saved-shore-fixtures.cjs <world>
const assert = require('node:assert/strict');
const {createReader} = require('./read-world-blocks.cjs');
if (!process.argv[2]) throw new Error('Pass the stopped fixture world path');
const block = createReader(process.argv[2]);
const id = (x,y,z) => (block(x,y,z) || '').split('[')[0];
for (let z=-33;z<=-28;z++) {
  const y=99-(z+33);
  for (let x=-1;x<=1;x++) {
    assert.match(id(2000+x,y,2000+z), /^minecraft:polished_deepslate(_stairs)?$/);
    for (let h=1;h<=2;h++) assert.equal(id(2000+x,y+h,2000+z),'minecraft:air');
  }
}
assert.equal(id(2988,99,2982),'minecraft:cobbled_deepslate');
assert.equal(id(3000,101,3000),'minecraft:air');
assert.equal(id(992,100,1000),'minecraft:polished_andesite');
assert.equal(id(1008,100,1000),'minecraft:polished_andesite');
assert.equal(id(991,104,996),'minecraft:lantern');
console.log('Shallow shaft entrance, terrace edge and pump inspection walks passed.');
