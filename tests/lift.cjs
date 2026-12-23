// Standalone authored-geometry and controller regression. Run from the datapack root.
const assert = require('node:assert/strict')
const fs = require('node:fs')
const read = name => fs.readFileSync('data/quiet_trace/function/'+name+'.mcfunction','utf8')
const world = new Map(), books = [], controls = []
const get = (x,y,z) => world.get([x,y,z].join()) ?? 'stone'
const block = (...p) => get(...p).split(/[\[{]/)[0]
let maxFill = 0, min = [0,0,0], max = [0,0,0]
function build(name, dy=0){
  for (const line of read(name).split(/\r?\n/)) {
    if(!line || /^#|^execute |^scoreboard /.test(line)) continue
    if(line.startsWith('function quiet_trace:')) {build(line.split(':')[1]);continue}
    const parts = line.split(' ')
    if(parts[0]==='item'){books.push(parts.slice(3,6).map(s=>+s.slice(1)));continue}
    const fill = parts[0]==='fill'
    assert(fill||parts[0]==='setblock',line)
    const [a,b,c,d=a,e=b,f=c] = parts.slice(1,fill?7:4).map(s=>+s.slice(1))
    const id = parts[fill?7:4].replace('minecraft:','')
    if(/_button|^lever/.test(id))controls.push([a,b,c])
    maxFill = Math.max(maxFill,(Math.abs(a-d)+1)*(Math.abs(b-e)+1)*(Math.abs(c-f)+1))
    assert(maxFill<=32768,line)
    for(let x=Math.min(a,d);x<=Math.max(a,d);x++)
      for(let y=Math.min(b,e);y<=Math.max(b,e);y++)
        for(let z=Math.min(c,f);z<=Math.max(c,f);z++) {
          const pos=[x,y+dy,z]
          pos.forEach((v,i)=>{min[i]=Math.min(v,min[i]);max[i]=Math.max(v,max[i])})
          const interior = ![a,d].includes(x)&&![b,e].includes(y)&&![c,f].includes(z)
          world.set(pos.join(),interior&&parts.at(-1)==='hollow'?'air':id)
        }
  }
  if(name==='sites/freight_lift/hall_shell_seams_1')
    for(const y of [4,7,9])assert.equal(block(0,y,0),'air',`lift hall shell seam stays open before detail at y=${y}`)
}
build('sites/underground/entry',40)
build('sites/underground/cavern')
build('sites/freight_lift/build')
assert(maxFill<=8192,`unbounded Freight Lift fill: ${maxFill}`)
const liftBuild=read('sites/freight_lift/build').split(/\r?\n/).filter(Boolean)
const stagedCalls=liftBuild.filter(line=>/^function quiet_trace:sites\/freight_lift\/hall_shell_(?:[0-3]|seams_[01])$/.test(line))
const expectedCalls=[
  ...[0,1,2,3].map(i=>`function quiet_trace:sites/freight_lift/hall_shell_${i}`),
  'function quiet_trace:sites/freight_lift/hall_shell_seams_0',
  'function quiet_trace:sites/freight_lift/hall_shell_seams_1'
]
assert.deepEqual(stagedCalls,expectedCalls,'Freight Lift shell batches run in order before the hall detail pass')
const generatedPartsDir='geography/campaign/generated/construct_part'
const generatedShellParts=fs.readdirSync('data/quiet_trace/function/'+generatedPartsDir).sort((a,b)=>
  Number(a.match(/_(\d+)\.mcfunction$/)?.[1]||0)-Number(b.match(/_(\d+)\.mcfunction$/)?.[1]||0))
  .map(file=>[file,read(generatedPartsDir+'/'+file.replace(/\.mcfunction$/,'')).split(/\r?\n/)])
  .filter(([,lines])=>lines.some(line=>/^function quiet_trace:sites\/freight_lift\/hall_shell_(?:[0-3]|seams_[01])$/.test(line)))
assert.deepEqual(generatedShellParts.map(([,lines])=>lines.find(line=>/^function quiet_trace:sites\/freight_lift\/hall_shell_(?:[0-3]|seams_[01])$/.test(line))),
  stagedCalls,'each Freight Lift shell batch gets a generated construction part in order')
assert.equal(new Set(generatedShellParts.map(([file])=>file)).size,6,'Freight Lift shell batches advance in separate campaign parts')
assert.equal(controls.length,4)
assert.equal(books.length,3)
for(let z=-33;z<=5;z++) {
  assert.match(get(0,6-z,z),/stairs\[facing=north/,'entry '+z)
  for(let h=1;h<=3;h++)assert.equal(block(0,6-z+h,z),'air','headroom '+z)
}
for(let x=-48;x<=48;x++) {
  if(x===18){assert.equal(block(x,1,0),'iron_bars');continue}
  assert.match(block(x,1,0),/rail$/,'line at '+x)
  assert.notEqual(block(x,0,0),'air')
  for(let y=2;y<=3;y++)assert.equal(block(x,y,0),'air','cart clearance '+x)
}
for(const y of [0,8,16]) {
  for(let x=16;x<=20;x++)for(let z=-11;z<=-7;z++){
    assert.equal(block(x,y,z),y===8&&x<=17?'waxed_oxidized_cut_copper':'waxed_cut_copper')
    for(let h=1;h<=3;h++)assert.equal(block(x,y+h,z),'air','cage '+[x,y+h,z])
  }
  if(y)assert.equal(block(12,y,-12),'red_concrete')
}
const free = (x,y,z)=>/^(air|.*sign|lever|.*button|.*rail)$/.test(block(x,y,z))
const canStand = (x,y,z) => free(x,y,z)&&free(x,y+1,z)&&!free(x,y-1,z)&&
  !/bars|fence|wall|lantern|chain|glass_pane/.test(block(x,y-1,z))
const queue=[[0,40,-33]], seen = new Set(queue.map(p=>p.join()))
for(const [x,y,z] of queue)for(const [dx,dz] of [[1,0],[-1,0],[0,1],[0,-1]])for(const dy of [0,-1,1]){
  const q=[x+dx,y+dy,z+dz]
  if(seen.has(q.join())||!canStand(...q))continue
  if(dy>0&&!free(x,y+2,z)||dy<0&&!free(q[0],y+1,q[2]))continue
  seen.add(q.join());queue.push(q)
}
for(const p of [[-48,1,0],[17,1,0],[12,17,-12],[12,9,-12],[18,1,-9],[18,9,-9],[18,17,-9]])
  assert(seen.has(p.join()),'inaccessible '+p)
for(const p of [...books,...controls]){
  assert.match(block(...p),/barrel|lever|button/)
  assert(queue.some(q=>Math.abs(p[0]-q[0])+Math.abs(p[2]-q[2])<=1&&Math.abs(p[1]-q[1])<=1),'cannot reach '+p)
}
for(const [key,id] of world){
  const [x,y,z]=key.split(',').map(Number)
  if(y>25 || !/wall_sign|face=wall|lantern|iron_chain|gravel|_rail/.test(id))continue
  let dx=0,dz=0,dy=/hanging=true|iron_chain/.test(id)?1:-1
  if(/wall_sign|face=wall/.test(id)){
    dy=0;dx=id.includes('facing=east')?-1:id.includes('facing=west')?1:0
    dz=id.includes('facing=south')?-1:id.includes('facing=north')?1:0
  }
  assert.notEqual(block(x+dx,y+dy,z+dz),'air','unsupported '+key+' '+id)
}
console.log({min,max,maxFill,reachable:seen.size,books:books.length,controls:controls.length})

const script = f=>read("encounter/lift/"+f)
for(const transition of ["middle","upper"]){
 const source=script(transition)
  assert.match(source,/unless score #lift_safe qt = #lift_(count|teal) qt run return/)
  assert(source.indexOf("unless score #lift_safe") < source.indexOf("teleport @s"))
  assert.match(source,/if score @s qt_lift_session = #lift_id qt/)
  assert.match(source,/unless data entity @s RootVehicle/)
  assert.match(source,/if block ~ ~8 ~ minecraft:air if block ~ ~9 ~ minecraft:air/)
}
assert.match(script("balance"),/if score #lift_time qt matches 400\.\..*\/cancel/)
assert.match(script("balance"),/if score #lift_hold qt matches 40\.\..*\/upper/)
assert.match(script("register"),/unless score #v18 qt matches 1\.\. run function quiet_trace:story\/visit\/freight_lift/)
console.log("Bounded lift cohort, clear destinations, transfer timeouts and credit guard passed.")
