const assert=require('node:assert/strict')
const fs=require('node:fs')
const {read}=require('./geometry.cjs')
const layout=require('../tools/campaign-layout.json')
const generated='data/quiet_trace/function/geography/campaign/generated'
const budget=32768

function fillVolume(line){
  const at=line.indexOf('fill ');if(at<0)return 0
  const args=line.slice(at).trim().split(/\s+/).slice(1,7)
  assert.equal(args.length,6,`could not parse fill coordinates: ${line}`)
  const n=args.map(token=>Number(token.startsWith('~')?token.slice(1)||'0':token))
  assert(n.every(Number.isFinite),`unsupported fill coordinate: ${line}`)
  return (Math.abs(n[3]-n[0])+1)*(Math.abs(n[4]-n[1])+1)*(Math.abs(n[5]-n[2])+1)
}

for(const site of layout.sites){
  const stage=site.stage
  const dispatch=read(`geography/campaign/generated/prepare/${stage}`).split(/\r?\n/)
  const ids=dispatch.map(line=>line.match(new RegExp(`prepare_part/${stage}_(\\d+)`))?.[1]).filter(Boolean).map(Number)
  assert(ids.length>0,`stage ${stage}: preparation dispatcher exists`)
  assert.deepEqual(ids,[...ids].sort((a,b)=>a-b),`stage ${stage}: preparation order is stable`)
  for(const [position,id] of ids.entries()){
    const file=`${generated}/prepare_part/${stage}_${id}`
    const lines=read(file.replace('data/quiet_trace/function/',''))
    assert.match(lines,/scoreboard players set #cp_part_done qt 0/,`${file}: begins with an incomplete state`)
    const active=lines.split(/\r?\n/).filter(line=>line&&!line.startsWith('#')&&!line.startsWith('scoreboard players set #cp_part_done'))
    const volume=active.reduce((sum,line)=>sum+fillVolume(line),0)
    assert(volume<=budget,`${file}: aggregate direct fill volume ${volume} exceeds ${budget}`)
    const calls=active.filter(line=>/^function |\brun function /.test(line))
    if(calls.length)assert.equal(active.length,1,`${file}: a called helper is isolated from other preparation work`)
    const completion=lines.includes('scoreboard players set #cp_part_done qt 1')
    assert.equal(completion,position===ids.length-1,`${file}: only the final part releases the preparation stage`)
  }
}
console.log(`Preparation volume budget passed: ${layout.sites.length} site stages, max ${budget} direct fill cells per part.`)
