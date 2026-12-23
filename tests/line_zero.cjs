// Run from pack root with node tests/line_zero.cjs. Geometry only, no server physics.
const fs = require('node:fs')
const assert = require('node:assert/strict')
const read = name => fs.readFileSync('data/quiet_trace/function/' + name + '.mcfunction','utf8')
const world = new Map(), errors = [], books = [], conditionalBuilds = []
const get = (x,y,z) => world.get([x,y,z].join()) ?? 'rock'
const block = (x,y,z) => get(x,y,z).split(/[\[{]/)[0]
let volume = 0, largest = 0
function build(name, dy = 0) {
  for (const line of read(name).split(/\r?\n/)) {
    if (!line || line.startsWith('#')) continue
    if (line.startsWith('function quiet_trace:')) { build(line.slice('function quiet_trace:'.length),dy); continue }
    const positioned = line.match(/^execute positioned ~ ~(-?\d+) ~ run function quiet_trace:(.+)$/)
    if (positioned) { build(positioned[2],dy+Number(positioned[1])); continue }
    // The quarry builder runs this final surface writer only after publishing
    // its marker. Replay that actual call in the geometry fixture so ordering
    // regressions are caught instead of approximated with a hand-placed block.
    const conditionalPositioned = line.match(/^execute if entity @e\[type=minecraft:marker,tag=qt_quarry,.*\] positioned ~ ~(-?\d+) ~ run function quiet_trace:(.+)$/)
    if (conditionalPositioned) {
      conditionalBuilds.push(conditionalPositioned[2])
      build(conditionalPositioned[2],dy+Number(conditionalPositioned[1]))
      continue
    }
    const parts = line.split(' ')
    if (parts[0] === 'scoreboard') continue // state commands do not change geometry
    if (parts[0] === 'item') {
      books.push(parts.slice(3,6).map(v => Number(v.slice(1))))
      continue
    }
    if (line.includes('summon ') || line.startsWith('execute ')) continue
    const fill = parts[0] === 'fill'
    assert(fill || parts[0] === 'setblock',line)
    const coords = parts.slice(1,fill?7:4).map(v=>Number(v.slice(1)))
    const [a,b,c,d=a,e=b,f=c] = coords
    const id = parts[fill?7:4].replace('minecraft:','')
    const count = (Math.abs(a-d)+1)*(Math.abs(b-e)+1)*(Math.abs(c-f)+1)
    assert(count <= 32768, line)
    largest = Math.max(count,largest)
    volume += count
    for(let x=Math.min(a,d);x<=Math.max(a,d);x++)
      for(let y=Math.min(b,e);y<=Math.max(b,e);y++)
        for(let z=Math.min(c,f);z<=Math.max(c,f);z++) {
          const hollow = parts.at(-1)==='hollow' && ![a,d].includes(x) && ![b,e].includes(y) && ![c,f].includes(z)
          world.set([x,y+dy,z].join(),hollow?'air':id)
        }
  }
}
build('sites/underground/entry',40)
build('sites/underground/cavern')
build('sites/quarry/build')
function check(ok, label) { if (!ok) errors.push(label) }
for(let z=-33;z<=6;z++) {
  const y=6-z
  check(get(0,y,z).includes('stairs[facing=north'), 'descending stair '+z)
  for(let h=1;h<=3;h++) check(block(0,y+h,z)==='air','stair clearance '+z+','+h)
}
for(let y=-12;y<=-4;y++) {
  check(block(4,y,-3)==='ladder' && block(5,y,-3)!=='air','ladder '+y)
}
for(let x=-21;x<=23;x++) {
  check(block(x,-12,0).endsWith('rail') && block(x,-13,0)!=='air','rail '+x)
  for(let h=-11;h<=-10;h++) check(block(x,h,0)==='air','cart clearance '+x)
}
for(let z=2;z<=9;z++) check(block(21,-12,z).endsWith('rail') && block(21,-11,z)==='air' && block(21,-10,z)==='air','siding '+z)
for(const x of [-15,-5,5,15]) check(block(x,-12,0)==='detector_rail','plate '+x)
for(const p of [[3,-2,-3],[-21,-11,-2],[18,-11,-2]]) check(block(...p)==='stone_button','control '+p)
for(const p of books) check(block(...p)==='barrel','journal '+p)
const free = (x,y,z)=>/^(air|ladder|stone_button|.*sign|.*door|lever|.*rail)$/.test(block(x,y,z))
const walkable=(x,y,z)=>free(x,y,z)&&free(x,y+1,z)&&
  (!free(x,y-1,z) && !/fence|wall|bars|lantern/.test(block(x,y-1,z)) ||
   block(x,y,z)==='ladder' || block(x,y-1,z)==='ladder' || block(x,y-1,z)==='iron_trapdoor')
function walk(p) {
  const queue=[p], seen=new Set([p.join()])
  for (const [x,y,z] of queue) {
    for (const [dx,dz] of [[1,0],[0,1],[-1,0],[0,-1],[0,0]]) {
      for(const dy of [-1,0,1]) {
        if(!dx&&!dz&&!['ladder','iron_trapdoor'].includes(block(x,y,z))&&
           !['ladder','iron_trapdoor'].includes(block(x,y+dy,z))) continue
        const q=[x+dx,y+dy,z+dz]
        if(seen.has(q.join()) || !walkable(...q)) continue
        if(dy===1&&!free(x,y+2,z) || dy===-1&&!free(q[0],y+1,q[2])) continue
        seen.add(q.join()); queue.push(q)
      }
    }
  }
  return queue
}
const reachable=walk([0,40,-33])
for(const p of [[0,1,8],[3,-2,-3],[4,-12,-3],[-21,-12,-1],[18,-12,-1],[20,-12,8],...books]) {
  check(reachable.some(q=>Math.abs(p[0]-q[0])+Math.abs(p[2]-q[2])<=1 && Math.abs(p[1]-q[1])<=1),'access '+p)
}
const quarryWorkRoute = [
  [8,1,-5,'glazed assay-office threshold'],
  [-8,-2,-2,'headframe pit work bay'],
  [-11,-2,4,'headframe ladder footing'],
  [14,1,9,'east loading-stage stair'],
  [19,2,10,'suspended skip and receiving barrel']
]
for (const [x,y,z,label] of quarryWorkRoute) {
  check(reachable.some(q=>Math.abs(x-q[0])+Math.abs(y-q[1])+Math.abs(z-q[2])<=1 && walkable(...q)),
    'arrival-to-work route reaches '+label)
}
// Include the complete composed build order, including the surface weighhouse
// and the final access pass. The north portal must stay open after every writer.
const portalClear = () => {
  for (let z=-39;z<=-33;z++) for (let x=-1;x<=1;x++)
    for (let y=40;y<=42;y++) if (block(x,y,z)!=='air') return false
  return true
}
for(let z=-39;z<=-34;z++) {
  check(['polished_deepslate','yellow_terracotta'].includes(block(0,39,z)),'surface portal floor '+z)
  for(let y=40;y<=42;y++) check(block(0,y,z)==='air','surface portal clearance '+z+','+y)
}
check(portalClear(),'surface portal remains clear after final builder call')
check(conditionalBuilds.includes('exhibit/quarry_build'),'actual conditional quarry exhibit writer is included in build-order replay')
const quarryBuildSource=read('sites/quarry/build')
check(quarryBuildSource.indexOf('function quiet_trace:sites/quarry/inspection_slit')>quarryBuildSource.indexOf('function quiet_trace:exhibit/quarry_build'),
  'rail inspection slit is the final Quarry writer after exhibits and site details')
check(block(-10,-3,0)==='light_gray_stained_glass','walk-safe glass inspection lens reveals the rail below')
check(block(-10,-12,0).endsWith('rail'),'inspection lens aligns over the authored trolley track')
for(let y=-7;y<=-4;y++) check(block(-10,y,0)==='air','inspection shaft stays clear '+y)
for(let y=-11;y<=-9;y++) check(block(-10,y,0)==='air','inspection shaft preserves rail travel clearance '+y)
check(block(-10,-8,-2)==='lantern'&&block(-10,-7,-2)==='deepslate_bricks',
  'inspection shaft has a supported side lamp outside the rail corridor')
for(const p of [[-11,-3,0],[-9,-3,0],[-10,-3,-1],[-10,-3,1]])
  check(block(...p)!=='air','inspection lens is surrounded by a solid walk-safe frame '+p)
check(read('sites/quarry/surface_access').includes('"Rail below"'),
  'arrival sign tells players the trolley line is below')
check(reachable.some(q=>q[0]===0&&q[1]===40&&q[2]===-40),'stairs connect to marked surface approach')
check(reachable.some(q=>q[0]===12&&q[1]===41&&q[2]===-34),'surface stair approach connects to weighhouse entrance')
const weighhousePath = [
  ...Array.from({length:5},(_,i)=>[i+2,40,-34]),
  [7,40,-34],
  ...Array.from({length:5},(_,i)=>[i+8,41,-34])
]
check(get(7,39,-34).includes('polished_deepslate_stairs[facing=east]'),'eastbound half-stair joins the raised deck')
check(weighhousePath.every(p=>walkable(...p)),'continuous stair-to-weighhouse cells with body clearance')
for(let x=2;x<=7;x++) check(block(x,38,-34)!=='air','lower connector support '+x)
for(let x=8;x<=12;x++) check(block(x,39,-34)!=='air','raised deck support '+x)
const pathBlockBefore=world.get('5,41,-34')
world.set('5,41,-34','minecraft:stone')
check(!weighhousePath.every(p=>walkable(...p)),'blocked connector headroom rejects the direct path')
if(pathBlockBefore===undefined)world.delete('5,41,-34');else world.set('5,41,-34',pathBlockBefore)
for(let x=5;x<=18;x++) {
  check(get(x,6,-15).includes('dark_oak_log[axis=x]'),'assay office north timber lintel '+x)
  check(get(x,6,-5).includes('dark_oak_log[axis=x]'),'assay office south timber lintel '+x)
  check(block(x,8,-11)==='deepslate_tiles'&&block(x,8,-9)==='deepslate_tiles','assay office roof trim remains joined to roof plane '+x)
  check(block(x,8,-10)==='deepslate_tile_slab','assay office muted roof trim '+x)
}
for(let x=7;x<=9;x++) check(get(x,4,-6).includes('dark_oak_log[axis=x]'),'assay office entrance timber header '+x)
const boardReach = points => points.some(p=>reachable.some(q=>Math.abs(q[0]-p[0])+Math.abs(q[1]-p[1])+Math.abs(q[2]-p[2])<=1))
const boardPoints=[[-21,-12,-1],[-21,-12,1],[-20,-12,0]]
const boardingReady = () => block(-21,-12,0).endsWith('rail')&&boardReach(boardPoints)
check(boardingReady(),'player can reach a boarding position beside the live track')
// Negative fixtures prove the checks reject a blocked landing, obstructed head
// space, track obstruction, missing boarding rail and a late builder overwrite.
const portalProbe = (x,y,z) => block(x,y,z)==='air'
const probeBefore = world.get('0,40,-34')
world.set('0,40,-34','minecraft:stone')
check(!portalClear()&&!portalProbe(0,40,-34),'stone-filled stair landing rejected')
if(probeBefore===undefined)world.delete('0,40,-34');else world.set('0,40,-34',probeBefore)
const headBefore = world.get('0,41,-35')
world.set('0,41,-35','minecraft:stone')
check(!portalClear(),'blocked portal headroom rejected')
if(headBefore===undefined)world.delete('0,41,-35');else world.set('0,41,-35',headBefore)
const railClear = () => {for(let x=-21;x<=23;x++)for(let y of [-11,-10])if(block(x,y,0)!=='air')return false;return true}
const railBefore = world.get('0,-11,0')
world.set('0,-11,0','minecraft:iron_bars')
check(!railClear(),'iron bars in cart swept path rejected')
if(railBefore===undefined)world.delete('0,-11,0');else world.set('0,-11,0',railBefore)
const boardingRailBefore=world.get('-21,-12,0')
world.set('-21,-12,0','minecraft:air')
check(!boardingReady(),'boarding fixture rejects a reachable platform with no rail at the boarding point')
if(boardingRailBefore===undefined)world.delete('-21,-12,0');else world.set('-21,-12,0',boardingRailBefore)
const boardBefore=world.get('-21,-12,-1')
check(walkable(-21,-12,-1),'boarding approach is walkable before obstruction')
world.set('-21,-12,-1','minecraft:iron_bars')
check(!walkable(-21,-12,-1),'blocked boarding approach cell is not walkable')
if(boardBefore===undefined)world.delete('-21,-12,-1');else world.set('-21,-12,-1',boardBefore)
const lateBefore = world.get('0,40,-34')
world.set('0,40,-34','minecraft:stone') // representative later builder write
check(!portalClear(),'late builder overwrite of entrance rejected')
if(lateBefore===undefined)world.delete('0,40,-34');else world.set('0,40,-34',lateBefore)
for(const [k,state] of world) {
  const [x,y,z]=k.split(',').map(Number)
  if(y>20 && Math.abs(x)>2) continue // shared surface rim
  if(/^(.*lantern|gravel|.*rail|.*_sign|redstone_wire|stone_button|iron_chain|ladder)(\[|$)/.test(state)) {
    let dx=0,dz=0,dy=state.includes('hanging=true')||state.startsWith('iron_chain')?1:-1
    if(/wall_sign|face=wall|ladder/.test(state)){
      dy=0;dx=state.includes('facing=east')?-1:state.includes('facing=west')?1:0
      dz=state.includes('facing=south')?-1:state.includes('facing=north')?1:0
    }
    check(block(x+dx,y+dy,z+dz)!=='air','unsupported '+state+' '+k)
  }
}
console.log({volume,largest,reachable:reachable.length,books:books.length,errors:errors.length})
if(errors.length) { console.error(errors.slice(-24)); process.exitCode=1 }

// Simulate the actual timer branches with a seated rider and a settled cart.
// Fail on early playback, a missing quiet boundary or a pass that grants credit before arrival.
const score = new Map([['line_phase',2],['line_timer',0],['audio_owner',1]])
const calls = []
function timerTick(time){
  for(const line of read('encounter/line/hold').split(/\r?\n/)){
    if(!line || line.startsWith('#')) continue
    let run = line.replace(/^execute /,'')
    let ok=true
    while (/^(if|unless) score /.test(run)){
      const m=run.match(/^(if|unless) score #(\w+) qt matches ([.\d]+) (.*)$/)
      assert(m,line)
      const v=score.get(m[2]), [lo,hi]=m[3].includes('..')?m[3].split('..'):[m[3],m[3]]
      ok=ok && (m[1]==='if')===(v!==undefined&&(!lo||v>=+lo)&&(!hi||v<=+hi))
      run=m[4]
    }
    if(!ok)continue
    run=run.replace(/^run /,'')
    const op=run.match(/^scoreboard players (set|add) #(\w+) qt (\d+)$/)
    if(op){score.set(op[2],+op[3]+(op[1]==='add'?score.get(op[2])||0:0));continue}
    if(run.startsWith('function ')){calls.push([time,run.split(' ')[1]]);continue}
    assert.fail('Unmodelled command in the held timer: '+line)
  }
}
const silenceSnapshots=new Map()
for(let i=1;i<=81;i++) { timerTick(i); silenceSnapshots.set(i,score.get('audio_silence')||0) }
assert.deepEqual(calls,[[40,'quiet_trace:audio/stop_owned'],[81,'quiet_trace:encounter/line/answer']])
assert.equal(score.get('line_phase'),3)
assert.equal(silenceSnapshots.get(40),1)
assert.equal(silenceSnapshots.get(80),1)
assert.equal(silenceSnapshots.get(81),0)
const sharedPlay=read('audio/play')
assert.match(sharedPlay,/execute if score #audio_silence qt matches 1 run return 0/,
  'the shared direct-play helper rejects authored sounds during a protected interval')
assert.match(read('encounter/line/hold'),/matches 40 run scoreboard players set #audio_silence qt 1/,
  'Line Zero engages the global silence guard when the notes stop')
assert.match(read('encounter/line/hold'),/matches 81 run scoreboard players set #audio_silence qt 0/,
  'Line Zero releases the guard before its separate response')
assert.match(read('encounter/line/reset'),/scoreboard players set #audio_silence qt 0/,
  'Line Zero recovery cannot leave the shared silence guard stuck')
assert.match(read('audio/tick'),/unless score #audio_owner qt matches 1\.\.2 run scoreboard players set #audio_silence qt 0/,
  'the audio tick clears a stale silence flag when no sequence owns audio')
console.log('Fourth-note decay, 40 quiet ticks and delayed response passed')
