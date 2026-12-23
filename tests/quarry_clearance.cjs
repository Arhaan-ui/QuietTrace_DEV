const assert = require('node:assert/strict')
const fs = require('node:fs')
const { read } = require('./geometry.cjs')
const layout = require('../tools/campaign-layout.json')
const calls=[0,1].map(i=>`function quiet_trace:sites/quarry/clearance_${i}`)
const files=[0,1].map(i=>`sites/quarry/clearance_${i}`)
const cells=new Set();let largest=0
for(const file of files)for(const line of read(file).split(/\r?\n/).filter(Boolean)){
  const m=line.match(/^fill ~(-?\d+) ~(-?\d+) ~(-?\d+) ~(-?\d+) ~(-?\d+) ~(-?\d+) minecraft:air$/)
  assert(m,`${file}: literal air clearance fill`)
  const [,ax,ay,az,bx,by,bz]=m.map(Number)
  const volume=(Math.abs(bx-ax)+1)*(Math.abs(by-ay)+1)*(Math.abs(bz-az)+1)
  largest=Math.max(largest,volume);assert(volume<=8192,`${file}: ${volume} exceeds bound`)
  for(let x=Math.min(ax,bx);x<=Math.max(ax,bx);x++)for(let y=Math.min(ay,by);y<=Math.max(ay,by);y++)for(let z=Math.min(az,bz);z<=Math.max(az,bz);z++){
    const key=`${x},${y},${z}`;assert(!cells.has(key),`overlapping clearance slices at ${key}`);cells.add(key)
  }
}
assert.equal(cells.size,49*6*31,'clearance halves reproduce the full original volume')
for(let x=-24;x<=24;x++)for(let y=1;y<=6;y++)for(let z=-15;z<=15;z++)assert(cells.has(`${x},${y},${z}`),`gap at ${x},${y},${z}`)
const build=read('sites/quarry/build').split(/\r?\n/)
const positions=calls.map(call=>build.indexOf(call))
assert(positions.every(i=>i>=0),'both clearance halves are called')
assert.deepEqual(positions,[...positions].sort((a,b)=>a-b),'clearance precedes Quarry details')
assert(!read('sites/details/quarry').includes('fill ~-24 ~1 ~-15 ~24 ~6 ~15 minecraft:air'),'old oversized fill removed from nested detail function')
const stage=layout.sites.find(site=>site.builder==='quarry')?.stage
const root='data/quiet_trace/function/geography/campaign/generated/construct_part'
const parts=fs.readdirSync(root).filter(name=>new RegExp(`^${stage}_\\d+\\.mcfunction$`).test(name))
  .map(name=>[name,fs.readFileSync(`${root}/${name}`,'utf8')])
const found=parts.flatMap(([name,text])=>text.split(/\r?\n/).filter(line=>calls.includes(line)).map(line=>[name,line]))
assert.deepEqual(found.map(([,line])=>line),calls,'generated Quarry stage calls both halves in order')
assert.equal(new Set(found.map(([name])=>name)).size,2,'the two clearance halves occupy distinct campaign ticks')
assert(largest<=8192)
console.log(`Quarry clearance split passed: largest fill ${largest}; full cell coverage and staged call path verified.`)
