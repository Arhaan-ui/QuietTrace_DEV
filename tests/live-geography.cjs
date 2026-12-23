// Static checks for the generated live planner. This does not run Minecraft.
const assert=require('node:assert/strict'), fs=require('node:fs'), path=require('node:path');
const root=path.join(__dirname,'..'), fn=path.join(root,'data/quiet_trace/function');
const read=p=>fs.readFileSync(path.join(fn,p+'.mcfunction'),'utf8');
const {model}=require('./geometry.cjs');
const layout=require('../tools/campaign-layout.json').sites;
const campaign=require('../tools/campaign-layout.json');
const cabin=layout.find(site=>site.stage===4);
const fourMarks=layout.find(site=>site.stage===5);
assert.ok(cabin&&fourMarks,'opening sites remain in campaign layout');
assert.equal(fourMarks.dx-cabin.dx,120,'Four Marks remains compactly reachable from the opening cabin');
const undergroundEntry=read('sites/underground/entry');
assert.match(undergroundEntry,/setblock ~0 ~-1 ~-39 minecraft:gravel/,
  'the shared underground entry has a physical threshold at local 0,-39');
for(const site of layout.filter(s=>s.mode==='underground'&&s.stage!==27)) {
  assert.deepEqual(site.port,{dx:0,dz:-39},
    'underground route port matches the shared entry at stage '+site.stage);
  assert.deepEqual(site.access,[0,-39,-39],
    'underground access metadata has no unbuilt gap at stage '+site.stage);
  assert.match(read('geography/campaign/generated/site/'+site.stage),/samples:\[\{dx:0,dz:-39\}/,
    'the surveyed site checks its actual surface connector at stage '+site.stage);
  const entryParts=fs.readdirSync(path.join(fn,'geography/campaign/generated/prepare_part'))
    .filter(name=>name.startsWith(site.stage+'_')&&name.endsWith('.mcfunction'))
    .filter(name=>fs.readFileSync(path.join(fn,'geography/campaign/generated/prepare_part',name),'utf8')
      .includes('function quiet_trace:sites/underground/entry'));
  assert.equal(entryParts.length,1,'the actual prepare call path builds one shared entrance at stage '+site.stage);
  const prepared=fs.readdirSync(path.join(fn,'geography/campaign/generated/prepare_part'))
    .filter(name=>name.startsWith(site.stage+'_')&&name.endsWith('.mcfunction'))
    .map(name=>fs.readFileSync(path.join(fn,'geography/campaign/generated/prepare_part',name),'utf8')).join('\n');
  assert.match(prepared,/fill ~-1 ~-1 ~-39 ~1 ~-1 ~-39 minecraft:gravel/,
    'the generated three-wide approach meets the common entry threshold at stage '+site.stage);
}
assert.deepEqual(layout.find(s=>s.stage===27).port,{dx:48,dz:0},
  'Last Underground Terminus keeps its separate authored surface-transfer port');
const terminusConstructParts=fs.readdirSync(path.join(fn,'geography/campaign/generated/construct_part'))
  .filter(name=>name.startsWith('27_')&&name.endsWith('.mcfunction'))
  .map(name=>({name,index:Number(name.match(/_(\d+)\.mcfunction$/)[1]),text:fs.readFileSync(path.join(fn,'geography/campaign/generated/construct_part',name),'utf8')}))
  .sort((a,b)=>a.index-b.index);
const terminusTransferParts=terminusConstructParts.filter(part=>/sites\/last_underground_terminus\/surface_transfer/.test(part.text));
assert.equal(terminusTransferParts.length,1,'the authored surface transfer remains one generated construction batch');
assert.match(terminusTransferParts[0].text,/sites\/last_underground_terminus\/surface_transfer/,
  'the Terminus remains connected to its own east transfer instead of the shared north entry');
const terminusShellParts=terminusConstructParts.filter(part=>
  part.text.split(/\r?\n/).some(line=>/^function quiet_trace:sites\/last_underground_terminus\/(?:foundation_[0-3]|shell_lower_[0-3]|shell_middle_[0-3]|shell_upper_[01]|shell_seams)$/.test(line)));
assert.equal(terminusShellParts.length,15,'all foundation and vault stages remain in the generated constructor');
assert(terminusShellParts.every(part=>part.index<terminusTransferParts[0].index),
  'the full foundation and vault finish before the Terminus surface transfer');
const quarrySite=layout.find(site=>site.stage===8);
const quarryGeometry=model('quarry');
assert.deepEqual(quarrySite.port,{dx:0,dz:-39},
  'the intersite trail endpoint is the Quarry builder’s actual surface-access entrance');
assert.deepEqual(quarrySite.access,[0,-39,-39],
  'the machine-readable access metadata agrees with the Quarry’s route endpoint and doorway');
assert.match(read('geography/campaign/generated/site/8'),/port:\{dx:0,dz:-39\}/,
  'the datapack survey uses the same authored Quarry endpoint as the route layout');
assert.equal(quarryGeometry.get(0,39,-39),'yellow_terracotta',
  'the Quarry route connector lands on the existing marked surface-access threshold');
for(const y of [40,41,42]) assert.equal(quarryGeometry.get(0,y,-39),'air',
  'the Quarry route connector retains player headroom at local 0,'+y+',-39');
const quarrySurfaceAccessParts=fs.readdirSync(path.join(fn,'geography/campaign/generated/construct_part'))
  .filter(name=>name.startsWith('8_')&&name.endsWith('.mcfunction'))
  .map(name=>({name,index:Number(name.match(/_(\d+)\.mcfunction$/)[1]),text:fs.readFileSync(path.join(fn,'geography/campaign/generated/construct_part',name),'utf8')}))
  .filter(part=>/positioned ~ ~40 ~ run function quiet_trace:sites\/quarry\/surface_access/.test(part.text))
  .sort((a,b)=>a.index-b.index);
assert.equal(quarrySurfaceAccessParts.length,1,'the campaign stage keeps one Quarry surface-access batch');
assert.match(quarrySurfaceAccessParts[0].text,/positioned ~ ~40 ~ run function quiet_trace:sites\/quarry\/surface_access/,
  'the campaign builder creates the surveyed Quarry surface-access entrance before publishing the site');
const init=read('geography/campaign/generated/initialize');
const surfaceMeasure=read('geography/campaign/measure_surface');
const groundCheck=surfaceMeasure.indexOf('unless block ~ ~-1 ~ #quiet_trace:campaign_ground');
assert.ok(surfaceMeasure.indexOf('execute if score #cp_route_sample qt matches 1 run return run function quiet_trace:geography/campaign/measure_approach') < groundCheck,
  'route approach samples remain subject to their separate corridor validator');
assert.match(surfaceMeasure,/unless block ~ ~-1 ~ #quiet_trace:campaign_ground unless block ~ ~-1 ~ #minecraft:logs unless block ~ ~-1 ~ #minecraft:leaves run scoreboard players set #cp_reason qt 1/,
  'a tree trunk or leaves may occupy the sampled surface only because the bounded site preparation replaces them inside its footprint');
assert.match(surfaceMeasure,/unless block ~ ~-8 ~ #quiet_trace:campaign_bearing/,
  'the lower structural-bearing check remains mandatory when a tree occupies the surface sample');
assert.match(surfaceMeasure,/unless block ~ ~-16 ~ #quiet_trace:campaign_bearing/,
  'the deeper bearing check remains mandatory when a tree occupies the surface sample');
const cabinPreparation=fs.readdirSync(path.join(fn,'geography/campaign/generated/prepare_part'))
  .filter(name=>name.startsWith('4_')&&name.endsWith('.mcfunction'))
  .map(name=>fs.readFileSync(path.join(fn,'geography/campaign/generated/prepare_part',name),'utf8')).join('\n');
assert.match(cabinPreparation,/minecraft:cobbled_deepslate replace #minecraft:logs/,
  'campaign preparation replaces buried logs with an in-envelope foundation before construction');
assert.match(cabinPreparation,/minecraft:cobbled_deepslate replace #minecraft:leaves/,
  'campaign preparation replaces buried leaves with an in-envelope foundation before construction');
// check_rock uses positioned ~ <Y> ~; that Y argument is absolute, so the
// planner must persist absolute floor and roof coordinates from its sample.
const undergroundMeasure=read('geography/campaign/measure_underground');
assert.match(undergroundMeasure,/scoreboard players operation #cp_floor qt = #cp_y qt[\s\S]*scoreboard players remove #cp_floor qt 60/);
assert.match(undergroundMeasure,/scoreboard players operation #cp_roof qt = #cp_y qt[\s\S]*scoreboard players remove #cp_roof qt 24[\s\S]*scoreboard players add #cp_roof qt 4/);
assert.match(read('geography/campaign/check_rock'),/positioned ~ \$\(floor\) ~/);
const globalOffsetLine=init.match(/^data modify storage quiet_trace:campaign offsets set value (\[.*\])$/m);
const siteOffsetLine=init.match(/^data modify storage quiet_trace:campaign siteOffsets set value (\[.*\])$/m);
assert.ok(globalOffsetLine,'the opening translation has its own saved bounded offset list');
assert.ok(siteOffsetLine,'later sites use a separate compact local offset list');
const parseOffsetList=text=>[...text.matchAll(/\{x:(-?\d+),z:(-?\d+)\}/g)].map(m=>[+m[1],+m[2]]);
const offsets=parseOffsetList(globalOffsetLine[1]);
const siteOffsets=parseOffsetList(siteOffsetLine[1]);
assert.equal(offsets.length,217);
assert.equal(new Set(offsets.map(p=>p.join(','))).size,217);
assert.equal(siteOffsets.length,217);
assert.equal(new Set(siteOffsets.map(p=>p.join(','))).size,217);
const legacyOffsets=[];
for(let x=-48;x<=48;x+=16) for(let z=-48;z<=48;z+=16) legacyOffsets.push({x,z});
for(let x=-256;x<=256;x+=32) for(let z=-256;z<=256;z+=32)
  if(!legacyOffsets.some(o=>o.x===x&&o.z===z)) legacyOffsets.push({x,z});
legacyOffsets.sort((a,b)=>(a.x*a.x+a.z*a.z)-(b.x*b.x+b.z*b.z)||a.x-b.x||a.z-b.z);
assert.deepEqual(offsets.slice(0,177),legacyOffsets.slice(0,177).map(o=>[o.x,o.z]),
  'the near-anchor survey order remains stable before terrain fallback');
const fallback=offsets.slice(177);
assert.equal(fallback.length,40,'the bounded terrain fallback retains the original 217-attempt limit');
assert.ok(fallback.every(([x,z])=>Math.hypot(x,z)>=192&&Math.hypot(x,z)<=224),
  'global-translation fallback fills the compact 192–224 annulus');
assert.deepEqual(new Set(fallback.map(([x,z])=>Math.sign(x)+','+Math.sign(z))),
  new Set(['-1,-1','-1,0','-1,1','0,-1','0,1','1,-1','1,0','1,1']),
  'the compact fallback covers all compass sectors without forcing a site placement');
assert.ok(offsets.every(([x,z])=>Math.hypot(x,z)<=224));
assert.deepEqual(siteOffsets.slice(0,177),offsets.slice(0,177),
  'later sites retain the same near-anchor terrain samples');
const compactPool=[];
const compactFirst=new Set(siteOffsets.slice(0,177).map(p=>p.join(',')));
for(let x=-224;x<=224;x+=16) for(let z=-224;z<=224;z+=16) {
  const radius=Math.hypot(x,z);
  if(radius>=192&&radius<=224&&!compactFirst.has(x+','+z))
    compactPool.push({x,z,angle:(Math.atan2(z,x)+Math.PI*2)%(Math.PI*2)});
}
compactPool.sort((a,b)=>a.angle-b.angle||a.x-b.x||a.z-b.z);
const expectedCompact=[];
for(let i=0;i<40;i++) {
  const {x,z}=compactPool[Math.floor(i*compactPool.length/40)];
  expectedCompact.push([x,z]);
}
assert.deepEqual(siteOffsets.slice(177),expectedCompact,
  'site-specific fallback samples a deterministic, compass-balanced 192–224 block mid-band');
assert.deepEqual(offsets.slice(177),expectedCompact,
  'the opening translation uses the same deterministic compact candidate band');
assert.ok(siteOffsets.every(([x,z])=>Math.hypot(x,z)<=224),
  'later sites stay within the reduced campaign-local radius');
const offsetFunction=read('geography/campaign/generated/offset');
assert.match(offsetFunction,/if data storage quiet_trace:campaign work\{stage:4\} run data modify storage quiet_trace:campaign work\.offset set from storage quiet_trace:campaign offsets/);
assert.match(offsetFunction,/if data storage quiet_trace:campaign work\{stage:6\} run data modify storage quiet_trace:campaign work\.offset set from storage quiet_trace:campaign stationOffsets/,
  'North Cut Halt uses a bounded regional fallback only after its compact candidates fail');
assert.match(offsetFunction,/if data storage quiet_trace:campaign work\{stage:12\} run data modify storage quiet_trace:campaign work\.offset set from storage quiet_trace:campaign archiveOffsets/,
  'Records House uses its bounded terrain search without changing the ordinary-site radius');
assert.match(offsetFunction,/if data storage quiet_trace:campaign work\{stage:14\} run data modify storage quiet_trace:campaign work\.offset set from storage quiet_trace:campaign crossroadsOffsets/,
  'Crossroads uses its bounded nearby fallback after its compact candidates fail');
assert.match(offsetFunction,/unless data storage quiet_trace:campaign work\{stage:4\} unless data storage quiet_trace:campaign work\{stage:6\} unless data storage quiet_trace:campaign work\{stage:12\} unless data storage quiet_trace:campaign work\{stage:14\} run data modify storage quiet_trace:campaign work\.offset set from storage quiet_trace:campaign siteOffsets/);
assert.match(read('geography/campaign/select'),/scoreboard players set #cp_limit qt 217/,
  'terrain coverage expands without increasing the site-search attempt cap');
assert.match(read('geography/campaign/accept'),/if score #cp_stage qt matches 4 store result storage quiet_trace:campaign plan\.shift\.x[\s\S]*if score #cp_stage qt matches 4 store result storage quiet_trace:campaign plan\.shift\.z/,
  'the accepted opening site saves one campaign-wide offset instead of moving individual locations');
assert.match(read('geography/campaign/position_candidate'),/plan\.shift\.x[\s\S]*plan\.shift\.z[\s\S]*scoreboard players operation #cp_x qt \+= #cp_sx qt[\s\S]*scoreboard players operation #cp_z qt \+= #cp_sz qt/,
  'every later site receives the saved campaign-wide translation before its compact site-specific terrain offset');
assert.equal(layout.length,28);
assert.deepEqual(layout.map(s=>s.stage),Array.from({length:28},(_,i)=>i+4));
assert.equal(campaign.edges.length,32,'connected network with four physical loops and the authored opening approach');
assert.equal(campaign.version,8,'multi-sector route-mode layout schema with explicit opening route and per-site search metadata');
assert.deepEqual(campaign.edges.filter(e=>e.type==='rail').map(e=>`${e.from}:${e.to}`),['31:30','30:29','29:28'],
  'only the authored final surface rail interfaces are assigned to the campaign railway');
assert.equal(campaign.edges.filter(e=>e.type==='trail').length,29,'28 site-only pedestrian links plus the authored opening approach');
assert.ok(layout.some(s=>s.dx>0&&s.dz<0),'northeast sector populated');
assert.ok(layout.some(s=>s.dx>0&&s.dz>0),'southeast sector populated');
assert.ok(layout.some(s=>s.dx<0&&s.dz>0),'southwest sector populated');
assert.ok(layout.some(s=>s.dx<0&&s.dz<0),'northwest sector populated');
assert.ok(layout.every(s=>Math.hypot(s.dx,s.dz)<=1250),'campaign remains within a compact bounded footprint');
assert.ok(layout.find(s=>s.stage===4).dx<300&&Math.abs(layout.find(s=>s.stage===4).dz)<200,'opening cabin remains near spawn');
// Stage 3 is the canonical opening-route origin; it is not one of the 28
// progressive campaign sites but must connect into the full 32-link graph.
const adjacency=new Map([[3,new Set()],...layout.map(s=>[s.stage,new Set()])]);
for(const edge of campaign.edges) {
  assert.ok(adjacency.has(edge.from)&&adjacency.has(edge.to),'network edge references a canonical site');
  assert.notEqual(edge.from,edge.to,'network edges do not self-loop');
  adjacency.get(edge.from).add(edge.to); adjacency.get(edge.to).add(edge.from);
}
const reached=new Set([3]), queue=[3];
while(queue.length) for(const n of adjacency.get(queue.shift())) if(!reached.has(n)){reached.add(n);queue.push(n);}
assert.equal(reached.size,29,'the opening origin and all 28 canonical sites are connected in the generated graph');
assert.equal(campaign.edges.length-adjacency.size+1,4,'network has four independent loops');
const station=layout.find(s=>s.stage===6), listeningPlace=layout.find(s=>s.stage===13);
assert.ok(campaign.edges.some(e=>e.from===5&&e.to===6&&e.type==='trail'),
  'the previously failed Cairn-to-Station connection remains a required walk edge');
const stationPlan=read('geography/campaign/generated/site/6');
assert.match(stationPlan,/port:\{dx:-13,dz:0\}/,
  'North Cut Halt geography targets the west arrival apron beside the boarding rail');
assert.match(stationPlan,/dx:-14,dz:0,route:1\},\{dx:-15,dz:0,route:1\},\{dx:-16,dz:0,route:1\},\{dx:-17,dz:0,route:1/,
  'the first route samples leave the station port westward through the surveyed apron');
const stationPrep=fs.readFileSync(path.join(fn,'geography/campaign/generated/prepare_part/6_0.mcfunction'),'utf8');
assert.match(stationPrep,/fill ~-14 ~-6 ~0 ~-12 ~-2 ~0 minecraft:cobbled_deepslate/,
  'the pre-builder access footing is prepared under the same west landing corridor');
assert.match(stationPrep,/fill ~-14 ~0 ~0 ~-12 ~4 ~0 minecraft:air/,
  'the pre-builder access corridor receives headroom without clearing the neighboring rail or lever');
const compactCrossLink=campaign.edges.find(e=>e.from===6&&e.to===13);
assert.ok(compactCrossLink&&compactCrossLink.type==='trail','the Station connects to Listening Place through the shorter existing-port trail');
assert.equal(Math.round(Math.hypot(listeningPlace.dx-station.dx,listeningPlace.dz-station.dz)),310,
  'the replacement cross-region link is 310 blocks between its authored site anchors');
assert.equal(campaign.edges.some(e=>e.from===8&&e.to===17),false,
  'the 981-block Quarry-to-Pressure Works route is removed without removing either site');
assert.deepEqual([...adjacency.get(14)].sort((a,b)=>a-b),[13,15],'Crossroads has only its Listening Place and left-continuation links');
assert.ok(campaign.edges.some(e=>e.from===13&&e.to===14));
assert.ok(campaign.edges.some(e=>e.from===14&&e.to===15));
assert.ok(campaign.edges.some(e=>e.from===24&&e.to===31),'False Platform remains connected without assigning it a Crossroads branch or rail interface');
assert.equal(campaign.edges.some(e=>e.type==='rail'&&(e.from===24||e.to===24)),false,'False Platform has no assumed campaign rail connection');
for(const a of layout) for(const b of layout) if(a.stage<b.stage) {
  const x=a.dx+a.bounds.minX<=b.dx+b.bounds.maxX && a.dx+a.bounds.maxX>=b.dx+b.bounds.minX;
  const z=a.dz+a.bounds.minZ<=b.dz+b.bounds.maxZ && a.dz+a.bounds.maxZ>=b.dz+b.bounds.minZ;
  assert.ok(!(x&&z),'nominal site collision '+a.stage+'/'+b.stage);
}
const parsePoint=s=>[...s.matchAll(/\{dx:(-?\d+),dz:(-?\d+)\}/g)].map(m=>[+m[1],+m[2]]);
for(const s of layout) {
  const tickets=parsePoint(read('geography/campaign/generated/build_config/'+s.stage));
  assert.ok(tickets.length>0);
  // Each possible chunk alignment must cover the entire declared footprint.
  for(let ox=0;ox<16;ox++) for(let oz=0;oz<16;oz++) {
    const chunks=new Set(tickets.map(([x,z])=>Math.floor((ox+x)/16)+','+Math.floor((oz+z)/16)));
    for(let x=Math.floor((ox+s.bounds.minX)/16);x<=Math.floor((ox+s.bounds.maxX)/16);x++)
      for(let z=Math.floor((oz+s.bounds.minZ)/16);z<=Math.floor((oz+s.bounds.maxZ)/16);z++)
        assert.ok(chunks.has(x+','+z),'missing ticket '+s.stage+' '+x+','+z);
  }
  assert.match(read('geography/campaign/generated/verify/'+s.stage),new RegExp('#placed_'+s.stage+' qt 1'));
}
let fills=0;
for(let i=0;i<24;i++) {
  const text=read('geography/campaign/generated/seal/'+i);
  for(const m of text.matchAll(/^fill ~(-?\d+) ~(-?\d+) ~(-?\d+) ~(-?\d+) ~(-?\d+) ~(-?\d+)/gm)) {
    const volume=(+m[4]-m[1]+1)*(+m[5]-m[2]+1)*(+m[6]-m[3]+1);
    assert.ok(volume>0&&volume<=32768,'seal fill volume '+volume); fills++;
  }
}
const generated=path.join(fn,'geography/campaign/generated');
for(const name of fs.readdirSync(path.join(generated,'prepare_part'))) for(const line of fs.readFileSync(path.join(generated,'prepare_part',name),'utf8').split(/\r?\n/)) {
  const m=line.match(/^fill ~(-?\d+) ~(-?\d+) ~(-?\d+) ~(-?\d+) ~(-?\d+) ~(-?\d+)/);
  if(m) assert.ok((+m[4]-m[1]+1)*(+m[5]-m[2]+1)*(+m[6]-m[3]+1)<=32768,'prepare fill volume '+name);
}
const cavern=read('sites/underground/cavern').split(/\r?\n/).filter(l=>l && !l.startsWith('#'));
const parts=[];
for(let i=0;fs.existsSync(path.join(generated,'cavern_part',i+'.mcfunction'));i++) {
  const lines=read('geography/campaign/generated/cavern_part/'+i).split(/\r?\n/).filter(l=>l.startsWith('fill '));
  assert.ok(lines.length<=12); parts.push(...lines);
}
assert.deepEqual(parts,cavern,'cavern command ordering');
for(const s of layout) {
  const dispatch=read('geography/campaign/generated/construct/'+s.stage);
  const ids=[...dispatch.matchAll(/construct_part\/(\d+_\d+)/g)].map(m=>m[1]);
  const actual=ids.flatMap(id=>read('geography/campaign/generated/construct_part/'+id).split(/\r?\n/))
    .filter(l=>l && !l.startsWith('#') && !l.startsWith('scoreboard players set #cp_part_done ') && l!=='execute if score #cp_abort qt matches 1 run return 0');
  const expected=read('sites/'+s.builder+'/build').split(/\r?\n/).filter(l=>l && !l.startsWith('#'))
    .map(l=>l.replace(/run return 0$/,'run function quiet_trace:geography/campaign/build/abort'));
  const stageExtras=[];
  if(s.stage===4) stageExtras.push(
    'fill ~5 ~-1 ~-40 ~9 ~-1 ~-36 minecraft:iron_block',
    'setblock ~7 ~0 ~-38 minecraft:beacon',
    'fill ~7 ~1 ~-38 ~7 ~24 ~-38 minecraft:air');
  if(s.stage===27) stageExtras.push(
    'execute if entity @e[type=minecraft:marker,tag=qt_last_underground_terminus,distance=..2,limit=1] positioned ~ ~40 ~ run function quiet_trace:sites/underground/terminal_signal_mast');
  assert.deepEqual(actual,[...expected,...stageExtras],'builder order and generated stage extras '+s.stage);
  assert.ok(ids.length>0);
}
assert.match(read('geography/campaign/build/start'),/check_layout[\s\S]*Construction is blocked/);
assert.match(read('geography/campaign/build/prepare'),/matches \.\.23/);
console.log('Live geography static checks passed: 28 sites, 256 chunk alignments per site, '+fills+' seal fills.');
const walkSelect=read('geography/campaign/walk/select_link');
const crossroads=layout.find(s=>s.builder==='crossroads').stage;
assert.match(walkSelect,new RegExp('#cw_from qt matches '+crossroads+' unless score #cw_to qt matches 13 unless score #cw_to qt matches 15 run return 0'));
assert.match(walkSelect,new RegExp('#cw_to qt matches '+crossroads+' unless score #cw_from qt matches 13 unless score #cw_from qt matches 15 run return 0'));
assert.match(read('geography/campaign/walk/load_endpoint'),/scoreboard players remove #cw_index qt 4/);
assert.match(read('geography/campaign/walk/check_duplicate'),/walk_links\[\{from:\$\(to\),to:\$\(from\)\}\]/);
assert.match(read('admin/campaign_walk_save'),/unless score #cw_saved qt matches 1 run return 0/);
for(const s of layout.filter(s=>s.mode==='underground' && s.stage!==27)) {
  const parts=fs.readdirSync(path.join(generated,'prepare_part')).filter(n=>n.startsWith(s.stage+'_')).sort((a,b)=>parseInt(a.split('_')[1])-parseInt(b.split('_')[1]));
  const commands=parts.map(n=>fs.readFileSync(path.join(generated,'prepare_part',n),'utf8')).join('\n');
  const rim=commands.indexOf('fill ~-10 ~-12 ~-55 ~-10 ~10 ~-27 minecraft:cobbled_deepslate replace minecraft:water');
  const drain=commands.indexOf('fill ~-9 ~0 ~-54 ~9 ~10 ~-28 minecraft:air replace minecraft:water');
  assert.ok(rim>=0 && drain>rim,'water rim before drainage '+s.stage);
}
console.log('Directional junction exclusions, link archive guards and water-rim ordering passed.');


for(const s of layout.filter(s=>s.railPorts)) {
  const generatedSite=read('geography/campaign/generated/site/'+s.stage);
  assert.match(generatedSite,/railPorts:/);
  for(const p of s.railPorts) {
    assert.ok(p.dx>=s.bounds.minX && p.dx<=s.bounds.maxX && p.dz>=s.bounds.minZ && p.dz<=s.bounds.maxZ);
    assert.ok(['east','west'].includes(p.face));
  }
}
assert.deepEqual(layout.filter(s=>s.railPorts).map(s=>s.stage),[14,28,29,30,31]);
assert.ok(read('geography/campaign/save_rail_port').includes('work.result.railPorts[-1].y int 1'));
assert.match(read('geography/campaign/measure_surface'),/check_small_shore/);
console.log('Authored rail interface metadata and bounded shoreline checks passed.');

for(const name of fs.readdirSync(path.join(generated,'prepare_part'))) {
  const text=fs.readFileSync(path.join(generated,'prepare_part',name),'utf8');
  for(const m of text.matchAll(/(?:^| run )fill ~(-?\d+) ~(-?\d+) ~(-?\d+) ~(-?\d+) ~(-?\d+) ~(-?\d+)/gm)) {
    const volume=(+m[4]-m[1]+1)*(+m[5]-m[2]+1)*(+m[6]-m[3]+1);
    assert.ok(volume>0 && volume<=32768,'conditional fill limit '+name);
  }
}
assert.match(read('geography/campaign/rail/check_build'),/check_layout/);
assert.match(read('geography/campaign/rail/on_load'),/matches 4..6/);
assert.match(read('geography/campaign/rail/check_cell'),/campaign_rail_support/);
assert.ok(read('geography/campaign/rail/plan').includes('rail/check_duplicate'));
assert.match(read('admin/rail_link_plan'),/cut:0/);
assert.match(read('admin/rail_link_plan_cut'),/cut:1/);
assert.match(read('geography/campaign/rail/clear'),/#cr_cx qt > #cr_cutmin/);
assert.match(read('geography/campaign/rail/cut_column'),/replace #quiet_trace:campaign_ground/);
assert.match(read('geography/campaign/measure_surface'),/check_surface_shore/);
assert.match(read('geography/campaign/check_surface_shore'),/~-32/);
for(const stage of [28,29,30,31]) {
  const parts=fs.readdirSync(path.join(generated,'prepare_part')).filter(n=>n.startsWith(stage+'_'))
    .sort((a,b)=>parseInt(a.split('_')[1])-parseInt(b.split('_')[1]));
  const commands=parts.map(n=>fs.readFileSync(path.join(generated,'prepare_part',n),'utf8')).join('\n');
  const firstWater=commands.indexOf('~10 ~39 minecraft:cobbled_deepslate replace minecraft:water');
  const footing=commands.indexOf('~-48 ~-34 ~-35 ~-1');
  if(stage===29) {
    assert.ok(firstWater>=0 && commands.includes('~-50 ~-48 ~-24'),
      'Relay Hamlet wet rim and footing begin at the actual northern build boundary');
    assert.ok(!commands.includes('~-50 ~-48 ~-34'),
      'Relay Hamlet must not grade or reserve the unused ten-block northern strip');
  } else assert.ok(firstWater>=0 && footing>firstWater,'large site rim before footing '+stage);
}
assert.match(read('geography/campaign/rail/grade'),/#cr_invalid/);
assert.match(read('geography/campaign/rail/level_at'),/#cr_absrise/);
const {convert}=require('../tools/import-campaign-plan.cjs');
const proposal={plannerVersion:1,complete:true,worldSeed:'-9223372036854775808',
  origin:{x:0,z:0},sites:layout.map(s=>({id:s.builder,x:s.dx,z:s.dz,facing:'authored'}))};
assert.match(convert(proposal),/options.import set value/);
assert.match(convert(proposal),/stage:31,/);
assert.throws(()=>convert({...proposal,complete:false}));
assert.throws(()=>convert({...proposal,sites:[...proposal.sites.slice(0,27),proposal.sites[0]]}));
assert.throws(()=>convert({...proposal,worldSeed:'1} run bad'}));
assert.match(read('geography/campaign/start_checked'),/import\/validate/);
assert.match(read('geography/campaign/select'),/import\/position/);
assert.match(read('geography/campaign/import/load_anchor'),/plan.import.anchors/);
assert.match(read('geography/campaign/walk/request'),/walk\/check_bounds/);
assert.match(read('geography/campaign/walk/build_check'),/walk\/check_bounds/);
assert.match(read('geography/campaign/walk/request'),/generated\/walk\/check_sites/);
assert.match(read('geography/campaign/generated/walk/check_site'),/walk_check\.port/);
assert.match(read('geography/campaign/generated/walk/check_site'),/mode:"underground"/);
assert.doesNotMatch(read('geography/campaign/generated/walk/check_sites'),/^\$/m,'static route site checks do not require macro context');
assert.doesNotMatch(read('geography/campaign/walk/start'),/cw_ax qt = #cw_bx qt run return/);
assert.match(read('geography/campaign/position_candidate'),/work\.candidateOffset/);
assert.match(read('geography/campaign/position_candidate'),/plan\.shift\.x/);
assert.match(read('geography/campaign/accept'),/plan\.shift\.x/);
assert.match(read('geography/campaign/start_checked'),/shift:\{x:0,z:0\}/);
assert.match(read('geography/campaign/network/start'),/generated\/network_edges/);
assert.match(read('geography/campaign/network/dispatch'),/network\/rail\/start/);
assert.match(read('geography/campaign/network/tick'),/network\/rail\/tick/);
assert.match(read('geography/campaign/network/rail/start'),/rail\/plan with storage quiet_trace:campaign network\.rail_input/);
assert.match(read('geography/campaign/network/rail/tick'),/admin\/rail_link_build/);
assert.match(read('geography/campaign/network/rail/tick'),/admin\/rail_link_save/);
assert.match(read('admin/campaign_network_status'),/rail_link\.status/);
assert.match(read('geography/campaign/network/tick'),/admin\/campaign_walk_build/);
assert.match(read('geography/campaign/network/tick'),/admin\/campaign_walk_save/);
assert.match(read('geography/campaign/network/complete'),/campaign_network_complete/);
assert.ok(fs.existsSync(path.join(fn,'admin/campaign_network_retry.mcfunction')),
  'an explicitly invoked route retry is available after a safe pre-build rejection');
const networkRetry=read('admin/campaign_network_retry');
assert.match(networkRetry,/unless score #cp_state qt matches 4 run return 0/);
assert.match(networkRetry,/unless score #cn_state qt matches 2 run return 0/);
assert.match(networkRetry,/network\{status:"blocked_requires_inspection"\}/);
assert.match(networkRetry,/walk\{status:"rejected"\}/);
assert.doesNotMatch(networkRetry,/scoreboard players set #cn_edge qt/,
  'retry preserves the current edge cursor');
assert.doesNotMatch(networkRetry,/data remove storage quiet_trace:campaign walk_links/,
  'retry preserves already completed route links');
assert.match(networkRetry,/scoreboard players set #cw_variant qt 0/,
  'an explicit retry restarts the bounded corridor candidates after operator review');
assert.match(networkRetry,/data remove storage quiet_trace:campaign network\.terrainObstacle/,
  'an operator retry cannot reuse a terrain obstruction captured by the rejected attempt');
const routeRetryPath=path.join(fn,'geography/campaign/network/retry_rejected.mcfunction');
assert.ok(fs.existsSync(routeRetryPath),'a rejected pre-build survey has bounded automatic corridor alternatives');
const routeRetry=read('geography/campaign/network/retry_rejected');
assert.match(routeRetry,/walk\{status:"rejected"\}/);
assert.match(routeRetry,/unless score #cw_variant qt matches \.\.39 unless score #cw_variant qt matches 41\.\.49 run return 0/);
assert.match(routeRetry,/scoreboard players add #cw_variant qt 1/);
assert.match(routeRetry,/scoreboard players operation #cw_route_next qt = #cw_variant qt[\s\S]*if score #cw_route_next qt matches 0 run scoreboard players set #cw_variant qt 41/,
  'after the first direct corridor rejects, the planner tries a topology that clears the source approach before crossing');
assert.match(routeRetry,/if score #cw_route_next qt matches 41\.\.48 run scoreboard players add #cw_variant qt 1/);
assert.match(routeRetry,/if score #cw_route_next qt matches 49 run scoreboard players set #cw_variant qt 1/,
  'the terrain-evasive route candidates run before the remaining bounded corridor variants');
assert.doesNotMatch(routeRetry,/data remove storage quiet_trace:campaign walk_links/,'automatic route retry preserves completed links');
const networkBlocked=read('geography/campaign/network/blocked');
assert.match(networkBlocked,/walk\{status:"rejected"\}[\s\S]*network\/retry_rejected/);
assert.match(networkBlocked,/#cw_variant qt matches \.\.39/);
assert.match(networkBlocked,/#cw_variant qt matches 41\.\.49/);
assert.ok(fs.existsSync(path.join(fn,'geography/campaign/network/record_attempt.mcfunction')),
  'each rejected route candidate records actionable pre-build diagnostics');
assert.ok(networkBlocked.indexOf('network/record_attempt') < networkBlocked.indexOf('network/retry_rejected'),
  'route failure details are saved before retry clears candidate state');
const routeAttempt=read('geography/campaign/network/record_attempt');
for(const field of ['variant','point','siteHit','checkStage','terrainBad','delta','bridge','bridgeSpan'])
  assert.ok(routeAttempt.includes(`network.lastAttempt.${field}`),'route diagnostic records '+field);
// A terrain failure currently records its coordinates but the later candidate
// geometry does not consume them. The intended bounded recovery reuses the
// existing five final candidate slots to route around a narrowly recorded
// obstruction while retaining the ordinary sampled safety checks.
const captureTerrainPath=path.join(fn,'geography/campaign/network/capture_terrain_obstacle.mcfunction');
assert.ok(fs.existsSync(captureTerrainPath),'terrain rejection has a bounded local-obstacle capture function');
const captureTerrain=read('geography/campaign/network/capture_terrain_obstacle');
assert.match(captureTerrain,/network\.terrainObstacle\.point set from storage quiet_trace:campaign network\.lastAttempt\.point/);
for(const field of ['minX','maxX','minZ','maxZ'])
  assert.ok(captureTerrain.includes(`network.terrainObstacle.bounds.${field}`),'captured terrain detour bound '+field);
assert.match(captureTerrain,/if data storage quiet_trace:campaign network\.terrainObstacle\.bounds\.minX if data storage quiet_trace:campaign network\.terrainObstacle\.bounds\.maxX if data storage quiet_trace:campaign network\.terrainObstacle\.bounds\.minZ if data storage quiet_trace:campaign network\.terrainObstacle\.bounds\.maxZ if score #cw_obstacle_edge qt = #cn_edge qt run scoreboard players set #cw_obstacle_keep qt 1/,
  'terrain aggregation reuses only a complete envelope belonging to the current edge');
assert.match(captureTerrain,/if score #cw_old_minx qt > #cw_old_maxx qt run scoreboard players set #cw_obstacle_keep qt 0/);
assert.match(captureTerrain,/if score #cw_old_minz qt > #cw_old_maxz qt run scoreboard players set #cw_obstacle_keep qt 0/);
assert.match(captureTerrain,/execute unless score #cw_obstacle_keep qt matches 1 run data modify storage quiet_trace:campaign network\.terrainObstacle set value \{bounds:\{\},samples:0\}/,
  'a fresh edge initializes its own envelope while same-edge samples preserve prior bounds');
for(const [prior,current,direction] of [
  ['#cw_old_minx','#cw_obstacle_minx','<'],['#cw_old_maxx','#cw_obstacle_maxx','>'],
  ['#cw_old_minz','#cw_obstacle_minz','<'],['#cw_old_maxz','#cw_obstacle_maxz','>']
]) assert.ok(captureTerrain.includes(`if score ${prior} qt ${direction} ${current} qt run scoreboard players operation ${current} qt = ${prior} qt`),
  `same-edge terrain sample expands envelope ${current}`);
assert.match(captureTerrain,/scoreboard players add #cw_obstacle_samples qt 1/,
  'the accumulated terrain envelope keeps a bounded rejection count for diagnostics');
assert.match(captureTerrain,/if score #cw_obstacle_keep qt matches 1 if data storage quiet_trace:campaign network\.terrainObstacle\.samples store result score #cw_obstacle_samples qt run data get storage quiet_trace:campaign network\.terrainObstacle\.samples/,
  'an interrupted counter write is tolerated without reading a missing diagnostic field');
assert.match(routeAttempt,/if score #cw_bad qt matches 1 unless score #cp_hit qt matches 1[\s\S]*network\/capture_terrain_obstacle/,
  'only a sampled terrain rejection, not a site collision, supplies the adaptive detour point');
const adaptiveWalkStart=read('geography/campaign/walk/start');
assert.match(adaptiveWalkStart,/cw_variant qt matches 45\.\.49 if data storage quiet_trace:campaign network\.terrainObstacle\.bounds run scoreboard players set #cw_order qt 4/,
  'the existing terminal candidates select an obstacle detour only when a saved terrain rejection exists');
assert.match(adaptiveWalkStart,/network\.terrainObstacle\.bounds run data modify storage quiet_trace:campaign walk\.detour\.bounds set from storage quiet_trace:campaign network\.terrainObstacle\.bounds/);
const terrainDetour=read('geography/campaign/walk/start_detour');
assert.match(terrainDetour,/walk\.detour\.bounds\.minX/);
assert.match(terrainDetour,/walk\.detour\.bounds\.maxX/);
assert.match(terrainDetour,/walk\.detour\.bounds\.minZ/);
assert.match(terrainDetour,/walk\.detour\.bounds\.maxZ/);
assert.doesNotMatch(terrainDetour,/network\.detourSite\.bounds/,
  'a terrain detour does not overwrite or consume the independent surveyed-site blocker');
// The last bounded terrain candidate must leave the source-side X corridor
// before turning around a local obstruction. This avoids repeating the same
// water-crossing column used by the earlier detour variants. Both directions
// stay between the source egress and destination port; terrain checks remain
// in the ordinary sampler.
assert.match(terrainDetour,/cw_variant qt matches 49 if score #cw_bx qt > #cw_ax qt run scoreboard players operation #cw_detour_entry_x qt = #cw_block_maxx qt/,
  'candidate 49 can place its first turn beyond the obstruction toward an eastbound destination');
assert.match(terrainDetour,/cw_variant qt matches 49 if score #cw_bx qt > #cw_ax qt run scoreboard players operation #cw_detour_exit_x qt = #cw_detour_entry_x qt[\s\S]*cw_detour_exit_x qt 8/,
  'candidate 49 uses a second bounded waypoint beyond the first eastbound turn');
assert.match(terrainDetour,/cw_variant qt matches 49 if score #cw_bx qt < #cw_ax qt run scoreboard players operation #cw_detour_entry_x qt = #cw_block_minx qt/,
  'candidate 49 mirrors the outer bypass for a westbound destination');
assert.match(terrainDetour,/cw_variant qt matches 49 if score #cw_bx qt < #cw_ax qt run scoreboard players operation #cw_detour_exit_x qt = #cw_detour_entry_x qt[\s\S]*cw_detour_exit_x qt 8/,
  'candidate 49 keeps the mirrored waypoint bounded in the westbound direction');
assert.match(terrainDetour,/cw_variant qt matches 49 run scoreboard players operation #cw_az qt = #cw_crossz qt/,
  'candidate 49 reaches the surveyed bypass lane before crossing the water corridor');
assert.match(terrainDetour,/cw_variant qt matches 49 if score #cw_bx qt > #cw_ax qt run scoreboard players add #cw_source_exit_x qt 12/,
  'candidate 49 advances its terrain turn beyond the source-side cliff while keeping the search bounded');
assert.match(terrainDetour,/cw_variant qt matches 49 if score #cw_bx qt < #cw_ax qt run scoreboard players remove #cw_source_exit_x qt 12/,
  'candidate 49 mirrors its bounded source-egress adjustment for a westbound route');
assert.match(terrainDetour,/cw_variant qt matches 49 run scoreboard players set #cw_detour_margin qt 3/,
  'candidate 49 uses the minimum checked offset around the merged obstruction envelope');
assert.match(terrainDetour,/cw_variant qt matches 49 run scoreboard players operation #cw_crossz qt = #cw_north qt/,
  'candidate 49 selects the north side of its merged obstruction envelope');
assert.match(routeAttempt,/capture_detour with storage quiet_trace:campaign network\.detour_input/);
assert.doesNotMatch(routeAttempt,/data remove storage quiet_trace:campaign network\.terrainObstacle/,
  'a site collision preserves same-edge terrain diagnostics so the last candidate can avoid both blockers');
const detourMergePath=path.join(fn,'geography/campaign/network/prepare_detour_bounds.mcfunction');
assert.ok(fs.existsSync(detourMergePath),'the final bounded detour combines co-located terrain and site blockers');
const detourMerge=read('geography/campaign/network/prepare_detour_bounds');
for(const field of ['minX','maxX','minZ','maxZ'])
  assert.ok(detourMerge.includes(`walk.detour.bounds.${field}`),'merged route envelope writes '+field);
assert.match(adaptiveWalkStart,/cw_variant qt matches 49[\s\S]*network\/prepare_detour_bounds/,
  'candidate 49 consumes the actual preflight obstacle merge before route sampling');
const networkAdvance=read('geography/campaign/network/advance');
for(const record of ['network.terrainObstacle','network.detourSite'])
  assert.ok(networkAdvance.includes(`data remove storage quiet_trace:campaign ${record}`),'next edge clears '+record);
for(const record of ['network.terrainObstacle','network.detourSite'])
  assert.ok(networkRetry.includes(`data remove storage quiet_trace:campaign ${record}`),'retry clears '+record);
const edge2Bypass={source:399,sourceExit:419,destination:884,block:{minX:465,maxX:467,minZ:-269,maxZ:-267},sourceZ:-248,crossZ:-293,destinationZ:-268};
const edge2Site={minX:422,maxX:450,minZ:-302,maxZ:-269};
const edge2Combined={minX:Math.min(edge2Bypass.block.minX,edge2Site.minX),maxX:Math.max(edge2Bypass.block.maxX,edge2Site.maxX),minZ:Math.min(edge2Bypass.block.minZ,edge2Site.minZ),maxZ:Math.max(edge2Bypass.block.maxZ,edge2Site.maxZ)};
const edge2LateSourceExit=edge2Bypass.sourceExit+12;
const edge2NorthLane=edge2Combined.maxZ+3;
const edge2LateEntry=edge2Combined.maxX+3;
const edge2LateExit=edge2LateEntry+8;
assert.deepEqual(edge2Combined,{minX:422,maxX:467,minZ:-302,maxZ:-267},'the complete local blocker union includes the Cairn footprint and sampled terrain rejection');
assert.equal(edge2NorthLane,-264,'the checked lane clears both recorded envelopes on their north side');
assert.ok(edge2Bypass.source<edge2LateSourceExit&&edge2LateSourceExit<edge2LateEntry&&edge2LateEntry<edge2LateExit&&edge2LateExit<edge2Bypass.destination,
  'seed-314159 edge-2 fixture preserves waypoint order inside its existing bounded endpoints');
const edge2LatePath=[];
for(let x=edge2Bypass.source;x<=edge2LateSourceExit;x++)edge2LatePath.push([x,edge2Bypass.sourceZ]);
for(let z=edge2Bypass.sourceZ;z>=edge2NorthLane;z--)edge2LatePath.push([edge2LateSourceExit,z]);
for(let x=edge2LateSourceExit;x<=edge2LateEntry;x++)edge2LatePath.push([x,edge2NorthLane]);
for(let x=edge2LateEntry;x<=edge2LateExit;x++)edge2LatePath.push([x,edge2NorthLane]);
for(let z=edge2NorthLane;z>=edge2Bypass.destinationZ;z--)edge2LatePath.push([edge2LateExit,z]);
assert.ok(!edge2LatePath.some(([x,z])=>x===462&&z===-251),
  'the alternate turn does not repeat the blocked seed-314159 water cell');
assert.ok(!edge2LatePath.some(([x,z])=>x>=edge2Site.minX&&x<=edge2Site.maxX&&z>=edge2Site.minZ&&z<=edge2Site.maxZ),
  'the merged-envelope detour remains outside the unrelated stage-5 site');
assert.ok(!edge2LatePath.some(([x,z])=>x>=edge2Combined.minX&&x<=edge2Combined.maxX&&z>=edge2Combined.minZ&&z<=edge2Combined.maxZ),
  'the merged-envelope detour remains outside the sampled terrain obstruction');
assert.match(read('geography/campaign/network/advance'),/data remove storage quiet_trace:campaign network\.terrainObstacle/,
  'a terrain obstacle from one edge cannot leak into the next edge');
assert.match(read('geography/campaign/walk/tick'),/walk\/request[\s\S]*walk\/poll/,
  'adaptive detour legs continue through the ordinary sampled route validation loop');
const walkMeasure=read('geography/campaign/walk/measure');
assert.match(walkMeasure,/matches 2 unless block ~ ~-1 ~ minecraft:water run scoreboard players add #cw_y qt 1/,
  'a dry two-block rise can use a checked one-block cut/ramp transition');
assert.match(walkMeasure,/matches -2 unless block ~ ~-1 ~ minecraft:water run scoreboard players remove #cw_y qt 1/,
  'a dry two-block drop can use a checked one-block raised transition');
assert.match(walkMeasure,/matches -5\.\.-3 unless block ~ ~-1 ~ minecraft:water run scoreboard players remove #cw_y qt 1/,
  'dry three-to-five-block drops can use a one-step raised landing when footing and headroom checks pass');
assert.match(walkMeasure,/matches -3 unless block ~ ~-1 ~ minecraft:water run tp @s ~ ~2 ~/,
  'the three-block drop correction raises the probe by two blocks to limit the walking grade to one');
assert.match(walkMeasure,/matches -4 unless block ~ ~-1 ~ minecraft:water run tp @s ~ ~3 ~/,
  'a dry four-block depression may use a raised landing only when the two-block footing guard passes');
assert.match(walkMeasure,/matches -5 unless block ~ ~-1 ~ minecraft:water run tp @s ~ ~4 ~/,
  'the raised landing remains bounded to the maximum depth checked by the existing footing guard');
assert.match(walkMeasure,/if score #cw_allow_bridge qt matches 1 if score #cw_delta qt matches -5\.\.-2 if block ~ ~-1 ~ minecraft:water run scoreboard players remove #cw_y qt 1/,
  'a permitted water route can align its landing to a one-step descent before bridge support validation');
for(const depth of [2,3,4,5]){
  const clearHeadroom=Array.from({length:depth-1},(_,i)=>` if block ~ ~-${i+1} ~ #quiet_trace:campaign_air`).join('');
  const waterTest=`${clearHeadroom} if block ~ ~-${depth} ~ minecraft:water`;
  const surveyCheck=`execute if score #cw_allow_bridge qt matches 1 if score #cw_survey qt matches 1${waterTest} run return run function quiet_trace:geography/campaign/walk/check_cell_water`;
  const buildCheck=`execute if score #cw_allow_bridge qt matches 1 unless score #cw_survey qt matches 1${waterTest} run return run function quiet_trace:geography/campaign/walk/cell_water`;
  assert.ok(read('geography/campaign/walk/cell').includes(surveyCheck)&&read('geography/campaign/walk/cell').includes(buildCheck),
    'water '+depth+' blocks below the deck is checked read-only during survey and delegated to the builder-phase bridge validator otherwise');
}
const campaignAir=JSON.parse(fs.readFileSync(path.join(root,'data/quiet_trace/tags/block/campaign_air.json'),'utf8')).values;
assert.deepEqual(campaignAir,['minecraft:air','minecraft:cave_air'],
  'underwater bridge detection ignores water hidden below solid terrain');
assert.match(walkMeasure,/scoreboard players operation #cw_delta qt = #cw_y qt[\s\S]*function quiet_trace:geography\/campaign\/walk\/clearance/,
  'route grade is recomputed and clearance/support checks run after a bounded adjustment');
const walkSupportRamp=read('geography/campaign/walk/check_support');
assert.ok(walkSupportRamp.includes('execute if block ~ ~-3 ~ #quiet_trace:campaign_stabilizable unless block ~ ~-3 ~ minecraft:water if block ~ ~-4 ~ #quiet_trace:campaign_bearing run scoreboard players set #cw_support_ok qt 1'),
  'a single shallow stabilizable layer is accepted only when it rests on bearing');
assert.ok(walkSupportRamp.includes('execute if block ~ ~-3 ~ #quiet_trace:campaign_stabilizable unless block ~ ~-3 ~ minecraft:water unless block ~ ~-3 ~ minecraft:air unless block ~ ~-3 ~ minecraft:cave_air if block ~ ~-4 ~ #quiet_trace:campaign_stabilizable unless block ~ ~-4 ~ minecraft:water unless block ~ ~-4 ~ minecraft:air unless block ~ ~-4 ~ minecraft:cave_air if block ~ ~-5 ~ #quiet_trace:campaign_bearing run scoreboard players set #cw_support_ok qt 1'),
  'two shallow loose layers are accepted only above a verified bearing block');
assert.match(networkBlocked,/network\/record_attempt/);
assert.match(read('geography/campaign/network/start'),/scoreboard players set #cw_variant qt 0/);
assert.match(read('geography/campaign/network/advance'),/scoreboard players set #cw_variant qt 0/);
for(const name of ['geography/campaign/network/start','geography/campaign/network/advance','admin/campaign_network_retry'])
  assert.match(read(name),/network\.attempts set value \[\]/,'route attempts reset for a new edge/retry: '+name);
const walkStart=read('geography/campaign/walk/start');
assert.match(walkStart,/scoreboard players operation #cw_aoutz qt = #cw_as qt[\s\S]*scoreboard players operation #cw_boutz qt = #cw_bs qt/,
  'surface links derive independent outward approach points from both authored ports');
assert.match(walkStart,/scoreboard players operation #cw_aoutz qt \*= #cw_two qt[\s\S]*scoreboard players operation #cw_aoutz qt \+= #cw_az qt/);
assert.match(walkStart,/scoreboard players operation #cw_boutz qt \*= #cw_two qt[\s\S]*scoreboard players operation #cw_boutz qt \+= #cw_bz qt/,
  'destination approach follows its own port-facing direction, including reversed candidate traversal');
assert.match(walkStart,/scoreboard players operation #cw_z qt = #cw_aoutz qt/,
  'Z-first paths begin outside the source envelope');
assert.match(walkStart,/cw_variant qt matches 1/);
assert.match(walkStart,/cw_variant qt matches 2/);
assert.match(walkStart,/cw_variant qt matches 7/);
assert.match(walkStart,/cw_variant qt matches 9\.\.16/,
  'the bounded candidate set can traverse a trail from the opposite endpoint');
assert.match(walkStart,/cw_variant qt matches 17\.\.32 run scoreboard players set #cw_order qt 1/);
assert.match(walkStart,/cw_variant qt matches 41\.\.49 run scoreboard players set #cw_order qt 2/,
  'an early bend candidate can leave a difficult port corridor before traversing later terrain');
assert.match(walkStart,/cw_order qt matches 2 run return run function quiet_trace:geography\/campaign\/walk\/start_early/);
const earlyRoute=read('geography/campaign/walk/start_early');
assert.match(earlyRoute,/scoreboard players set #cw_egress qt 16/);
assert.match(earlyRoute,/scoreboard players set #cw_egress qt 24/);
assert.match(earlyRoute,/scoreboard players set #cw_egress qt 32/);
assert.match(earlyRoute,/cw_variant qt matches 41 run scoreboard players set #cw_offset qt -16/,
  'the first source-clearing detour routes around terrain on the port side before approaching the destination');
assert.match(earlyRoute,/cw_variant qt matches 42 run scoreboard players set #cw_offset qt -32/);
assert.match(earlyRoute,/cw_variant qt matches 43 run scoreboard players set #cw_offset qt -48/);
assert.match(earlyRoute,/scoreboard players operation #cw_bendz qt \*= #cw_egress qt/);
assert.match(earlyRoute,/scoreboard players operation #cw_length qt \+= #cw_dist qt/);
assert.match(walkStart,/cw_variant qt matches 35\.\.36/,
  'fine terrain-contour candidates can also traverse from the opposite endpoint');
assert.match(walkStart,/cw_variant qt matches 39\.\.40/,
  'the narrow second contour pass can also start from the opposite endpoint');
for(const [variant,offset] of [[33,-4],[34,4],[35,-4],[36,4],[37,-2],[38,2],[39,-2],[40,2]])
  assert.match(walkStart,new RegExp(`cw_variant qt matches ${variant} run scoreboard players set #cw_offset qt ${offset}`),
    'fine corridor offset '+offset+' is tested in candidate '+variant);
assert.match(walkStart,/matches 35\.\.36 run scoreboard players operation #cw_via qt = #cw_boutz qt/,
  'reverse fine-offset routes reuse the canonical outside corridor instead of entering the site bounds');
assert.match(walkStart,/matches 39\.\.40 run scoreboard players operation #cw_via qt = #cw_boutz qt/);
assert.match(read('geography/campaign/walk/start_x'),/scoreboard players operation #cw_via qt = #cw_ax qt/);
assert.match(read('geography/campaign/walk/start_x'),/scoreboard players operation #cw_z qt = #cw_aoutz qt/,
  'X-first paths leave the source structure along its authored access port before turning');
assert.match(read('geography/campaign/walk/advance'),/if score #cw_z qt = #cw_boutz qt/,
  'X-first paths terminate at the destination outward approach point');
assert.match(read('geography/campaign/walk/advance'),/if score #cw_order qt matches 2 if score #cw_leg qt matches 3 if score #cw_x qt = #cw_bx qt run return run function quiet_trace:geography\/campaign\/walk\/ready/,
  'four-leg detour candidates terminate only after the final outward approach is reached');
assert.match(read('geography/campaign/walk/start_x'),/scoreboard players operation #cw_length qt \+= #cw_dist qt/);
assert.match(read('geography/campaign/walk/advance'),/if score #cw_order qt matches 1 if score #cw_leg qt matches 0/);
assert.match(read('geography/campaign/walk/advance'),/if score #cw_order qt matches 1 if score #cw_leg qt matches 1/);
assert.match(walkStart,/cw_ax qt run data get storage quiet_trace:campaign walk\.b\.x/);
assert.match(walkStart,/cw_bx qt run data get storage quiet_trace:campaign walk\.a\.x/);
assert.match(walkStart,/scoreboard players operation #cw_via qt \+= #cw_offset qt/);
const campaignMeasure=read('geography/campaign/measure');
assert.match(campaignMeasure,/work\.port\.surfaceY/,
  'the planner captures sampled terrain height at each authored route port');
assert.match(campaignMeasure,/work\.samples\[0\]\.route/,
  'route sample detection uses a valid indexed NBT path');
assert.doesNotMatch(campaignMeasure,/samples\[0\]\{route:1\}/,
  'list element compounds are not filtered with invalid NBT path syntax');
assert.match(read('geography/campaign/accept'),/result\.port\.y set from storage quiet_trace:campaign work\.port\.surfaceY/,
  'saved route ports use their sampled local surface height');
const geographyGenerator=fs.readFileSync(path.join(root,'tools/generate-live-geography.cjs'),'utf8');
assert.match(geographyGenerator,/step<=4/,
  'surface candidates include four bounded approach samples beyond each trail port');
assert.ok(geographyGenerator.indexOf('samples.push(port);') < geographyGenerator.indexOf('for(const x of [...new Set([bounds.minX'),
  'route-access rejection runs before the broader structure terrain survey');
assert.match(read('geography/campaign/measure_surface'),/measure_approach/);
const measureApproach=read('geography/campaign/measure_approach');
assert.match(campaignMeasure,/function quiet_trace:geography\/campaign\/measure_surface/,
  'the real heightmap survey dispatches sampled route cells into the surface acceptance path');
assert.match(read('geography/campaign/tick'),/matches 2 run function quiet_trace:geography\/campaign\/request[\s\S]*matches 3 run function quiet_trace:geography\/campaign\/poll/);
assert.match(read('geography/campaign/poll'),/measure[\s\S]*if score #cp_measured qt matches 1 run return run function quiet_trace:geography\/campaign\/finish_probe/,
  'survey ticks process a route sample and send its measured result through the canonical candidate rejection path');
assert.match(read('geography/campaign/finish_probe'),/if score #cp_bad qt matches 1 run return run function quiet_trace:geography\/campaign\/reject/,
  'an inaccessible route sample rejects its current bounded site candidate before acceptance');
assert.match(measureApproach,/matches -1\.\.1/,
  'candidate route approaches reject abrupt steps');
assert.match(measureApproach,/scoreboard players set #cw_survey qt 1[\s\S]*scoreboard players set #cw_allow_bridge qt 1[\s\S]*function quiet_trace:geography\/campaign\/walk\/cell[\s\S]*scoreboard players set #cw_bridge qt 0[\s\S]*scoreboard players set #cw_allow_bridge qt 0[\s\S]*scoreboard players set #cw_survey qt 0[\s\S]*if score #cw_cell qt matches 0 if score #cp_reason qt matches 0 run scoreboard players set #cp_reason qt 7[\s\S]*if score #cp_reason qt matches 6\.\.7 run scoreboard players set #cp_bad qt 1/,
  'site survey enables only the read-only bridge feasibility path, clears its flags, and rejects inaccessible approach cells');
const rejectStats=read('geography/campaign/stats/reject');
assert.match(rejectStats,/unless score #cp_reason qt matches 0\.\.7 run scoreboard players set #cp_reason qt 0[\s\S]*if score #cp_reason qt matches 6 run scoreboard players add #cp_fail6 qt 1[\s\S]*if score #cp_reason qt matches 7 run scoreboard players add #cp_fail7 qt 1/,
  'route grade and route-cell failures retain distinct counters instead of being mislabeled as site overlap');
assert.match(read('geography/campaign/stats/reset'),/scoreboard players set #cp_fail6 qt 0[\s\S]*scoreboard players set #cp_fail7 qt 0/,
  'route-specific rejection counters reset for each deterministic site survey');
assert.match(read('geography/campaign/stats/record'),/plan\.search\[-1\]\.approachGrade[\s\S]*#cp_fail6[\s\S]*plan\.search\[-1\]\.approachCell[\s\S]*#cp_fail7/,
  'saved candidate diagnostics persist route grade and walk-cell failures separately');
const campaignStatus=read('admin/campaign_status');
assert.match(campaignStatus,/execute if data storage quiet_trace:campaign plan\.search\[-1\] run tellraw @s[\s\S]*plan\.search\[-1\]\.approachGrade[\s\S]*plan\.search\[-1\]\.approachCell/,
  'the operator status command displays the separated route-approach totals without requiring a raw storage lookup');
assert.doesNotMatch(measureApproach,/\b(setblock|fill)\b/,
  'site approach screening remains a read-only terrain survey');
assert.match(read('geography/campaign/walk/cell'),/unless block ~ ~1 ~ minecraft:air unless block ~ ~1 ~ #quiet_trace:campaign_clearable[\s\S]*unless block ~ ~3 ~ minecraft:air unless block ~ ~3 ~ #quiet_trace:campaign_clearable/,
  'the reused route cell guard rejects solid obstruction through its full three-block clearance');
const roofCoverPath=path.join(root,'data/quiet_trace/tags/block/campaign_roof_cover.json');
assert.ok(fs.existsSync(roofCoverPath),'underground roof clearance recognizes safe natural cover');
const roofCover=JSON.parse(fs.readFileSync(roofCoverPath,'utf8')).values;
for(const block of ['minecraft:grass_block','minecraft:podzol','minecraft:mycelium','minecraft:snow_block','minecraft:sand','minecraft:gravel'])
  assert.ok(roofCover.includes(block),'roof buffer allows natural overburden '+block);
assert.match(read('geography/campaign/check_rock'),/roof_high[\s\S]*campaign_roof_cover/,
  'roof buffer permits only the named natural strata');
assert.match(read('geography/campaign/check_rock'),/positioned ~ \$\(roof_low\) ~[^\n]*campaign_roof_cover/,
  'safe natural strata at the authored roof plane do not falsely reject an underground site');
const campaignAccept=read('geography/campaign/accept');
assert.match(campaignAccept,/work\{mode:"underground"\}[\s\S]*work\.port\.surfaceY/,
  'underground access ports retain their terrain-sampled surface height');
assert.doesNotMatch(campaignAccept,/execute if data storage quiet_trace:campaign work\.port\.surfaceY run data modify storage quiet_trace:campaign work\.result\.port\.y/,
  'surface route ports use the constructed site datum after grading');
const clearablePath=path.join(root,'data/quiet_trace/tags/block/campaign_clearable.json');
assert.ok(fs.existsSync(clearablePath),'the trail has a narrow whitelist for removable natural growth');
const routeClearable=JSON.parse(fs.readFileSync(clearablePath,'utf8')).values;
for(const block of ['minecraft:rose_bush','minecraft:peony','minecraft:short_grass','minecraft:tall_grass','minecraft:leaf_litter'])
  assert.ok(routeClearable.includes(block),'route may clear naturally generated '+block);
assert.ok(routeClearable.includes('minecraft:bush'),
  'route may clear the replaceable bush block generated on natural terrain');
assert.ok(routeClearable.includes('#minecraft:leaves'),
  'a surveyed trail may clear overhead foliage while still protecting trunks and built blocks');
for(const block of ['minecraft:air','minecraft:water','minecraft:stone','minecraft:oak_log','minecraft:oak_planks'])
  assert.ok(!routeClearable.includes(block),'route clearable list excludes '+block);
const walkCell=read('geography/campaign/walk/cell');
assert.match(walkCell,/walk\/check_support/,
  'a trail cell may use a short anchored footing when shallow natural gaps interrupt bearing');
assert.match(walkCell,/unless block ~ ~-2 ~ #quiet_trace:campaign_clearable run scoreboard players set #cw_cell qt 0[\s\S]*if block ~ ~-2 ~ #quiet_trace:campaign_clearable unless block ~ ~-3 ~ #quiet_trace:campaign_bearing run scoreboard players set #cw_cell qt 0/,
  'clearable material under the trail is accepted only when its replacement footing lands on bearing');
assert.match(walkCell,/function quiet_trace:geography\/campaign\/walk\/check_support\nexecute if score #cw_support_ok qt matches 1 run scoreboard players set #cw_cell qt 1/,
  'a valid anchored footing promotes the surveyed cell to safe after bearing validation');
const walkSupport=read('geography/campaign/walk/check_support');
assert.match(walkSupport,/block ~ ~-3 ~ #quiet_trace:campaign_bearing/);
assert.match(walkSupport,/block ~ ~-4 ~ #quiet_trace:campaign_bearing/);
assert.match(walkSupport,/block ~ ~-5 ~ #quiet_trace:campaign_bearing/);
assert.match(read('geography/campaign/walk/place_at'),/setblock ~ ~-3 ~ minecraft:cobbled_deepslate/);
assert.match(read('geography/campaign/walk/place_at'),/setblock ~ ~-4 ~ minecraft:cobbled_deepslate/);
assert.match(read('geography/campaign/walk/place_at'),/if block ~ ~-2 ~ #quiet_trace:campaign_clearable run setblock ~ ~-2 ~ minecraft:cobbled_deepslate/,
  'the trail builder replaces only whitelisted growth where terrain validation permits a bearing-backed support');
assert.match(read('geography/campaign/network/conflict/scan_walk_supports'),/if block ~ ~-2 ~ #quiet_trace:campaign_clearable if block ~ ~-3 ~ #quiet_trace:campaign_bearing run function quiet_trace:geography\/campaign\/network\/conflict\/stage_walk_support/,
  'preflight reserves the exact clearable support cell that the trail builder will replace');
const bearingBlocks=JSON.parse(fs.readFileSync(path.join(root,'data/quiet_trace/tags/block/campaign_bearing.json'),'utf8')).values;
const stabilizableBlocks=JSON.parse(fs.readFileSync(path.join(root,'data/quiet_trace/tags/block/campaign_stabilizable.json'),'utf8')).values;
assert.ok(bearingBlocks.includes('minecraft:grass_block'),
  'natural grass-block terrain can anchor a trail support without loosening water or headroom checks');
assert.ok(bearingBlocks.includes('minecraft:packed_ice'),
  'stable packed ice can anchor a surveyed footing beneath an otherwise valid site or route');
assert.ok(!bearingBlocks.includes('minecraft:leaf_litter'),
  'thin leaf litter is removable cover, never a structural support');
const groundBlocks=JSON.parse(fs.readFileSync(path.join(root,'data/quiet_trace/tags/block/campaign_ground.json'),'utf8')).values;
assert.ok(groundBlocks.includes('minecraft:packed_ice'),
  'packed-ice surfaces are treated as walkable solid terrain without allowing water or ordinary ice');
assert.ok(groundBlocks.includes('minecraft:muddy_mangrove_roots'),
  'solid muddy-mangrove-root surfaces are eligible terrain when independent bearing checks pass');
assert.ok(!groundBlocks.includes('minecraft:leaf_litter'),
  'leaf litter cannot masquerade as natural ground beneath a path or structure');
assert.ok(!bearingBlocks.includes('minecraft:muddy_mangrove_roots'),
  'muddy mangrove roots alone never satisfy the planner’s deeper bearing requirement');
assert.ok(stabilizableBlocks.includes('minecraft:mud'),
  'a compact mud cap can be traversed only through the existing shallow-layer support check');
assert.ok(!bearingBlocks.includes('minecraft:mud'),
  'mud remains non-bearing and cannot satisfy the required natural anchor by itself');
const surfaceShoreCheck=read('geography/campaign/check_surface_shore');
assert.match(surfaceShoreCheck,/if block ~ ~-8 ~ #quiet_trace:campaign_bearing if block ~ ~-16 ~ #quiet_trace:campaign_bearing run return 0/,
  'a root-covered site still needs independent natural bearing at depth');
assert.match(surfaceShoreCheck,/unless block ~ ~-32 ~ #quiet_trace:campaign_bearing run scoreboard players set #cp_reason qt 2/,
  'a shallow root-covered site still fails closed when deeper support is absent');
for(const offset of ['~ ~ ~','~ ~1 ~','~ ~2 ~','~ ~3 ~'])
  assert.ok(walkCell.includes(`unless block ${offset} #quiet_trace:campaign_clearable`),
    'clearable growth is accepted in every tested headroom block '+offset);
const walkClearance=read('geography/campaign/walk/clearance');
assert.match(walkClearance,/function quiet_trace:geography\/campaign\/walk\/cell/,
  'terrain validation follows the actual one-block hiking-trail centerline');
assert.equal([...walkClearance.matchAll(/function quiet_trace:geography\/campaign\/walk\/cell/g)].length,1,
  'survey avoids widening the trail envelope into adjacent existing structures');
assert.match(read('geography/campaign/walk/place_at'),/fill ~ ~ ~ ~ ~3 ~ minecraft:air replace #quiet_trace:campaign_clearable/,
  'construction clears only whitelisted natural growth within the one-block trail');
assert.match(read('install/begin'),/install\/native\/start/);
assert.match(read('install/tick'),/install\/native\/tick/);
assert.match(read('install/native/finish'),/network\{status:"complete"\}/);
assert.match(read('install/native/tick'),/campaign\/build\/next/);
assert.match(read('geography/campaign/complete'),/cp_install qt matches 1/);
assert.match(read('geography/campaign/build/sites_done'),/campaign\/network\/start/);
assert.match(read('tick'),/geography\/campaign\/network\/tick/);
assert.match(read('sites/crossroads/left_exit'),/minecraft:ladder\[facing=west\]/);
assert.match(read('geography/campaign/save_junction_port'),/add #cp_portx qt 99/);
assert.match(read('geography/campaign/ticket'),/survey_owned append/);
for(const f of ['accept','reject','timeout','layout_changed'])
  assert.match(read('geography/campaign/'+f),/campaign\/release_all/);
assert.match(read('geography/campaign/release'),/unless data storage quiet_trace:campaign survey_owned/);
assert.match(read('geography/campaign/accept'),/#cp_y qt matches \.\.-17/);
assert.match(read('geography/campaign/accept'),/campaign\/reject/);
assert.match(read('geography/campaign/walk/clearance'),/#cw_allow_bridge qt 1[\s\S]*function quiet_trace:geography\/campaign\/walk\/cell/);
assert.match(read('geography/campaign/walk/cell_water'),/~-12/);
assert.match(read('geography/campaign/walk/cell_water'),/unless block ~ ~-13 ~ #quiet_trace:campaign_bearing/,
  'water bridge footings reach one bounded block deeper when the local seabed requires it');
assert.match(read('geography/campaign/walk/cell_water'),/unless block ~ ~-12 ~ #quiet_trace:campaign_stabilizable/,
  'the added foundation depth remains screened for safe air/water/soil strata');
assert.doesNotMatch(read('geography/campaign/walk/cell_water'),/\b(?:fill|setblock|clone)\b/,
  'water bridge candidate validation remains read-only during route preflight');
assert.match(read('geography/campaign/walk/finish_probe'),/#cw_span qt matches 13/);
assert.match(read('geography/campaign/walk/bridge_water'),/replace minecraft:water/);
assert.match(read('geography/campaign/walk/bridge_water'),/fill ~ ~-12 ~ ~ ~-2 ~ minecraft:stone replace minecraft:water/,
  'the added support tier fills only water and air down to the verified deeper bearing');
assert.match(read('geography/campaign/walk/bridge_place'),/function quiet_trace:geography\/campaign\/walk\/bridge_at/);
assert.match(read('geography/campaign/walk/place'),/walk\.point\{bridge:1\}[\s\S]*bridge_place/,
  'the water bridge writer is reachable from the route construction phase only');
assert.match(read('admin/campaign_walk_plan_bridge'),/#cw_allow_bridge qt 1/);
assert.match(read('geography/campaign/generated/site/14'),/maxX:100/);
assert.match(read('geography/campaign/accept'),/save_junction_port/);
assert.match(read('geography/campaign/save_junction_port'),/branchPort/);
assert.match(read('geography/campaign/walk/select_link'),/matches 15/);
assert.match(read('geography/campaign/walk/load_endpoint'),/endpoint\.branchPort/);
assert.match(read('sites/crossroads/left_exit'),/fill ~29 ~1 ~-7 ~100 ~3 ~-5 minecraft:air/);
assert.match(read('sites/crossroads/build'),/sites\/crossroads\/left_exit/);
// Route connector attachment is derived from the actual selected endpoint port,
// not from assuming the first/last path sample equals the port coordinate.
assert.match(read('geography/campaign/walk/start'),/walk\.a set from storage quiet_trace:campaign walk_input\.a\.port[\s\S]*walk\.b set from storage quiet_trace:campaign walk_input\.b\.port[\s\S]*prepare_walk_connectors/);
assert.match(read('geography/campaign/network/conflict/prepare_walk_connectors'),/walk\.from[\s\S]*matches 4\.\.31[\s\S]*walk\.to[\s\S]*matches 4\.\.31[\s\S]*prepare_site_connector/,
  'all 28 campaign site stages are connector-checked');
const connectorLookup=read('geography/campaign/network/conflict/prepare_site_connector');
const connectorCalc=read('geography/campaign/network/conflict/prepare_site_connector_finish');
const connectorWriter=read('geography/campaign/network/conflict/write_site_connector');
assert.match(connectorLookup,/connectorPrep\.siteX[\s\S]*plan\.sites\[\$\(index\)\]\.x[\s\S]*connectorPrep\.siteZ[\s\S]*plan\.sites\[\$\(index\)\]\.z/,
  'the storage macro only fetches site coordinates using the indexed plan entry');
for(const macro of [connectorLookup,connectorWriter])
  assert.ok(macro.split(/\r?\n/).every(line=>!line.trim()||line.trim().startsWith('#')||(line.trim().startsWith('$')&&line.includes('$('))),
    'storage-macro commands contain actual variables and avoid Minecraft’s no-variables macro error');
assert.match(connectorCalc,/connectorPrep\.siteX[\s\S]*connectorPrep\.siteZ[\s\S]*connectorPrep\.port\.x[\s\S]*connectorPrep\.port\.z[\s\S]*prepare_absx qt >= #cn_prepare_absz[\s\S]*prepare_step qt 2[\s\S]*write_site_connector/,
  'the normal helper derives the exact step-2 route stub from the actual site origin and selected port');
assert.match(connectorCalc,/connectorPrep\.port\.y[\s\S]*scoreboard players add #cn_prepare_y qt 1[\s\S]*connectorPrep\.approach\.y/,
  'the route feet anchor is saved at the exact one-block elevation above the builder port floor');
assert.match(connectorWriter,/walk\.connectors\[\$\(slot\)\]\.id[\s\S]*walk\.connectors\[\$\(slot\)\]\.port[\s\S]*walk\.connectors\[\$\(slot\)\]\.approach/,
  'the storage macro writes connector metadata only to the exact selected slot');
assert.match(read('geography/campaign/network/conflict/prepare_walk_connectors'),/prepare_site_connector with storage[\s\S]*prepare_site_connector_finish[\s\S]*walk\.to[\s\S]*prepare_site_connector with storage[\s\S]*prepare_site_connector_finish/,
  'both route endpoints flow through lookup, calculation, and indexed connector writing');
assert.match(read('geography/campaign/network/conflict/tag_walk_connector'),/walk\.connectors\[\$\(slot\)\]\.approach\{x:\$\(x\),z:\$\(z\)\}[\s\S]*connectorId set from[\s\S]*connectorX set from[\s\S]*connectorY set from[\s\S]*connectorZ set from/,
  'only exact connector coordinates receive the site ID and selected port coordinates');
const connectorMeasure=read('geography/campaign/walk/measure_at');
assert.match(connectorMeasure,/walk\.connectors\[0\]\.approach\{x:\$\(x\),z:\$\(z\)\}[\s\S]*walk\.connectors\[1\]\.approach\{x:\$\(x\),z:\$\(z\)\}[\s\S]*measure_connector[\s\S]*measure_ground/,
  'terrain sampling dispatches only the exact endpoint cells to the connector-height probe');
assert.match(read('geography/campaign/walk/measure_connector'),/positioned \$\(x\) \$\(y\) \$\(z\).*summon minecraft:marker.*walk\/measure/,
  'the connector probe uses the recorded builder-port elevation and still enters the normal terrain checks');
assert.match(read('geography/campaign/walk/measure_ground'),/positioned over motion_blocking_no_leaves.*walk\/measure/,
  'non-connector route samples continue to follow natural terrain');
assert.match(read('geography/campaign/network/conflict/scan_walk_tick'),/tag_walk_connector with storage quiet_trace:campaign network\.connectorTag[\s\S]*connectorTag\.slot set value 1[\s\S]*tag_walk_connector[\s\S]*align_walk_connector[\s\S]*check_pedestrian[\s\S]*connector_matches qt matches 2/,
  'the actual preflight scan tags and compares every path sample, rejecting ambiguous endpoint matches');
assert.match(read('geography/campaign/network/preflight_walk_commit'),/walk\.connectors\[0\]\.approach[\s\S]*walk\.connectors\[1\]\.approach[\s\S]*capture_connector[\s\S]*plannedEdges append/);
assert.doesNotMatch(read('geography/campaign/network/preflight_walk_commit'),/connectorEndpoints|path\[2\]|path\[-3\]/,
  'connector capture no longer assumes sparse path indices identify the site entrance');
assert.match(read('geography/campaign/network/conflict/missing_connector'),/walk_from qt matches 4\.\.31[\s\S]*walk_to qt matches 4\.\.31/,
  'missing connectors fail closed for all 28 site stages, including stages 29 to 31');
assert.match(read('geography/campaign/network/preflight_complete'),/plannedEdges\[31\][\s\S]*plannedEdges\[30\][\s\S]*conflictValidation set value "clear"/,
  'installation construction remains behind the complete 32-link or site-only 31-link preflight gate');
const exhaustedSurvey=read('geography/campaign/exhausted');
const exhaustedStats=exhaustedSurvey.indexOf('function quiet_trace:geography/campaign/stats/record');
const failedCandidate=exhaustedSurvey.indexOf('plan.failedCandidate set from storage quiet_trace:campaign work.result');
assert.ok(exhaustedStats>=0&&failedCandidate>exhaustedStats,
  'an exhausted live survey persists the last rejected site candidate after its rejection summary is recorded');
assert.match(exhaustedSurvey,/plan\.failedCandidate\.offset set from storage quiet_trace:campaign work\.candidateOffset[\s\S]*plan\.failedCandidate\.rejections set from storage quiet_trace:campaign plan\.search\[-1\]/,
  'the saved failed candidate includes its deterministic offset and per-reason rejection totals');
console.log('Rail safety guards and conditional fill limits passed.');
