const assert=require('node:assert/strict');
const {summarizeColumn}=require('../tools/export-terrain.cjs');
const column=blocks=>(x,y,z)=>'minecraft:'+(blocks[y] ?? 'air');
assert.deepEqual(summarizeColumn(column({5:'grass_block',4:'dirt',3:'stone',2:'stone',1:'stone'}),0,0,0,10),
  {surface:5,bearing:1,water:false,lava:false,cave:true});
assert.deepEqual(summarizeColumn(column({6:'water',5:'water',4:'sand',3:'stone',2:'stone',1:'stone',0:'bedrock'}),0,0,0,10),
  {surface:4,bearing:0,water:true,waterDepth:2,lava:false,cave:false});
assert.equal(summarizeColumn(column({5:'chest'}),0,0,0,10),null);
assert.equal(summarizeColumn(()=>null,0,0,0,10),null);
assert.equal(summarizeColumn(column({5:'stone',4:'lava',3:'stone'}),0,0,0,10).lava,true);
assert.deepEqual(summarizeColumn(column({5:'snow_block',4:'packed_ice',3:'packed_ice',2:'stone',1:'stone',0:'bedrock'}),0,0,0,10),
  {surface:5,bearing:0,water:false,lava:false,cave:false},
  'packed ice is continuous, stable footing below a snowy surface rather than a gap in the terrain profile');
console.log('Conservative terrain export classification passed.');
