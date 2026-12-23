const assert=require('node:assert/strict')
const fs=require('node:fs')
const path=require('node:path')
const {read}=require('./geometry.cjs')
const layout=require('../tools/campaign-layout.json')
const generated='data/quiet_trace/function/geography/campaign/generated'
const cleanup=read('install/clear_surface_plot').split(/\r?\n/).filter(line=>line.startsWith('fill '))
const cleanupSet=new Set(cleanup)
assert.equal(cleanup.length,42,'surface cleanup command inventory remains explicit')

for(const site of layout.sites.filter(site=>site.stage>=28)){
  const stage=site.stage
  const dir=path.join(generated,'prepare_part')
  const parts=fs.readdirSync(dir)
    .filter(name=>new RegExp(`^${stage}_\\d+\\.mcfunction$`).test(name))
    .map(name=>({name,index:Number(name.match(/_(\d+)\.mcfunction$/)[1]),text:fs.readFileSync(path.join(dir,name),'utf8')}))
    .sort((a,b)=>a.index-b.index)
  const found=parts.flatMap(part=>part.text.split(/\r?\n/)
    .filter(line=>cleanupSet.has(line)).map(line=>({part:part.name,index:part.index,line})))
  assert.deepEqual(found.map(item=>item.line),cleanup,
    `stage ${stage}: the generated cleanup exactly preserves source order and coverage`)
  assert.equal(new Set(found.map(item=>item.part)).size,cleanup.length,
    `stage ${stage}: every cleanup fill has its own preparation part`)
  for(const item of found){
    const text=parts.find(part=>part.name===item.part).text
    assert.equal(text.split(/\r?\n/).filter(line=>cleanupSet.has(line)).length,1,
      `stage ${stage}: ${item.part} runs one cleanup fill`)
    assert.match(text,/scoreboard players set #cp_part_done qt 0/,
      `stage ${stage}: ${item.part} resets the preparation completion handshake`)
  }
  const lastCleanup=Math.max(...found.map(item=>item.index))
  for(const functionName of ['install/terrain/cut_surface_terrace','install/foundation/surface']){
    const after=parts.filter(part=>part.index>lastCleanup&&part.text.includes(`function quiet_trace:${functionName}`))
    assert.equal(after.length,1,`stage ${stage}: ${functionName} remains after surface cleanup`)
  }
  const dispatch=read(`geography/campaign/generated/prepare/${stage}`).split(/\r?\n/)
  const dispatchOrder=dispatch.map(line=>line.match(new RegExp(`prepare_part/${stage}_(\\d+)`))?.[1]).filter(Boolean).map(Number)
  const dispatched=new Set(dispatchOrder)
  for(const item of found)assert(dispatched.has(item.index),`stage ${stage}: ${item.part} is reachable from prepare dispatch`)
  assert.deepEqual(dispatchOrder.filter(index=>found.some(item=>item.index===index)),found.map(item=>item.index),
    `stage ${stage}: dispatcher preserves the ordered one-fill sequence`)
  const finalPart=fs.readFileSync(path.join(dir,`${stage}_${dispatchOrder.at(-1)}.mcfunction`),'utf8')
  assert.match(finalPart,/scoreboard players set #cp_part_done qt 1/,
    `stage ${stage}: only completion of the final preparation part releases the stage`)
  for(const index of dispatchOrder.slice(0,-1))
    assert.doesNotMatch(fs.readFileSync(path.join(dir,`${stage}_${index}.mcfunction`),'utf8'),/scoreboard players set #cp_part_done qt 1/,
      `stage ${stage}: partial preparation cannot report completion`)
}
console.log(`Surface cleanup staging passed: ${layout.sites.filter(site=>site.stage>=28).length} surface stages, ${cleanup.length} individual checks per site.`)
