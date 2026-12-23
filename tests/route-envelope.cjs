'use strict';
const assert=require('node:assert/strict');
const fs=require('node:fs');
const {lineCells,cells,acceptCandidate}=require('../tools/route-envelope.cjs');
const tr=(id,path,extra={})=>({id,type:'trail',path:path.map(([x,y,z])=>({x,y,z})),connectors:[],...extra});
const rail=(id,path,extra={})=>({id,type:'rail',path:path.map(([x,y,z])=>({x,y,z})),connectors:[],...extra});
const pass=(a,b)=>{const x=acceptCandidate(b,[{...a,cells:cells(a)}]);assert.equal(x.ok,true,JSON.stringify(x));};
const fail=(a,b)=>{const x=acceptCandidate(b,[{...a,cells:cells(a)}]);assert.equal(x.ok,false);assert.equal(x.other,a.id);assert.ok(x.cell);};

assert.equal(lineCells({x:0,y:0,z:0},{x:3,y:0,z:0}).length,4,'gaps expand to every crossed block');
const jA=tr('A',[[0,64,0],[2,64,0]],{connectors:[{id:'station-4',cell:{x:0,y:63,z:0},compatibleTypes:['trail']}]});
const jB=tr('B',[[0,64,0],[0,64,2]],{connectors:[{id:'station-4',cell:{x:0,y:63,z:0},compatibleTypes:['trail']}]});
pass(jA,jB);
fail(jA,tr('wrong-connector',[[0,64,0],[0,64,2]],{connectors:[{id:'other-site',cell:{x:0,y:63,z:0},compatibleTypes:['trail']}]}));
fail(jA,tr('wrong-elevation',[[0,65,0],[0,65,2]],{connectors:[{id:'station-4',cell:{x:0,y:64,z:0},compatibleTypes:['trail']}]}));
fail(tr('cross-a',[[0,64,0],[4,64,0]]),tr('cross-b',[[2,64,-2],[2,64,2]]));
fail(tr('parallel-a',[[0,64,0],[5,64,0]]),tr('parallel-b',[[0,64,0],[5,64,0]]));
fail(rail('rail-a',[[0,64,0],[4,64,0]]),tr('trail-b',[[2,64,-2],[2,64,2]]));
const support=tr('support-a',[[0,64,0],[4,64,0]],{supportCells:[{x:2,y:62,z:0}]});
fail(support,tr('support-b',[[2,65,-1],[2,65,1]]));
// Vertical separation alone is insufficient; only a matching explicit,
// supported crossing record can authorize it.
fail(tr('low',[[0,64,0],[4,64,0]]),tr('high',[[2,70,-2],[2,70,2]],{supportCells:[{x:2,y:66,z:0}]}));
pass(tr('low2',[[0,64,0],[4,64,0]],{crossings:[{id:'bridge-1',x:2,z:0,supported:true,clearance:3}]}),
  tr('high2',[[2,73,-2],[2,73,2]],{crossings:[{id:'bridge-1',x:2,z:0,supported:true,clearance:3}]}));
const bad=acceptCandidate(tr('bad',[[0,64,0],[4,64,0]]),[{...tr('prior',[[2,64,-2],[2,64,2]]),cells:cells(tr('prior',[[2,64,-2],[2,64,2]]))}]);
assert.equal(bad.ok,false); assert.equal(bad.accepted,undefined,'failed candidate leaves reservations unchanged');
// Open approach, approved Crossroads topology, and independent False Platform.
const graph=fs.readFileSync(require('node:path').join(__dirname,'../data/quiet_trace/function/geography/campaign/generated/network_edges.mcfunction'),'utf8');
const edges=[...graph.matchAll(/\{index:(\d+),from:(\d+),to:(\d+),type:"(trail|rail)"\}/g)].map(m=>({index:+m[1],from:+m[2],to:+m[3],type:m[4]}));
assert.equal(edges.find(e=>e.from===3&&e.to===4)?.type,'trail');
assert.ok(edges.some(e=>e.from===14&&e.to===15),'left/east continuation remains');
assert.ok(!edges.some(e=>e.from===14&&e.to===14),'right return creates no progression edge');
assert.ok(edges.some(e=>e.from===24||e.to===24),'False Platform has its own graph identity');
assert.equal(edges.length,32,'default network includes the opening and all authored links');
assert.equal(edges.filter(e=>e.type==='rail').length,3,'three authored rail connections remain');
const source=n=>fs.readFileSync(require('node:path').join(__dirname,`../data/quiet_trace/function/${n}.mcfunction`),'utf8');
assert.match(source('sites/crossroads/left_exit'),/minecraft:ladder\[facing=west\]/,'left continuation remains authored');
assert.match(source('sites/crossroads/build'),/crossroads\/left_exit/);
assert.doesNotMatch(source('sites/crossroads/return_gallery'),/story\/visit\/|#v\d+|#visits/,'right return grants no progression credit');
assert.match(source('sites/crossroads/build'),/return_gallery|clear_return_water/,'right side retains its authored return route');
assert.match(source('geography/campaign/generated/site/24'),/stage:24/,'False Platform remains its own progressive site');
console.log('Discrete route envelope cases passed.');
