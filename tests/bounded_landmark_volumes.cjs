const assert = require('node:assert/strict')
const fs = require('node:fs')
const { read } = require('./geometry.cjs')
const layout = require('../tools/campaign-layout.json')
const generatedRoot = 'data/quiet_trace/function/geography/campaign/generated/construct_part'

function checkContiguous(name, files, expectedBounds, expectedBlock, maxVolume) {
  const cells = new Set()
  let largest = 0
  for (const file of files) for (const line of read(file).split(/\r?\n/).filter(Boolean)) {
    const match = line.match(/^fill ~(-?\d*) ~(-?\d*) ~(-?\d*) ~(-?\d*) ~(-?\d*) ~(-?\d*) (minecraft:[^ ]+)$/)
    assert(match, `${file}: expected simple relative fill`)
    const [, ax, ay, az, bx, by, bz, block] = match
    assert.equal(block, expectedBlock, `${file}: source block`)
    const [x0,y0,z0,x1,y1,z1]=[ax,ay,az,bx,by,bz].map(Number)
    const volume=(Math.abs(x1-x0)+1)*(Math.abs(y1-y0)+1)*(Math.abs(z1-z0)+1)
    largest=Math.max(largest,volume)
    assert(volume<=maxVolume,`${file}: fill ${volume} exceeds ${maxVolume}`)
    for(let x=Math.min(x0,x1);x<=Math.max(x0,x1);x++)
      for(let y=Math.min(y0,y1);y<=Math.max(y0,y1);y++)
        for(let z=Math.min(z0,z1);z<=Math.max(z0,z1);z++){
          const cell=`${x},${y},${z}`
          assert(!cells.has(cell),`${name}: overlapping slices at ${cell}`)
          cells.add(cell)
        }
  }
  const [x0,y0,z0,x1,y1,z1]=expectedBounds
  const expectedCount=(x1-x0+1)*(y1-y0+1)*(z1-z0+1)
  assert.equal(cells.size,expectedCount,`${name}: complete cell count`)
  for(let x=x0;x<=x1;x++)for(let y=y0;y<=y1;y++)for(let z=z0;z<=z1;z++)
    assert(cells.has(`${x},${y},${z}`),`${name}: gap at ${x},${y},${z}`)
  return largest
}

const hallCalls=[0,1,2].map(i=>`function quiet_trace:sites/shared/monument_hall_foundation_${i}`)
const hallFiles=[0,1,2].map(i=>`sites/shared/monument_hall_foundation_${i}`)
const hallMax=checkContiguous('three landmark footings',hallFiles,[-30,-3,-22,30,-1,22],'minecraft:cobbled_deepslate',8192)
for(const site of ['surveyor_infirmary','false_platform','fifth_ledger']){
  const source=read(`sites/${site}/build`).split(/\r?\n/)
  assert(!source.includes('fill ~-30 ~-3 ~-22 ~30 ~-1 ~22 minecraft:cobbled_deepslate'),`${site}: old oversized footing removed`)
  const positions=hallCalls.map(call=>source.indexOf(call))
  assert(positions.every(i=>i>=0),`${site}: all footing slices called`)
  assert.deepEqual(positions,[...positions].sort((a,b)=>a-b),`${site}: footing slice order`)
  const stage=layout.sites.find(s=>s.builder===site)?.stage
  const parts=fs.readdirSync(generatedRoot).filter(n=>new RegExp(`^${stage}_\\d+\\.mcfunction$`).test(n))
    .map(n=>[n,fs.readFileSync(`${generatedRoot}/${n}`,'utf8')])
  const found=parts.flatMap(([n,t])=>t.split(/\r?\n/).filter(line=>hallCalls.includes(line)).map(line=>[n,line]))
  assert.deepEqual(found.map(([,line])=>line),hallCalls,`${site}: generated footing call path`)
  assert.equal(new Set(found.map(([n])=>n)).size,hallCalls.length,`${site}: bounded footing steps`)
}

const chamberCalls=[0,1,2].map(i=>`function quiet_trace:sites/last_survey_gate/chamber_clear_${i}`)
const chamberFiles=[0,1,2].map(i=>`sites/last_survey_gate/chamber_clear_${i}`)
const chamberMax=checkContiguous('final receiver chamber excavation',chamberFiles,[-17,-12,-14,17,-2,30],'minecraft:air',8192)
const gate=read('sites/last_survey_gate/build').split(/\r?\n/)
assert(!gate.includes('fill ~-17 ~-12 ~-14 ~17 ~-2 ~30 minecraft:air'),'old single-command chamber cut removed')
const chamberPositions=chamberCalls.map(call=>gate.indexOf(call))
assert(chamberPositions.every(i=>i>=0),'all chamber excavation slices are called')
assert.deepEqual(chamberPositions,[...chamberPositions].sort((a,b)=>a-b),'chamber slices remain ordered')
const gateStage=layout.sites.find(s=>s.builder==='last_survey_gate')?.stage
const gateParts=fs.readdirSync(generatedRoot).filter(n=>new RegExp(`^${gateStage}_\\d+\\.mcfunction$`).test(n))
  .map(n=>[n,fs.readFileSync(`${generatedRoot}/${n}`,'utf8')])
const foundChamber=gateParts.flatMap(([n,t])=>t.split(/\r?\n/).filter(line=>chamberCalls.includes(line)).map(line=>[n,line]))
assert.deepEqual(foundChamber.map(([,line])=>line),chamberCalls,'generated chamber excavation call path')
assert.equal(new Set(foundChamber.map(([n])=>n)).size,chamberCalls.length,'each excavation slice gets its own construction step')
console.log(`Bounded landmark volumes passed: foundation ${hallMax}, chamber excavation ${chamberMax}; exact cells, call order, and staged dispatch verified.`)
