// Simulate the final blocks including both inherited builders. No neighbour updates or client physics.
const fs = require('node:fs')
const assert = require('node:assert/strict')
const root = 'data/quiet_trace/function/'
const cache = new Map()
function read(name) {
  if (!cache.has(name)) cache.set(name, fs.readFileSync(root+name+'.mcfunction','utf8')
    .split(/\r?\n/).filter(l => l && !l.startsWith('#')))
  return cache.get(name)
}
const blocks = new Map(), books = []
let largest=0, volume=0
const low=[0,0,0], high=[0,0,0]
const coords=(v,o)=>v.map((n,i)=>Number(n.slice(1))+o[i])
const get=(...p)=>blocks.get(p.join()) ?? 'rock'
const type=(...p)=>get(...p).split(/[\[{]/)[0]
function place(line,o=[0,0,0]) {
  const t=line.split(' '), fill=t[0]==='fill'
  assert(fill || t[0]==='setblock',line)
  const from=coords(t.slice(1,4),o), to=fill?coords(t.slice(4,7),o):from
  const [a,b,c]=from.map((n,i)=>Math.min(n,to[i]))
  const [d,e,f]=from.map((n,i)=>Math.max(n,to[i]))
  const size=(d-a+1)*(e-b+1)*(f-c+1)
  assert(size<=32768,line)
  largest=Math.max(largest,size); volume+=size
  for(let i=0;i<3;i++) {
    low[i]=Math.min(low[i],from[i],to[i]); high[i]=Math.max(high[i],from[i],to[i])
  }
  const id=t[fill?7:4].replace('minecraft:','')
  for(let x=a;x<=d;x++)for(let y=b;y<=e;y++)for(let z=c;z<=f;z++) {
    const hollow=t.at(-1)==='hollow'&&x>a&&x<d&&y>b&&y<e&&z>c&&z<f
    if(fill&&t[8]==='replace'&&t[9]&&type(x,y,z)!==t[9].replace('minecraft:',''))continue
    blocks.set([x,y,z].join(),hollow?'air':id)
  }
}
function build(name,o=[0,0,0]) {
  for(const line of read(name)) {
    const t=line.split(' ')
    if(t[0]==='scoreboard'||line.startsWith('execute as '))continue
    if(line.startsWith('execute positioned ')) build(t[7].split(':')[1],coords(t.slice(2,5),o))
    else if(t[0]==='function')build(t[1].split(':')[1],o)
    else if(t[0]==='item')books.push(coords(t.slice(3,6),o))
    else if(!line.includes('summon ')&&!line.includes('return 0'))place(line,o)
  }
  if(name==='sites/pressure_works/vault_shell_seams')
    for(const y of [3,6,9,12])for(let x=-24;x<=24;x++)for(let z=-18;z<=18;z++)
      assert.equal(type(x,y,z),'air',`vault slice seam remains open before detailing at ${x},${y},${z}`)
}
build('sites/underground/entry',[0,40,0])
build('sites/underground/cavern')
build('sites/pressure_works/build')
assert(largest<=8192,`unbounded Pressure Works fill: ${largest}`)
const pressureBuild=read('sites/pressure_works/build')
const shellCalls=pressureBuild.filter(line=>/^function quiet_trace:sites\/pressure_works\/vault_shell_[0-4]$/.test(line))
assert.equal(shellCalls.length,5,'all bounded vault shell slices are called')
assert(shellCalls.every((line,index)=>pressureBuild.indexOf(line)<pressureBuild.indexOf('function quiet_trace:sites/pressure_works/vault')),
  'all vault shell slices run before vault detailing')
const generatedPartsDir='geography/campaign/generated/construct_part'
const generatedShellParts=fs.readdirSync(root+generatedPartsDir).sort((a,b)=>
  Number(a.match(/_(\d+)\.mcfunction$/)?.[1]||0)-Number(b.match(/_(\d+)\.mcfunction$/)?.[1]||0))
  .map(file=>[file,read(generatedPartsDir+'/'+file.replace(/\.mcfunction$/,''))])
  .filter(([,lines])=>lines.some(line=>/^function quiet_trace:sites\/pressure_works\/vault_shell_[0-4]$/.test(line)))
assert.deepEqual(generatedShellParts.map(([,lines])=>lines.find(line=>/^function quiet_trace:sites\/pressure_works\/vault_shell_[0-4]$/.test(line))),
  shellCalls,'each bounded shell slice has a generated campaign construction part in order')
assert.equal(new Set(generatedShellParts.map(([file])=>file)).size,5,'shell slices advance in separate campaign parts')
for(let x=-23;x<=23;x++) for(let z=-17;z<=-13;z++) {
  const pad=x>=-3&&x<=3&&z>=-17&&z<=-14
  const cue=z===-15&&[-20,-15,-4,4,15,20].includes(x)
  const threshold=z===-13&&(x<=-20||x>=20)
  const expected=pad?'lime_wool':cue?'verdant_froglight':threshold?'waxed_exposed_cut_copper':'polished_deepslate'
  assert.equal(type(x,6,z),expected,`vibration bridge deck at ${x},6,${z}`)
}
for(let z=-33;z<=6;z++)for(let x=-1;x<=1;x++) {
  assert.match(get(x,6-z,z),/stairs\[facing=north/,'descent '+[x,z])
  for(let h=1;h<=3;h++)assert.equal(type(x,6-z+h,z),'air','descent clearance '+[x,z])
}
for(let x=-48;x<=48;x++) {
  assert.match(get(x,1,0),/^rail\[shape=east_west/,'track '+x)
  for(let y=2;y<=3;y++)assert.equal(type(x,y,0),x===25?'iron_bars':'air','cart '+[x,y])
}
for(let x=-3;x<=3;x++)for(let z=-17;z<=-14;z++)assert.equal(type(x,6,z),'lime_wool')
const free=(...p)=>/^(air|rail|lever|.*sign|stone_button)$/.test(type(...p))
const canWalk=(x,y,z)=>free(x,y,z)&&free(x,y+1,z)&&!free(x,y-1,z)&&
  !/bars|fence|lantern|rock|wall$/.test(type(x,y-1,z))
function walk(start) {
  const queue=[start],seen=new Map([[start.join(),0]])
  for(const [x,y,z] of queue)for(const [dx,dz] of [[1,0],[-1,0],[0,1],[0,-1]])for(const dy of [0,1,-1]) {
    const p=[x+dx,y+dy,z+dz]
    if(seen.has(p.join())||!canWalk(...p))continue
    if(dy===1&&!free(x,y+2,z)||dy===-1&&!free(p[0],y+1,p[2]))continue
    seen.set(p.join(),1+seen.get([x,y,z].join())); queue.push(p)
  }
  return seen
}
const seen=walk([0,1,9])
for(let z=-5;z<=9;z++)for(let x of [-21,21])assert(canWalk(x,1,z),'yellow path '+[x,z])
for(let x=-23;x<=23;x++)for(let z of [-2,2])assert(canWalk(x,1,z),'platform '+[x,z])
for(const p of [[0,40,-33],[-48,1,0],[-22,7,-12],[22,7,-12],[0,7,-15],[0,1,24],[0,1,-24]])
  assert(seen.has(p.join()),'inaccessible '+p)
assert(seen.get('0,7,-15')<=80,'solo route too long')
for(const p of books)assert.equal(type(...p),'barrel')
for(const [k,v] of blocks) {
  const [x,y,z]=k.split(',').map(Number)
  if(y>39)continue
  if(/^(barrel|lever|stone_button|.*wall_sign)/.test(v))
    assert([...seen.keys()].some(q=>{
      const [a,b,c]=q.split(',').map(Number)
      return Math.abs(a-x)+Math.abs(c-z)<=1 && Math.abs(b-y)<=1
    }),'reach '+k)
  if(/^(rail|lever|stone_button|.*wall_sign|lantern|iron_chain|flower_pot)/.test(v)) {
    const wall=/wall_sign|face=wall/.test(v)
    const a=x+(wall?Number(v.includes('west'))-Number(v.includes('east')):0)
    const c=z+(wall?Number(v.includes('north'))-Number(v.includes('south')):0)
    const b=y+(wall?0:/hanging=true|iron_chain/.test(v)?1:-1)
    assert(!free(a,b,c),'missing support '+k+' '+v)
  }
}
console.log({low,high,volume,largest,books:books.length,walkable:seen.size,walkToPad:seen.get('0,7,-15')})

// Execute authored timer branches. Inputs represent overlap with the pad and powered switches.
// A missing operator, an interrupted hold or a second tick after completion must never grant credit.
const pressure=fs.readdirSync(root+'encounter/pressure').map(n=>'encounter/pressure/'+n.split('.')[0])
for(const file of pressure)for(const line of read(file))
  assert(!/\b(playsound|damage|kill|tp|schedule|stopsound|forceload)\b|audio\/play/.test(line),line)
let timer,held,credit,occupied,powered
function matches(n,r) {
  if(!r.includes('..'))return n===Number(r)
  const [a,b]=r.split('..')
  return (!a||n>=Number(a))&&(!b||n<=Number(b))
}
function run(name) {
  for(let line of read('encounter/pressure/'+name)) {
    if(line.startsWith('execute ')) {
      const i=line.indexOf(' run ')
      assert(i>0,line)
      let cond=line.slice(8,i)
      line=line.slice(i+5)
      cond=cond.replace(/(align xyz |positioned (~-?\d* ){2}~-?\d* ?)/g,'').trim()
      let ok=true
      while(cond) {
        const match=cond.match(/^(if|unless) (score @s (qt|qt_echo) matches ([\d.-]+)|entity @a\[[^\]]+\]|block (?:~-?\d* ){3}minecraft:lever\[powered=true\])/)
        assert(match,cond)
        const [,mode,expr,obj,range]=match
        const value=obj?matches(obj==='qt'?timer:held,range):expr.startsWith('block')?powered:occupied
        if(value!==(mode==='if'))ok=false
        cond=cond.slice(match[0].length).trim()
      }
      if(!ok)continue
    }
    if(line.startsWith('return ')) {if(line.startsWith('return run '))run(line.split('/').at(-1));return}
    const m=line.match(/^scoreboard players (add|remove|set) @s (qt|qt_echo) (-?\d+)$/)
    if(line==='scoreboard players operation @s qt_audio_epoch = #audio_epoch qt')continue
    if(m) {
      const [,op,obj,n]=m
      const v=op==='set'?Number(n):(obj==='qt'?timer:held)+(op==='add'?1:-1)*Number(n)
      if(obj==='qt')timer=v;else held=v
    } else if(line==='function quiet_trace:story/visit/pressure_works')credit++
    else if(line.startsWith('function quiet_trace:encounter/pressure/'))run(line.split('/').at(-1))
    else if(line.startsWith('fill ')||line.startsWith('setblock '))place(line)
    else assert(/^(title|tellraw|function quiet_trace:audio\/dispatch) /.test(line),line)
  }
}
function trial(arrive,leave=-1,trip=-1) {
  timer=held=credit=0; powered=true
  run('start')
  for(let i=1;i<=500;i++) {
    occupied=i>=arrive&&i!==leave
    powered=i!==trip
    if(timer>0)run('active')
    if(i<500)assert.equal(credit,0)
  }
  return credit
}
assert.equal(trial(501),0)
assert.equal(timer,-80)
assert.equal(trial(1,495),0)
assert.equal(trial(1,-1,490),0)
assert.equal(type(25,2,0),'iron_bars')
assert.equal(trial(461),1)
assert.equal(timer,0)
for(let z=-2;z<=2;z++)for(let y=2;y<=3;y++)assert.equal(type(25,y,z),'air')
assert(walk([0,1,9]).has('48,1,0'))
console.log('Pressure Works timer, interrupted hold, trip, retry, gate and east walk passed.')
