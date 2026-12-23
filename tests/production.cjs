const {model,read}=require('./geometry.cjs')
const assert=require('node:assert/strict')
for(const [tag,newTag,dir] of [['pressure_works','pressure_plant','pressure'],['freight_lift','lift_works','lift'],['flood_gauge_hall','flood_works','flood']]){
  assert(read('runtime/tick').includes('tag=qt_'+newTag+'] at @s run function quiet_trace:encounter/'+dir+'/tick'),dir)
  assert(!read('sites/interact_scan').includes('@s[tag=qt_'+tag+']'))
}
const pump=model('pump')
for (const x of [-5,5]) {
  assert.match(pump.get(x,2,-7),/^lever/)
  assert.match(pump.get(x,3,-6),/copper_bulb/)
  assert(read('story/interaction/pump').includes('~'+x+' ~3 ~-6'))
}
const halt=model('station')
for(let x=-11;x<=11;x++){
  assert.match(halt.get(x,1,0),x===0?/^detector_rail/:x<=-9?/^powered_rail/:/rail/)
  for(let y of [2,3])assert.equal(halt.get(x,y,0),'air','track headroom '+x)
}
assert.equal(halt.skipped.length,0)
assert.equal(halt.get(12,1,0),'polished_deepslate')
assert(!read('story/visit/station').includes('audio/request'))
console.log('Local scanner isolation, sluice indicators, platform clearance and single detector cue passed')

const terminus = model('last_underground_terminus')
assert.deepEqual(terminus.bounds, [[-58, -3, -23], [58, 42, 22]])
for (let x = -48; x <= 46; x++) {
  assert.match(terminus.get(x, 1, 0), /^(powered_)?rail\[/, 'Terminus track ' + x)
  for (const y of [2, 3]) assert.match(terminus.get(x, y, 0), /^(air|light\[)/, 'Terminus track headroom ' + [x, y])
}
for (const z of [-2, 2]) for (const y of [1, 2, 3])
  assert.equal(terminus.get(18, y, z), 'iron_bars', 'Terminus screen flanks the through-rail ' + [y, z])
for (let y = 1; y <= 39; y++) {
  assert.match(terminus.get(11, y, -18), /^ladder\[facing=south\]/, 'Terminus climb ' + y)
  assert.equal(terminus.get(11, y, -19), 'stone_bricks', 'Terminus ladder backing ' + y)
}
assert.match(terminus.get(11, 40, -18), /^iron_trapdoor/)
const transferPaths = terminus.reachable([12, 40, -18])
assert(transferPaths.has('48,40,0'), 'Terminus surface transfer to causeway')
const terminusPaths = terminus.reachable([-46, 1, 0])
for (const waypoint of ['-55,1,14', '54,1,-12', '-19,7,-12', '10,1,-16', '0,1,12']) {
  assert(terminusPaths.has(waypoint), 'Terminus circulation to ' + waypoint)
}
for (const [x, z] of [[-13, -9], [13, -9], [-13, 9], [13, 9]]) {
  assert.match(terminus.get(x, 2, z), /^lever\[/, 'Terminus lever ' + [x, z])
}
assert.match(terminus.get(0, 2, 14), /^stone_button\[/)
console.log('Terminus interfaces, shaft support and station circulation passed in the builder replay.')

for (const site of ["return_beacon", "relay_hamlet", "mirror_observatory", "last_survey_gate"]) {
  const build = model(site)
  for (let x=-48;x<=48;x++) {
    assert.match(build.get(x,0,0), x===18 ? /^iron_bars/ : /^rail/, site+" rail "+x)
    for(let y of [1,2]) assert.equal(build.get(x,y,0),x===18?"iron_bars":"air",site+" rail clearance "+x)
  }
}
const gateRelease = [
  {site:'return_beacon',flag:25,inputs:['beacon_nw','beacon_ne','beacon_sw','beacon_se'],button:'~0 ~1 ~20'},
  {site:'relay_hamlet',flag:26,inputs:['hamlet_house_a','hamlet_house_b','hamlet_house_c'],button:'~0 ~1 ~5'},
  {site:'mirror_observatory',flag:27,inputs:['mirror_west','mirror_east','mirror_north'],button:'~0 ~1 ~-12'},
  {site:'last_survey_gate',flag:28,inputs:['last_gate_nw','last_gate_ne','last_gate_sw','last_gate_se'],button:'~0 ~1 ~24'}
]
const scanner = read('sites/interact_scan')
for (const gate of gateRelease) {
  const interaction = read('story/interaction/'+gate.site)
  const visit = interaction.indexOf('function quiet_trace:story/visit/'+gate.site)
  const clear = interaction.indexOf('fill ~18 ~0 ~-2 ~18 ~2 ~2 minecraft:air')
  const rail = interaction.indexOf('setblock ~18 ~0 ~0 minecraft:rail[shape=east_west]')
  assert(visit >= 0 && clear > visit && rail > clear, gate.site+' release is ordered after its completion handler')
  const trigger = scanner.split(/\r?\n/).find(line => line.includes('function quiet_trace:story/interaction/'+gate.site)) || ''
  assert(trigger.includes('unless score #v'+gate.flag+' qt matches 1..'), gate.site+' release is once-only')
  assert(trigger.includes('if block '+gate.button+' minecraft:stone_button[powered=true]'), gate.site+' requires its authored button')
  for (const input of gate.inputs) assert(trigger.includes('if score #'+input+' qt matches 1'), gate.site+' requires '+input)
}
const receiver = model("last_survey_gate")
const chamber = receiver.reachable([15,1,15])
assert(chamber.has("1,-5,6"),"The court stair reaches the receiver dais")
assert(chamber.has("0,-6,15"),"The stair arrives in front of the sealed door")
assert(!chamber.has("1,-6,23"),"The upper route cannot bypass the final door")
for(const [name, datum] of [["archive",[-21,1,-3]],["last_survey_gate",[15,1,15]]]) {
 const site = model(name)
 assert(site.reachable(datum).size>300)
 for(const p of site.books) assert.match(site.get(...p),/barrel|chest|lectern/)
}
const northCut = "geography/north_cut/"
assert.match(read("tick"),/unless score #nc_state qt matches 1\.\.2 run function quiet_trace:install\/tick/)
assert.match(read(northCut+"place"),/status set value "building"/)
assert.match(read(northCut+"start"),/if score #nc_state qt matches 4 run return/)
assert.match(read(northCut+"column"),/matches \.\.47/)
assert.match(read(northCut+"survey_row"),/matches 32\.\./)
const source = read(northCut+"tickets_add")
const tickets = [...source.matchAll(/forceload query ~(-?\d+) ~(-?\d+)/g)].map(([,x,z])=>[+x,+z])
for(let a=0;a<16;a++) for(let b=0;b<16;b++) {
 const near = (x,z)=>[Math.floor((a+x)/16),Math.floor((b+z)/16)].join(",")
 const acquired = new Set(tickets.map(([x,z])=>near(x,z)))
 for(let x=-24;x<=23;x++)for(let z=-17;z<=16;z++) assert(acquired.has(near(x,z)))
}
assert.equal(tickets.length,16)
console.log("Four surface lines, sealed finale access and pilot extent at 256 chunk alignments passed.")

const fs = require("node:fs")
const list = fs.readdirSync("data/quiet_trace/function/sites",{withFileTypes:true})
for(const entry of list) {
  if(!entry.isDirectory() || !fs.existsSync("data/quiet_trace/function/sites/"+entry.name+"/build.mcfunction"))continue
  const site = model(entry.name)
  for(const p of site.books) assert.match(site.get(...p),/barrel|chest|lectern/,entry.name+" book at "+p)
}
console.log("Every authored book has a surviving container in the builder replay.")

// Each candidate must ticket every intersecting chunk at every block alignment.
const terrain = "install/terrain/"
for (const radius of [16,48,64]) {
  const rows = fs.readdirSync("data/quiet_trace/function/install/terrain")
    .filter(n=>new RegExp("^tickets_"+radius+"_row_\\d+\\.mcfunction$").test(n))
  const points = rows.flatMap(n=>[...read(terrain+n.slice(0,-11)).matchAll(/forceload query ~(-?\d+) ~(-?\d+)/g)].map(([,x,z])=>[+x,+z]))
  assert(points.length>0)
  for(let ax=0;ax<16;ax++) for(let az=0;az<16;az++) {
    const chunks = new Set(points.map(([x,z])=>Math.floor((ax+x)/16)+","+Math.floor((az+z)/16)))
    for(let x=-radius;x<radius;x++) for(let z=-radius;z<radius;z++)
      assert(chunks.has(Math.floor((ax+x)/16)+","+Math.floor((az+z)/16)), "Missing terrain ticket")
  }
  assert.match(read(terrain+"tickets_"+radius+"_remove"),/matches 1 run forceload remove/)
}
for(const id of [10,12,13,14]) {
  assert.match(read(terrain+"search_"+id),/run return run function/)
  assert.match(read(terrain+id+"_0"),/unless score #terrain_phase qt matches 2/)
}
console.log("Terrain ticket coverage and staged dispatch checks passed.")

const root = "data/quiet_trace/function"
const functions = fs.readdirSync(root,{recursive:true}).filter(p=>p.endsWith(".mcfunction"))
const ids = new Set(functions.map(name=>name.replaceAll("\\","/").slice(0,-11)))
let references=0
for (const path of functions) {
 for(const line of fs.readFileSync(root+"/"+path,"utf8").split(/\r?\n/)){
  if(line.trim().startsWith("#"))continue
  for(const [,id] of line.matchAll(/\b(?:function|schedule clear) quiet_trace:([a-z0-9_/]+)(?![\w/$-])/g)){
   assert(ids.has(id),path+" calls missing "+id)
   references++
  }
 }
}
const paths = fs.readdirSync("data",{recursive:true})
for(const p of paths.filter(p=>p.endsWith(".json"))) JSON.parse(fs.readFileSync("data/"+p,"utf8"))
console.log(ids.size+" functions, "+references+" literal call references and all JSON parsed.")
