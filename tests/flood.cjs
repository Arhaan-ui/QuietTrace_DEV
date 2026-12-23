// Run node tests/flood.cjs in the pack root. Simulate the authored commands, not fluid or player physics.
const fs = require('node:fs')
const assert = require('node:assert/strict')
const read = name => fs.readFileSync('data/quiet_trace/function/'+name+'.mcfunction','utf8')
const area = 'encounter/flood/'
const world = new Map(), books = [], scripts = new Map()
const get = (x,y,z)=>world.get([x,y,z].join()) || 'rock'
const id = (x,y,z)=>get(x,y,z).split(/[\[{]/)[0]
const coords = a=>a.map(v=>Number(v.slice(1)))
let largest=0
function box([x,y,z,X=x,Y=y,Z=z],action){
  const size=(Math.abs(x-X)+1)*(Math.abs(y-Y)+1)*(Math.abs(z-Z)+1)
  assert(size<=32768)
  largest=Math.max(largest,size)
  for(let i=Math.min(x,X); i<=Math.max(x,X);i++)
    for(let j=Math.min(y,Y); j<=Math.max(y,Y);j++)
      for(let k=Math.min(z,Z); k<=Math.max(z,Z);k++)
        action(i,j,k,![x,X].includes(i)&&![y,Y].includes(j)&&![z,Z].includes(k))
}
function write(cmd,offset=0) {
  const w=cmd.split(' '), n=w[0]==='fill'?7:4
  assert(['fill','setblock'].includes(w[0]),cmd)
  let count=0
  box(coords(w.slice(1,n)),(x,y,z,middle)=>{
    y+=offset
    if(w[n+1]==='replace' && w[n+2] && id(x,y,z)!==w[n+2].slice(10))return
    const state=middle && w[n+1]==='hollow'?'air':w[n].slice(10)
    if(get(x,y,z)!==state){ count++; world.set([x,y,z].join(),state) }
  })
  return count
}
function build(path,dy=0){
  for(const line of read(path).split(/\r?\n/)){
    if(!line || /^(#|execute )/.test(line))continue
    if(line.startsWith('function ')){build(line.split(':')[1]);continue}
    if(line.startsWith('item ')){books.push(coords(line.split(' ').slice(3,6)));continue}
    write(line,dy)
  }
  if(path==='sites/flood_gauge_hall/vault_shell_seams_1')
    for(const y of [3,5,7,9])assert.equal(id(0,y,0),'air',`gauge hall shell seam remains clear before vault detailing at y=${y}`)
}
build('sites/underground/entry',40)
build('sites/underground/cavern')
build('sites/flood_gauge_hall/build')
assert(largest<=8192,`unbounded Flood Gauge Hall fill: ${largest}`)
const floodBuild=read('sites/flood_gauge_hall/build').split(/\r?\n/).filter(Boolean)
const stagedCalls=floodBuild.filter(line=>/^function quiet_trace:sites\/flood_gauge_hall\/(?:vault_foundation_[01]|vault_shell_[0-4]|vault_shell_seams_[01])$/.test(line))
const expectedCalls=[
  'function quiet_trace:sites/flood_gauge_hall/vault_foundation_0',
  'function quiet_trace:sites/flood_gauge_hall/vault_foundation_1',
  ...[0,1,2,3,4].map(i=>`function quiet_trace:sites/flood_gauge_hall/vault_shell_${i}`),
  'function quiet_trace:sites/flood_gauge_hall/vault_shell_seams_0',
  'function quiet_trace:sites/flood_gauge_hall/vault_shell_seams_1'
]
assert.deepEqual(stagedCalls,expectedCalls,'foundation, shell, and seam batches run in safe order')
assert(stagedCalls.every(line=>floodBuild.indexOf(line)<floodBuild.indexOf('function quiet_trace:sites/flood_gauge_hall/vault')),
  'all bounded gauge-hall shell batches run before vault detailing')
const generatedPartsDir='geography/campaign/generated/construct_part'
const generatedShellParts=fs.readdirSync('data/quiet_trace/function/'+generatedPartsDir).sort((a,b)=>
  Number(a.match(/_(\d+)\.mcfunction$/)?.[1]||0)-Number(b.match(/_(\d+)\.mcfunction$/)?.[1]||0))
  .map(file=>[file,read(generatedPartsDir+'/'+file.replace(/\.mcfunction$/,'')).split(/\r?\n/)])
  .filter(([,lines])=>lines.some(line=>/^function quiet_trace:sites\/flood_gauge_hall\/(?:vault_foundation_[01]|vault_shell_[0-4]|vault_shell_seams_[01])$/.test(line)))
assert.deepEqual(generatedShellParts.map(([,lines])=>lines.find(line=>/^function quiet_trace:sites\/flood_gauge_hall\/(?:vault_foundation_[01]|vault_shell_[0-4]|vault_shell_seams_[01])$/.test(line))),
  stagedCalls,'each gauge-hall foundation/shell batch has its own generated construction part in order')
assert.equal(new Set(generatedShellParts.map(([file])=>file)).size,9,'gauge-hall build advances through nine dedicated campaign parts')
for(let z=-33;z<=2;z++)for(let x=-1;x<=1;x++){
  assert(get(x,6-z,z).includes('stairs[facing=north'),'tread '+[x,z])
  for(let h=1;h<=3;h++)assert.equal(id(x,6-z+h,z),'air','clearance '+[x,z,h])
}
for(let x=-48;x<=48;x++){
  if(x===18)continue
  assert(id(x,1,0).endsWith('rail') && id(x,0,0)!=='air','track '+x)
  for(let y=2;y<=3;y++)assert.equal(id(x,y,0),'air','cart '+x)
}
for(const [key,state] of world) {
  const [x,y,z]=key.split(',').map(Number)
  if(!/^(stone_button|.*wall_sign|lantern|iron_chain|.*rail\[)/.test(state))continue
  let dx=0,dz=0,dy=/hanging=true|^iron_chain/.test(state)?1:-1
  if(/wall_sign|face=wall/.test(state)){
    dy=0
    dx=state.includes('facing=east')?-1:state.includes('facing=west')?1:0
    dz=state.includes('facing=south')?-1:state.includes('facing=north')?1:0
  }
  assert(!['air','iron_bars'].includes(id(x+dx,y+dy,z+dz)),'support '+key+' '+state)
}
const pass=(...p)=>/^(air|stone_button|.*wall_sign|.*rail)$/.test(id(...p))
function walk(p){
  const q=[p], seen=new Set([p.join()])
  for(const [x,y,z] of q)for(const [dx,dz] of [[-1,0],[1,0],[0,-1],[0,1]])for(const dy of [-1,0,1]){
    const a=x+dx,b=y+dy,c=z+dz,k=[a,b,c].join()
    if(seen.has(k)||!pass(a,b,c)||!pass(a,b+1,c)||pass(a,b-1,c))continue
    if(/bars|fence|lantern|wall_sign|chain/.test(id(a,b-1,c)))continue
    if((dy===1&&!pass(x,y+2,z))||(dy===-1&&!pass(a,b+2,c)))continue
    q.push([a,b,c]); seen.add(k)
  }
  return seen
}
const places=[[-47,1,0],[0,5,3],[0,5,14]]
for(const x of [-12,12])for(const z of [-14,14])places.push([x,5,z])
for(const x of [-20,20])for(const z of [-10,10])places.push([x,5,z])
for(const p of books){assert.equal(id(...p),'barrel'); places.push([p[0],5,Math.sign(p[2])*15])}
const access=()=>{const seen=walk([0,40,-33]);for(const p of places)assert(seen.has(p.join()),'walk '+p);return seen}
const dry=access()
for(const x of [-15,0,15])for(const z of [-8,8])assert(dry.has([x,-1,z].join()),'escape '+[x,z])

// Interpret the site controller, including physical latches, wall comparisons, recorded flags and tick gaps.
let time=0, crew=1, loaded=true, credit=0, presses=new Set()
const scores={fg_epoch:1,v22:0}
const buttons={nw:'-12,6,-15',se:'12,6,15',ne:'12,6,-15',sw:'-12,6,15',key:'0,6,15'}
function matches(score,range) {
  if(score===undefined)return false
  if(!range.includes('..'))return score===Number(range)
  const [lo,hi]=range.split('..')
  return (!lo||score>=+lo)&&(!hi||score<=+hi)
}
function execute(path){
  if(path==='story/visit/flood_gauge_hall'){credit++; scores.v22=1;return}
  if(!scripts.has(path))scripts.set(path,read(path).split(/\r?\n/))
  next:for(let cmd of scripts.get(path)){
    if(!cmd||/^(#|tellraw |execute positioned )/.test(cmd))continue
    cmd=cmd.replace(/^execute /,'')
    while(/^(if|unless) /.test(cmd)){
      const m=cmd.match(/^(if|unless) (score #(\w+) qt (?:matches ([\d.]+)|= #(\w+) qt)|block (\S+ \S+ \S+) minecraft:(\S+)|blocks ((?:~[-\d]* ){9})all|loaded \S+ \S+ \S+|entity \S+|function quiet_trace:(\S+)) (.+)$/)
      assert(m,cmd)
      const [,mode,clause,key,range,other,pos,state,volume,fn,rest]=m
      let ok
      if(key)ok=range?matches(scores[key],range):scores[key]===scores[other]
      else if(pos){
        const p=coords(pos.split(' '))
        ok=id(...p)===state.split('[')[0]&&(!state.includes('powered=true')||presses.has(p.join()))
      }
      else if(volume){
        ok=true
        const [x,y,z,X,Y,Z,a,b,c]=coords(volume.trim().split(' '))
        box([x,y,z,X,Y,Z],(u,v,w)=>{if(get(u,v,w)!==get(a+u-Math.min(x,X),b+v-Math.min(y,Y),c+w-Math.min(z,Z)))ok=false})
      }
      else if(fn)ok=!!execute(fn)
      else if(clause.startsWith('loaded'))ok=loaded
      else ok=crew>0
      if(ok!==(mode==='if'))continue next
      cmd=rest
    }
    cmd=cmd.replace(/^run /,'')
    if(/^(?:return run )?tellraw |^particle |^function quiet_trace:audio\//.test(cmd))continue
    if(cmd.startsWith('return run function '))return execute(cmd.split(':')[1])
    if(cmd.startsWith('function ')){execute(cmd.split(':')[1]);continue}
    if(cmd.startsWith('return '))return +cmd.slice(7)
    if(cmd.startsWith('fill ')){write(cmd);continue}
    const op=cmd.match(/^scoreboard players (add|set|operation) #(\w+) qt (?:= #(\w+) qt|(\d+))$/)
    if(op){scores[op[2]]=op[3]?scores[op[3]]:(op[1]==='add'?scores[op[2]]||0:0)+Number(op[4]);continue}
    const store=cmd.match(/^store result score #(\w+) qt run (.+)$/)
    if(store){scores[store[1]]=store[2]==='time query gametime'?time:write(store[2]);continue}
    assert.fail(cmd)
  }
}
function tick(...keys){
  time++; presses=new Set(keys.map(key=>buttons[key])); execute(area+'tick')
}
function wait(n){while(n--)tick()}
const stage=n=>assert.equal(scores.fg_run,n,'stage at '+time)
function water(n){
  const cells=[...world].filter(([,v])=>v==='water')
  assert.equal(cells.length,n)
  for(const [k] of cells){
    const [x,y,z]=k.split(',').map(Number)
    assert(Math.abs(x)<=15&&Math.abs(z)>=6&&Math.abs(z)<=11&&y<=0&&y>=-1)
    for(const [a,b,c] of [[1,0,0],[-1,0,0],[0,0,1],[0,0,-1],[0,-1,0]])
      assert(['water','dark_prismarine'].includes(id(x+a,y+b,z+c)),'spill '+k)
  }
}
assert.equal(execute(area+'intact'),1)
tick('ne','key');stage(0)
tick('nw');wait(159);stage(1);water(0)
tick();stage(2);water(310)
crew=0;loaded=false;tick();stage(6)
crew=1;loaded=true;tick();stage(0);water(0)
tick('se','nw');wait(160);stage(3)
scores.fg_epoch++;tick();stage(0);water(0)
tick('nw');wait(161);time+=5;tick();stage(0);water(0)
world.set('4,-1,5','air')
tick('nw');wait(160);stage(0);water(0)
world.set('4,-1,5','dark_prismarine')
tick('nw');wait(2560);stage(0);water(0)
crew=5;tick('se','nw');wait(160);stage(3);wait(239)
tick();stage(4);water(682);access()
crew=2;wait(1);tick('sw','ne');stage(5);water(0)
crew=0;scores.fg_epoch++;tick();crew=1;tick();stage(5)
assert.equal(credit,0)
tick('key');tick();tick('key');assert.equal(credit,1)
assert.equal(id(18,1,0),'rail')
console.log({largest,dry:dry.size,books:books.length,ticks:time,credit})
