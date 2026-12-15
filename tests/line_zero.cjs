// Run from pack root with node tests/line_zero.cjs. Geometry only, no server physics.
const fs = require('node:fs')
const assert = require('node:assert/strict')
const read = name => fs.readFileSync('data/quiet_trace/function/' + name + '.mcfunction','utf8')
const world = new Map(), errors = [], books = []
const get = (x,y,z) => world.get([x,y,z].join()) ?? 'rock'
const block = (x,y,z) => get(x,y,z).split(/[\[{]/)[0]
let volume = 0, largest = 0
function build(name, dy = 0) {
  for (const line of read(name).split(/\r?\n/)) {
    if (!line || line.startsWith('#')) continue
    if (line.startsWith('function quiet_trace:')) { build(line.split(':')[1],dy); continue }
    const parts = line.split(' ')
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
for(let i=1;i<=81;i++)timerTick(i)
assert.deepEqual(calls,[[40,'quiet_trace:audio/stop_owned'],[81,'quiet_trace:encounter/line/answer']])
assert.equal(score.get('line_phase'),3)
console.log('Fourth-note decay, 40 quiet ticks and delayed response passed')
