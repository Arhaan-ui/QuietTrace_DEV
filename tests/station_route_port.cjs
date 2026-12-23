const assert=require('node:assert/strict');
const fs=require('node:fs');
const path=require('node:path');
const {model}=require('./geometry.cjs');

const generator=fs.readFileSync('tools/generate-live-geography.cjs','utf8');
assert.match(generator,/\[6,\{dx:-13,dz:0\}\]/,
  'North Cut route port is authored at the station west arrival');
const generated=fs.readFileSync('data/quiet_trace/function/geography/campaign/generated/site/6.mcfunction','utf8');
assert.match(generated,/port:\{dx:-13,dz:0\}/,
  'generated station metadata uses the west boarding entrance');
assert.match(generated,/samples:\[[^\n]*dx:-12,dz:-1[^\n]*dx:-12,dz:1/,
  'the eastward arrival apron corners participate in the deterministic terrain survey');

const build=fs.readFileSync('data/quiet_trace/function/sites/station/build.mcfunction','utf8');
const arrival=fs.readFileSync('data/quiet_trace/function/sites/station/arrival.mcfunction','utf8');
assert.ok(build.indexOf('function quiet_trace:sites/station/arrival')>build.lastIndexOf('item replace block'),
  'the final builder creates the route landing after its core platform and before wayfinding');
assert.ok(build.indexOf('function quiet_trace:sites/station/arrival')<build.indexOf('function quiet_trace:sites/station/wayfinding'));

const station=model('station');
for(let x=-14;x<=-13;x++)for(let z=-1;z<=1;z++){
  assert.match(station.get(x,0,z),/gravel|polished_andesite|yellow_terracotta/,'arrival landing has a stable floor at '+[x,0,z]);
  for(let y=1;y<=3;y++)assert.equal(station.get(x,y,z),'air','arrival landing headroom '+[x,y,z]);
}
for(let z of [-1,1])for(let x of [-12,-11]){
  assert.notEqual(station.get(x,0,z),'?','station-side walk joins the existing platform floor '+[x,0,z]);
  for(let y=1;y<=3;y++)assert.equal(station.get(x,y,z),'air','station-side walk clearance '+[x,y,z]);
}
assert.equal(station.get(-13,0,0),'yellow_terracotta','the site marks the route-to-platform connector');
assert.match(station.get(-11,1,0),/^powered_rail\[shape=east_west,powered=false/,
  'the cart remains stationary at the boarding end before the release lever');
assert.match(station.get(-12,2,0),/^lever\[/,'the separate rider release remains reachable beside the track');
assert.match(station.get(0,1,0),/^detector_rail\[/,'the event still requires cart movement over its detector');
const pathToRail=station.reachable([-13,1,0]);
assert.ok(pathToRail.has('-11,1,0'),'the west route connector reaches the station track without a forced jump');

const blocked=model('station');
for(let y=1;y<=2;y++)for(let z=-1;z<=1;z++)blocked.cells.set(`-13,${y},${z}`,'stone');
assert.throws(()=>{
  for(let z=-1;z<=1;z++)for(let y=1;y<=2;y++)
    assert.equal(blocked.get(-13,y,z),'air','blocked arrival apron');
},/blocked arrival apron/,'a blocked approach is caught rather than counted as a valid station connection');

console.log('North Cut route port reaches a supported, three-wide west platform apron and the stationary boarding rail.');
