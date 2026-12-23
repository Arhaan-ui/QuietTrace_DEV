const assert=require('node:assert/strict');
const fs=require('node:fs');
const {model}=require('./geometry.cjs');

const station=model('station');
const build=fs.readFileSync('data/quiet_trace/function/sites/station/build.mcfunction','utf8');
const wayfinding=fs.readFileSync('data/quiet_trace/function/sites/station/wayfinding.mcfunction','utf8');
const panels=[
  {x:-9,y:1,z:-3,text:'CART FROM HUT',support:[-9,0,-3],block:'dark_oak_sign'},
  {x:-19,y:3,z:-5,text:'LAMP TEST',support:[-20,3,-5],block:'dark_oak_wall_sign'},
  {x:10,y:1,z:3,text:'END BUFFER',support:[10,0,3],block:'dark_oak_sign'}
];
for(const {x,y,z,text,support,block} of panels) {
  const sign=station.get(x,y,z);
  assert.match(sign,new RegExp(`${block}\\[`),`${text} sign missing`);
  const line=wayfinding.split(/\r?\n/).find(value=>value.startsWith(`setblock ~${x} ~${y} ~${z} `));
  assert.ok(line&&line.includes(text)&&line.includes('has_glowing_text:1b')&&line.includes('color:"yellow"'));
  assert.match(station.get(...support),/stone_bricks/ ,`${text} sign lacks a solid floor or backing`);
}
assert.ok(wayfinding.includes('Place west end')&&wayfinding.includes('Pull west lever'));
assert.ok(wayfinding.includes('Board before'),'the player is told to board before releasing the cart');
assert.ok(wayfinding.includes('Hut lever only')&&wayfinding.includes('Station lamp'));
assert.ok(wayfinding.includes('Push cart west')&&wayfinding.includes('to return it'),
  'the east buffer explains how to recover and return the empty cart');
assert.match(station.get(-12,2,0),/^lever\[/,'rider-operated west rail lever remains in place');
assert.match(station.get(-11,1,0),/^powered_rail\[/,'west launcher rail remains in place');
assert.match(station.get(-18,1,-5),/^lever\[/,'independent lamp-test lever remains in place');
assert.match(station.get(0,1,0),/^detector_rail\[/,'station detector remains unchanged');
assert.ok(build.indexOf('function quiet_trace:sites/station/wayfinding')>build.lastIndexOf('item replace block'),
  'station guidance must follow the two existing book/container writes');
const stagedDirectory='data/quiet_trace/function/geography/campaign/generated/construct_part';
const stagedContainsWayfinding=fs.readdirSync(stagedDirectory).filter(name=>name.endsWith('.mcfunction'))
  .some(name=>fs.readFileSync(`${stagedDirectory}/${name}`,'utf8').includes('function quiet_trace:sites/station/wayfinding'));
assert.ok(stagedContainsWayfinding,'staged campaign construction must include station guidance');
console.log('North Cut cart and independent lamp-test guidance preserve both lever circuits and the detector.');
