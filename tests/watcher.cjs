const assert=require('node:assert/strict');
const fs=require('node:fs'), crypto=require('node:crypto');
const hash=p=>crypto.createHash('sha256').update(fs.readFileSync(p)).digest('hex');
const original='reference-assets/watcher/2024_02_20_full-black-skin-with-white-eyes-22347373.png';
assert.equal(hash(original),'48e0ec451ef453052806cc477ee1cda808fc19f2a58c35b0dd255cb22909b39a');
assert.equal(hash(original),hash('resource-pack/assets/quiet_trace/textures/entity/watcher.png'));
const model=JSON.parse(fs.readFileSync('resource-pack/assets/quiet_trace/models/item/watcher.json'));
assert.equal(model.elements.length,12);
for(const part of model.elements) {
  assert(part.from.every(n=>n>=-16 && n<=32));
  assert(part.to.every(n=>n>=-16 && n<=32));
  for(const face of Object.values(part.faces)) assert(face.uv.every(n=>n>=0 && n<=16));
}
const functionFile=name=>fs.readFileSync('data/quiet_trace/function/'+name+'.mcfunction','utf8');
assert.match(functionFile('events/watcher/probe'),/watcher\/ray/);
assert.match(functionFile('events/watcher/vanish'),/kill @e\[tag=qt_watcher_part/);
assert.match(functionFile('events/watcher/model'),/#watch_model qt matches 1/);
console.log('Watcher asset provenance, model bounds and fallback checks passed.');
