const assert=require('node:assert/strict');
const {plan}=require('../tools/campaign-planner.cjs');
const terrain={};
for(let x=-90;x<=150;x++) for(let z=-90;z<=90;z++)
  terrain[`${x},${z}`]={surface:64,bearing:0,water:false,lava:false,cave:false};
const site=(id,dx,dz)=>({id,dx,dz,mode:'surface',range:32,step:16,
  bounds:{minX:-2,maxX:2,minZ:-2,maxZ:2,minY:-2,maxY:5},
  entrance:{x:-3,y:0,z:0},exit:{x:3,y:0,z:0}});
const input={seed:42,worldSeed:'test-flat',origin:{x:0,z:0},limits:{minY:-64,maxY:319},protected:[],terrain,
  sites:[site('a',0,0),{...site('b',48,0),link:{from:'a',kind:'rail',width:1}}]};
const result=plan(input);
assert.equal(result.complete,true);
assert.deepEqual(result,plan(input));
assert.equal(result.routes[0].path[0].x,3);
assert.equal(result.routes[0].path.at(-1).x,45);
const protectedInput={...input,protected:[{minX:-2,maxX:2,minZ:-2,maxZ:2}],sites:[{...site('a',0,0),range:0}]};
assert.equal(plan(protectedInput).complete,false);
const wet={...terrain,'0,0':{surface:64,bearing:0,water:true,waterDepth:3,lava:false,cave:false}};
assert.equal(plan({...input,terrain:wet,sites:[{...site('a',0,0),range:0}]}).complete,false);
const missing={...terrain}; delete missing['1,1'];
assert.equal(plan({...input,terrain:missing,sites:[{...site('a',0,0),range:0}]}).failures[0].reason,'missing terrain');
const river={...terrain};
for(let x=19;x<=22;x++) for(let z=-90;z<=90;z++)
  river[`${x},${z}`]={surface:60,bearing:0,water:true,waterDepth:4,lava:false,cave:false};
const fixed=[{...site('a',0,0),range:0},{...site('b',48,0),range:0,link:{from:'a',kind:'rail',width:0}}];
assert.equal(plan({...input,terrain:river,sites:fixed}).complete,false);
const bridged=plan({...input,terrain:river,sites:[fixed[0],{...fixed[1],link:{...fixed[1].link,bridge:true,maxSpan:8}}]});
assert.equal(bridged.complete,true);
assert(bridged.routes[0].path.some(p=>p.assembly==='bridge'));
assert.equal(plan({...input,sites:[{...site('a',0,0),mode:'underground',depth:20}]}).complete,true);
assert.throws(()=>plan({...input,sites:[{...site('a',0,0),range:256,step:1}]}));
console.log('Campaign planner determinism, bounds, protection, terrain and route checks passed.');
