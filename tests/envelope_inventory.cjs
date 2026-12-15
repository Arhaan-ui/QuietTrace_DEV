const assert=require('node:assert/strict');
const fs=require('node:fs');
const {inventory}=require('../tools/inventory-envelopes.cjs');
const list=inventory();
assert.equal(list.length,28);
for(const entry of list) {
  assert(fs.existsSync('data/quiet_trace/function/sites/'+entry.builder+'/build.mcfunction'));
  assert(Object.values(entry.bounds).every(Number.isFinite));
  assert(entry.reviewRequired);
}
assert.deepEqual(list.map(x=>x.stage),Array.from({length:28},(_,i)=>i+4));
console.log('All 28 authored builder envelopes inventoried for review.');
