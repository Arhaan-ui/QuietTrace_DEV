const assert = require('node:assert/strict')
const fs = require('node:fs')
const { model, read } = require('./geometry.cjs')
const layout = require('../tools/campaign-layout.json')

const specs = [
  {site:'carriage_hall', stage:20, x:25, z:17, top:11, slices:5, max:5355, old:'fill ~-25 ~1 ~-17 ~25 ~11 ~17 minecraft:deepslate_bricks hollow'},
  {site:'signal_lab', stage:22, x:23, z:16, top:10, slices:4, max:6204, old:'fill ~-23 ~1 ~-16 ~23 ~10 ~16 minecraft:deepslate_bricks hollow'},
  {site:'switchyard', stage:19, x:22, z:17, top:9, slices:4, max:4725, old:'fill ~-22 ~1 ~-17 ~22 ~9 ~17 minecraft:deepslate_bricks hollow'},
  {site:'copy_vault', stage:18, x:19, z:14, top:8, slices:3, max:4524, old:'fill ~-19 ~1 ~-14 ~19 ~8 ~14 minecraft:deepslate_bricks hollow'}
]
const generatedRoot = 'data/quiet_trace/function/geography/campaign/generated/construct_part'

for (const spec of specs) {
  const shellCalls = [
    ...Array.from({length:spec.slices},(_,i)=>`function quiet_trace:sites/${spec.site}/shell_${i}`),
    `function quiet_trace:sites/${spec.site}/shell_seams`
  ]
  const lines = read(`sites/${spec.site}/build`).split(/\r?\n/)
  assert(!lines.includes(spec.old), `${spec.site}: original oversized shell fill removed`)
  const indexes = shellCalls.map(call=>lines.indexOf(call))
  assert(indexes.every(i=>i>=0), `${spec.site}: all shell slices are called`)
  assert.deepEqual(indexes,[...indexes].sort((a,b)=>a-b),`${spec.site}: shell calls keep authored order`)
  const roof = lines.findIndex(line=>line.includes('minecraft:deepslate_tiles') && line.startsWith('fill '))
  assert(indexes.at(-1)<roof,`${spec.site}: seams clear before the existing roof cap`)

  let largest = 0
  for (const call of shellCalls) {
    const functionPath = call.replace('function quiet_trace:','').replaceAll('/','\\')
    const file = `data/quiet_trace/function/${functionPath}.mcfunction`
    for (const line of fs.readFileSync(file,'utf8').split(/\r?\n/).filter(Boolean)) {
      const m=line.match(/^fill ~(-?\d+) ~(-?\d+) ~(-?\d+) ~(-?\d+) ~(-?\d+) ~(-?\d+) /)
      assert(m,`${file}: expected literal relative fill`)
      const [,x0,y0,z0,x1,y1,z1]=m.map(Number)
      largest=Math.max(largest,(Math.abs(x1-x0)+1)*(Math.abs(y1-y0)+1)*(Math.abs(z1-z0)+1))
    }
  }
  assert(largest<=8192,`${spec.site}: maximum shell fill ${largest} exceeds bound`)
  assert.equal(largest,spec.max,`${spec.site}: authored slice dimensions changed unexpectedly`)

  const replay=model(spec.site)
  for (const y of [2,4,5])
    assert.equal(replay.get(0,y,0),'air',`${spec.site}: interior remains open at y=${y}`)
  assert.match(replay.get(-spec.x,Math.ceil(spec.top/2),10),/bricks/,`${spec.site}: west shell remains continuous`)
  assert.match(replay.get(spec.x,Math.ceil(spec.top/2),10),/bricks/,`${spec.site}: east shell remains continuous`)

  const stage=layout.sites.find(site=>site.builder===spec.site)?.stage
  assert.equal(stage,spec.stage,`${spec.site}: campaign stage remains canonical`)
  const parts=fs.readdirSync(generatedRoot)
    .filter(name=>new RegExp(`^${stage}_\\d+\\.mcfunction$`).test(name))
    .map(name=>[name,fs.readFileSync(`${generatedRoot}/${name}`,'utf8')])
  const found=parts.flatMap(([name,text])=>text.split(/\r?\n/).filter(line=>shellCalls.includes(line)).map(line=>[name,line]))
  assert.deepEqual(found.map(([,line])=>line),shellCalls,`${spec.site}: generated construction calls remain ordered`)
  assert.equal(new Set(found.map(([name])=>name)).size,shellCalls.length,`${spec.site}: each shell operation is its own campaign part`)
}
console.log('Four site shell replays, interior continuity, fill bounds, and campaign part ordering passed.')
