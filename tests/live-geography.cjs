// Static checks for the generated live planner. This does not run Minecraft.
const assert=require('node:assert/strict'), fs=require('node:fs'), path=require('node:path');
const root=path.join(__dirname,'..'), fn=path.join(root,'data/quiet_trace/function');
const read=p=>fs.readFileSync(path.join(fn,p+'.mcfunction'),'utf8');
const layout=require('../tools/campaign-layout.json').sites;
const init=read('geography/campaign/generated/initialize');
const offsets=[...init.matchAll(/\{x:(-?\d+),z:(-?\d+)\}/g)].map(m=>[+m[1],+m[2]]);
assert.equal(offsets.length,217);
assert.equal(new Set(offsets.map(p=>p.join(','))).size,217);
assert.ok(offsets.every(([x,z])=>Math.max(Math.abs(x),Math.abs(z))<=768));
assert.equal(layout.length,28);
assert.deepEqual(layout.map(s=>s.stage),Array.from({length:28},(_,i)=>i+4));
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
assert.match(walkSelect,new RegExp('#cw_from qt matches '+crossroads+' run return 0'));
assert.match(walkSelect,new RegExp('#cw_to qt matches '+crossroads+' run return 0'));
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
assert.match(read('geography/campaign/ticket'),/survey_owned append/);
for(const f of ['accept','reject','timeout','layout_changed'])
  assert.match(read('geography/campaign/'+f),/campaign\/release_all/);
assert.match(read('geography/campaign/release'),/unless data storage quiet_trace:campaign survey_owned/);
assert.match(read('geography/campaign/accept'),/#cp_y qt matches \.\.-17/);
assert.match(read('geography/campaign/accept'),/campaign\/reject/);
assert.match(read('geography/campaign/walk/clearance'),/#cw_allow_bridge qt 1[\s\S]*run function/);
assert.match(read('geography/campaign/walk/cell_water'),/~-12/);
assert.match(read('geography/campaign/walk/finish_probe'),/#cw_span qt matches 13/);
assert.match(read('geography/campaign/walk/bridge_water'),/replace minecraft:water/);
assert.match(read('admin/campaign_walk_plan_bridge'),/#cw_allow_bridge qt 1/);
console.log('Rail safety guards and conditional fill limits passed.');
