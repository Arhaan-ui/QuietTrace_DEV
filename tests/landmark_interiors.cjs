// Literal builder replay only. Rendered appearance and ladder operation require a client.
const assert=require('node:assert/strict');
const {model}=require('./geometry.cjs');
const archive=model('archive');
for(let y=6;y<=23;y++) {
  assert.match(archive.get(-21,y,-5),/^ladder\[facing=east/);
  assert.match(archive.get(-22,y,-5),/^(stripped_)?dark_oak_log/);
}
assert.match(archive.get(-18,24,-3),/deepslate_tiles/);
const gate=model('last_survey_gate');
for(const side of [-1,1]) {
  for(let y=1;y<=22;y++) {
    assert.match(gate.get(side*33,y,10),/^ladder/);
    assert.match(gate.get(side*34,y,10),/^polished_basalt/);
  }
  for(const y of [6,12,18]) assert.equal(gate.get(side*30,y,17),'dark_oak_planks');
  assert.equal(gate.get(side*26,1,15),'air');
}
console.log('Landmark ladder backing, service floors and openings passed literal replay.');
