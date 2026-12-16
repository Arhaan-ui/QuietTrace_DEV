// Static checks for the generated live planner. This does not run Minecraft.
const assert=require('node:assert/strict'), fs=require('node:fs'), path=require('node:path');
const root=path.join(__dirname,'..'), fn=path.join(root,'data/quiet_trace/function');
const read=p=>fs.readFileSync(path.join(fn,p+'.mcfunction'),'utf8');
const layout=require('../tools/campaign-layout.json').sites;
const campaign=require('../tools/campaign-layout.json');
const cabin=layout.find(site=>site.stage===4);
const fourMarks=layout.find(site=>site.stage===5);
assert.ok(cabin&&fourMarks,'opening sites remain in campaign layout');
assert.equal(fourMarks.dx-cabin.dx,120,'Four Marks remains compactly reachable from the opening cabin');
const init=read('geography/campaign/generated/initialize');
// check_rock uses positioned ~ <Y> ~; that Y argument is absolute, so the
// planner must persist absolute floor and roof coordinates from its sample.
const undergroundMeasure=read('geography/campaign/measure_underground');
assert.match(undergroundMeasure,/scoreboard players operation #cp_floor qt = #cp_y qt[\s\S]*scoreboard players remove #cp_floor qt 60/);
assert.match(undergroundMeasure,/scoreboard players operation #cp_roof qt = #cp_y qt[\s\S]*scoreboard players remove #cp_roof qt 24[\s\S]*scoreboard players add #cp_roof qt 4/);
assert.match(read('geography/campaign/check_rock'),/positioned ~ \$\(floor\) ~/);
const offsets=[...init.matchAll(/\{x:(-?\d+),z:(-?\d+)\}/g)].map(m=>[+m[1],+m[2]]);
assert.equal(offsets.length,217);
assert.equal(new Set(offsets.map(p=>p.join(','))).size,217);
assert.ok(offsets.every(([x,z])=>Math.max(Math.abs(x),Math.abs(z))<=256));
assert.equal(layout.length,28);
assert.deepEqual(layout.map(s=>s.stage),Array.from({length:28},(_,i)=>i+4));
assert.equal(campaign.edges.length,31,'connected network with four physical loops');
assert.equal(campaign.version,4,'multi-sector route-mode layout schema');
assert.deepEqual(campaign.edges.filter(e=>e.type==='rail').map(e=>`${e.from}:${e.to}`),['31:30','30:29','29:28'],
  'only the authored final surface rail interfaces are assigned to the campaign railway');
assert.equal(campaign.edges.filter(e=>e.type==='trail').length,28,'remaining campaign edges are pedestrian links');
assert.ok(layout.some(s=>s.dx>0&&s.dz<0),'northeast sector populated');
assert.ok(layout.some(s=>s.dx>0&&s.dz>0),'southeast sector populated');
assert.ok(layout.some(s=>s.dx<0&&s.dz>0),'southwest sector populated');
assert.ok(layout.some(s=>s.dx<0&&s.dz<0),'northwest sector populated');
assert.ok(layout.every(s=>Math.hypot(s.dx,s.dz)<=1250),'campaign remains within a compact bounded footprint');
assert.ok(layout.find(s=>s.stage===4).dx<300&&Math.abs(layout.find(s=>s.stage===4).dz)<200,'opening cabin remains near spawn');
const adjacency=new Map(layout.map(s=>[s.stage,new Set()]));
for(const edge of campaign.edges) {
  assert.ok(adjacency.has(edge.from)&&adjacency.has(edge.to),'network edge references a canonical site');
  assert.notEqual(edge.from,edge.to,'network edges do not self-loop');
  adjacency.get(edge.from).add(edge.to); adjacency.get(edge.to).add(edge.from);
}
const reached=new Set([4]), queue=[4];
while(queue.length) for(const n of adjacency.get(queue.shift())) if(!reached.has(n)){reached.add(n);queue.push(n);}
assert.equal(reached.size,28,'all canonical sites are physically connected in the generated graph');
assert.equal(campaign.edges.length-layout.length+1,4,'network has four independent loops');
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
  assert.deepEqual(actual.slice(0,expected.length),expected,'builder order '+s.stage);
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
  assert.ok(firstWater>=0 && footing>firstWater,'large site rim before footing '+stage);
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
  const bridgeCheck=`execute if score #cw_allow_bridge qt matches 1${clearHeadroom} if block ~ ~-${depth} ~ minecraft:water run return run function quiet_trace:geography/campaign/walk/cell_water`;
  assert.ok(read('geography/campaign/walk/cell').includes(bridgeCheck),
    'water '+depth+' blocks below the deck is a bridge only with clear air above it');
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
assert.match(read('geography/campaign/measure_approach'),/matches -1\.\.1/,
  'candidate route approaches reject abrupt steps');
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
for(const block of ['minecraft:rose_bush','minecraft:peony','minecraft:short_grass','minecraft:tall_grass'])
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
assert.match(walkCell,/function quiet_trace:geography\/campaign\/walk\/check_support\nexecute if score #cw_support_ok qt matches 1 run scoreboard players set #cw_cell qt 1/,
  'a valid anchored footing promotes the surveyed cell to safe after bearing validation');
const walkSupport=read('geography/campaign/walk/check_support');
assert.match(walkSupport,/block ~ ~-3 ~ #quiet_trace:campaign_bearing/);
assert.match(walkSupport,/block ~ ~-4 ~ #quiet_trace:campaign_bearing/);
assert.match(walkSupport,/block ~ ~-5 ~ #quiet_trace:campaign_bearing/);
assert.match(read('geography/campaign/walk/place_at'),/setblock ~ ~-3 ~ minecraft:cobbled_deepslate/);
assert.match(read('geography/campaign/walk/place_at'),/setblock ~ ~-4 ~ minecraft:cobbled_deepslate/);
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
assert.match(read('geography/campaign/walk/finish_probe'),/#cw_span qt matches 13/);
assert.match(read('geography/campaign/walk/bridge_water'),/replace minecraft:water/);
assert.match(read('geography/campaign/walk/bridge_water'),/fill ~ ~-12 ~ ~ ~-2 ~ minecraft:stone replace minecraft:water/,
  'the added support tier fills only water and air down to the verified deeper bearing');
assert.match(read('admin/campaign_walk_plan_bridge'),/#cw_allow_bridge qt 1/);
assert.match(read('geography/campaign/generated/site/14'),/maxX:100/);
assert.match(read('geography/campaign/accept'),/save_junction_port/);
assert.match(read('geography/campaign/save_junction_port'),/branchPort/);
assert.match(read('geography/campaign/walk/select_link'),/matches 15/);
assert.match(read('geography/campaign/walk/load_endpoint'),/endpoint\.branchPort/);
assert.match(read('sites/crossroads/left_exit'),/fill ~29 ~1 ~-7 ~100 ~3 ~-5 minecraft:air/);
assert.match(read('sites/crossroads/build'),/sites\/crossroads\/left_exit/);
console.log('Rail safety guards and conditional fill limits passed.');
