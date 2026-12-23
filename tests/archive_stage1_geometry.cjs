const assert=require('node:assert/strict');
const fs=require('node:fs');
const {model}=require('./geometry.cjs');
const a=model('archive');
const wing=fs.readFileSync('data/quiet_trace/function/sites/archive/processing_wing.mcfunction','utf8');
for(const line of wing.split(/\r?\n/)) {
  const m=line.match(/^fill ~(-?\d+) ~(-?\d+) ~(-?\d+) ~(-?\d+) ~(-?\d+) ~(-?\d+) minecraft:cobbled_deepslate replace minecraft:air$/);
  if(!m)continue;
  const [x1,y1,z1,x2,y2,z2]=m.slice(1).map(Number);
  assert.ok(x2<8||x1>10||y2< -12||y1> -8||z2< -10||z1>2,
    'the wing foundation must not fill the existing vault interior');
}
// The model does not replay exhibit functions; inspect that later write separately.
const exhibit=fs.readFileSync('data/quiet_trace/function/exhibit/archive_build.mcfunction','utf8');
assert.match(exhibit,/setblock ~-34 ~3 ~3 minecraft:waxed_weathered_cut_copper/);
assert.equal(a.get(-33,2,3),'air','the conservation lectern is clear of the timed signal fitting');
assert.match(a.get(-33,2,4),/^lectern\[facing=east/);
assert.equal(a.get(-33,3,4),'air','the conservation lectern has clear air above it');
assert.equal(a.get(-34,2,4),'air','its west-side reading position is clear');
assert.equal(a.get(-34,3,4),'air','the conservation reader has headroom beside the timed signal fitting');
assert.match(a.get(27,3,-9),/^dark_oak_stairs\[facing=north/);
assert.equal(a.get(27,4,-9),'air','the top tread has headroom through the gallery floor');
assert.equal(a.get(27,4,-10),'polished_andesite','the stair arrives at a supported landing');
for(let x=10;x<=26;x++)assert.match(a.get(x,5,-9),/^dark_oak_fence/,'the gallery edge is guarded up to the stair');
assert.match(a.get(28,5,-9),/^dark_oak_fence/,'the other side of the stair opening is guarded');
assert.equal(a.get(27,5,-9),'air','the stair opening remains clear');
assert.match(a.get(13,2,-13),/^lectern\[facing=south/,'the receiving lectern sits at working height');
assert.equal(a.get(13,3,-13),'air','the receiving lectern has space above it');
assert.equal(a.get(13,1,-12),'air','the receiving desk has a standing position');
assert.equal(a.get(13,2,-12),'air','the receiving desk standing position has headroom');
assert.match(a.get(13,5,-13),/^spruce_slab\[type=top/);
assert.match(a.get(13,6,-13),/^lantern\[hanging=false/);
for(const x of [10,17,24]) {
  assert.match(a.get(x,7,-8),/^lantern\[hanging=true/);
  assert.match(a.get(x,8,-8),/^stripped_spruce_log\[axis=z/,'each pendant has a final beam above it');
}
for(const x of [10,17,24,28]) {
  assert.match(a.get(x,14,-16),/^spruce_log\[axis=y/,'each upper truss bears on a timber post');
  assert.match(a.get(x,9,-16),/^spruce_log\[axis=y/,'each post continues to the masonry below');
  assert.match(a.get(x,15,-15),/^stripped_spruce_log\[axis=z/);
}
assert.match(a.get(13,12,-16),/^glass_pane/,'the sorting hall has a high daylight opening centered in its bay');
assert.match(a.get(13,2,-16),/^glass_pane/,'the lower sorting window follows the upper bay rhythm');
assert.match(a.get(20,6,1),/^glass_pane/,'the gallery receives daylight through its own framed bay');
for(const y of [2,6,12])assert.equal(a.get(26,y,-16),'spruce_planks','the third sorting window stays closed on every level');
assert.match(a.get(17,6,-16),/^stripped_spruce_log/,'bearing posts remain continuous after stray panes are removed');
assert.match(a.get(19,12,-16),/^stripped_spruce_log/,'clerestory panes have a centered timber jamb');
assert.equal(a.get(15,16,-8),'air','the pitched roof is open to the hall below');
assert.equal(a.get(15,24,-8),'deepslate_tiles','the pitched roof caps the hall at its ridge');
for(const x of [10,17]) {
  for(let step=1;step<=7;step++) {
    const y=15+step, north=-16+step, south=1-step;
    for(const z of [north,north+1,south-1,south])
      assert.match(a.get(x,y,z),/^stripped_spruce_log\[axis=z/,
        'each stepped rafter has a connected timber bearing');
  }
}
for(let step=1;step<=7;step++) {
  const y=15+step,north=-16+step;
  for(const z of [north,north+1])assert.match(a.get(24,y,z),/^stripped_spruce_log\[axis=z/,
    'the third rafter bears the uninterrupted north roof plane');
}
assert.match(a.get(24,16,0),/^stripped_spruce_log\[axis=x/,'the transfer-lantern window lintel ties into the timber frame');
assert.equal(a.get(24,19,-4),'deepslate_tiles','the transfer cap carries the remaining roof around its opening');
assert.match(a.get(24,20,-4),/^deepslate_tile_slab/,'the transfer cap finishes the roof intersection');
for(const x of [8,29]) {
  const rows=[[-15,0],[-14,-1],[-13,-2],[-12,-3],[-11,-4],[-10,-5],[-9,-6],[-8,-7]];
  for(let i=0;i<rows.length;i++) {
    const y=16+i,[z1,z2]=rows[i];
    for(let z=z1;z<=z2;z++)assert.notEqual(a.get(x,y,z),'air','the pitched roof has a closed gable beneath every course');
  }
  assert.match(a.get(x,20,-8),/^glass_pane/,'each gable has a framed high window');
  assert.match(a.get(x,21,-7),/^glass_pane/,'each gable window keeps its upper glazing');
}
assert.match(a.get(8,23,-8),/^stripped_spruce_log\[axis=x/,'the ridge beam bears into the west gable');
assert.match(a.get(29,23,-7),/^stripped_spruce_log\[axis=x/,'the ridge beam bears into the east gable');
assert.equal(a.get(8,16,-15),'cracked_stone_bricks','age is limited to selected gable repairs');
assert.equal(a.get(29,17,-14),'mossy_stone_bricks','the masonry repair stays selective');
assert.match(a.get(25,17,-2),/^iron_chain\[axis=y/,
  'the file-transfer chain remains visible through the roof opening');
assert.equal(a.get(15,10,-8),'air','the old roof no longer closes the tall working space');
assert.match(a.get(29,12,-12),/^glass_pane/,'the end elevation has high windows');
for(const z of [-15,-8,-1])for(let y=1;y<=15;y++)
  assert.equal(a.get(29,y,z),'stone_bricks','the east wall pier continues down to its base');
assert.match(a.get(30,16,-8),/^deepslate_tile_slab\[type=bottom/,'the end eave meets the roof edge');
for(const z of [-2,2])for(const x of [-2,-1,1,2]) {
  assert.equal(a.get(x,-12,z),'air','cross-aisles open around the central ladder');
  assert.equal(a.get(x,-11,z),'air','cross-aisles retain headroom');
}
assert.match(a.get(0,-12,-2),/^barrel\[/,'the existing sealed-packet container stays in position');
for(const [x,z] of [[-22,-7],[-16,-7],[-22,2],[-16,2]]) {
  assert.match(a.get(x,13,z),/^stripped_dark_oak_log\[axis=y/,'tower bearing continues down to the posts');
  assert.match(a.get(x,14,z),/^stripped_dark_oak_log\[axis=x/,'a horizontal bearing beam seats the tower floor');
  assert.equal(a.get(x,15,z),'dark_oak_planks');
}
for(let x=-22;x<=-16;x++)for(let z=-7;z<=2;z++)for(let y=9;y<=13;y++) {
  const cell=a.get(x,y,z), boundary=x===-22||x===-16||z===-7||z===2;
  if(boundary&&/^stripped_dark_oak_log\[axis=(x|y|z)\]$/.test(cell))continue;
  if(x===-21&&z===-5&&/^ladder\[facing=east\]$/.test(cell))continue;
  assert.equal(cell,'air','the dispatch roof terminates at the tower wall instead of crossing its lower room');
}
assert.match(a.get(-23,10,-3),/^deepslate_tiles/,'the surrounding dispatch roof remains intact up to the tower');
assert.match(a.get(-19,14,-3),/^deepslate_tile_slab\[type=bottom/,'the tower sill remains a narrow supported collar above the roof');
assert.equal(a.get(-20,15,-3),'dark_oak_planks','the tower retains its own separate floor above the roof junction');
assert.equal(a.get(-19,27,-2),'deepslate_tiles','the tower lightning rod has a full roof-block footing');
assert.match(a.get(-19,28,-2),/^lightning_rod\[facing=up/,'the roof fitting remains seated on its footing');
for(let y=16;y<=18;y++)for(let x=-20;x<=-17;x++)for(let z=-6;z<=1;z++) {
  if(x===-18 && y===16 && z===0 || x===-20 && y===18 && z===-1)continue;
  assert.equal(a.get(x,y,z),'air','the first index-tower floor is not filled by the hollow shell');
}
assert.match(a.get(-18,16,0),/^lectern\[/,'the existing tower lectern remains at its original location');
assert.equal(a.get(-20,15,-5),'dark_oak_planks','the first ladder landing has a floor');
assert.equal(a.get(-20,16,-5),'air','the first ladder landing has body clearance');
assert.equal(a.get(-20,19,-5),'dark_oak_planks','the upper ladder landing has a floor');
assert.equal(a.get(-20,20,-5),'air','the upper ladder landing has body clearance');
assert.equal(a.get(-21,23,-5),'stone_bricks','the ladder does not punch a hole in the tower ceiling');
assert.match(a.get(-20,18,-1),/^lantern\[hanging=true/);
assert.equal(a.get(-20,19,-1),'dark_oak_planks','the first tower lantern is supported');
assert.match(a.get(-20,22,-1),/^lantern\[hanging=true/);
assert.equal(a.get(-20,23,-1),'stone_bricks','the upper tower lantern is supported');
for(const [x,z] of [[23,-3],[26,-3],[23,-1],[26,-1]])
  for(let y=9;y<=17;y++)assert.match(a.get(x,y,z),/^stripped_spruce_log\[axis=y/);
assert.match(a.get(24,12,-4),/^glass_pane/);
assert.match(a.get(23,13,-4),/^stripped_spruce_log\[axis=y/,'the transfer-lantern front window has a log jamb');
assert.match(a.get(27,13,-4),/^stripped_spruce_log\[axis=y/,'the transfer-lantern window is centered in the wall bay');
assert.match(a.get(25,11,-4),/^stripped_spruce_log\[axis=x/,'the transfer-lantern front window has a log sill');
assert.match(a.get(25,16,-4),/^stripped_spruce_log\[axis=x/,'the transfer-lantern front window has a log lintel');
assert.match(a.get(28,13,-3),/^glass_pane/,'the transfer-lantern side window retains its centered glazing');
assert.match(a.get(28,13,-4),/^stripped_spruce_log\[axis=y/,'the transfer-lantern side window has a log jamb');
for(let y=9;y<=17;y++)assert.match(a.get(25,y,-2),/^iron_chain\[axis=y/);
assert.match(a.get(25,18,-2),/^stripped_spruce_log/,'the upper chain reaches its roof bearing');
assert.equal(a.get(24,19,-2),'deepslate_tiles');
assert.match(a.get(0,1,5),/^iron_door\[/);
assert.match(a.get(16,0,3),/^oak_door\[/,'the courier annex retains its entrance door');
assert.equal(a.get(16,1,2),'air','the annex doorway has body clearance on its inner side');
assert.equal(a.get(16,2,2),'air','the annex doorway has head clearance on its inner side');
assert.equal(a.get(16,1,1),'air','the annex door opens through the processing facade');
assert.equal(a.get(16,2,1),'air','the annex passage keeps two-block clearance into the hall');
assert.match(a.get(15,1,1),/^stripped_spruce_log\[axis=y/,'the new opening has a timber jamb');
assert.match(a.get(16,3,1),/^stripped_spruce_log\[axis=x/,'the annex opening has a connected timber lintel');
assert.match(a.get(0,-11,14),/^polished_blackstone_button\[/);
for(let x=-1;x<=1;x++)for(let y=1;y<=3;y++)
  assert.equal(a.get(x,y,-4),'air','the public room opens to the processing corridor');
assert.equal(a.get(0,4,-4),'stone_bricks','the entrance partition retains its header');
assert.equal(a.get(6,2,0),'spruce_planks','the public entry wall is spruce above the stone base');
assert.match(a.get(6,2,5),/^stripped_spruce_log\[axis=y/,'the public room has a continuous corner post');
assert.match(a.get(0,3,5),/^stripped_spruce_log\[axis=x/,'the entry timber lintel spans above the door');
assert.match(a.get(15,6,-16),/^stripped_spruce_log\[axis=y/,'the gallery window jamb is carried in timber');
assert.match(a.get(17,5,-16),/^stripped_spruce_log\[axis=y/,'the lower gallery post frames the base of a narrow window');
assert.match(a.get(17,6,-16),/^stripped_spruce_log/,'the gallery bearing post remains continuous through the window band');
assert.match(a.get(20,6,-16),/^glass_pane/,'the second gallery bay remains glazed beside its timber frame');
assert.match(a.get(17,8,-16),/^stripped_spruce_log\[axis=x/,'the gallery beam ties the repeated posts together');
for(const x of [-2,2]){
  assert.equal(a.get(x,0,8),'polished_deepslate');
  assert.match(a.get(x,2,8),/^stripped_spruce_log\[axis=y/);
  assert.match(a.get(x,3,8),/^spruce_slab\[type=top/);
  assert.equal(a.get(x,4,8),'deepslate_tiles');
}
for(let x=-1;x<=1;x++)for(let z=7;z<=8;z++)
  for(let y=1;y<=3;y++)assert.equal(a.get(x,y,z),'air');
assert.equal(a.get(0,1,-8),'birch_planks');
assert.match(a.get(0,2,-8),/^lantern/);
for(let z=-7;z<=4;z++) {
  const feet=a.get(0,1,z);
  assert.ok(feet==='air'||feet.endsWith('_carpet')||feet.startsWith('stone_pressure_plate['),'the carpeted public axis remains clear');
  assert.equal(a.get(0,2,z),'air','the public axis retains headroom');
}
assert.equal(a.get(0,1,2),'white_carpet','the entry runner has a paper-colored center');
assert.match(a.get(-4,1,1),/^spruce_stairs\[facing=east/,'the lobby seating faces the public room');
assert.match(a.get(5,1,-2),/^chiseled_bookshelf\[facing=west/,'the lobby has a framed card-file cabinet');
assert.match(a.get(-3,2,0),/^lantern\[hanging=false/,'the reception side table has a supported warm lamp');
assert.match(a.get(0,-11,16),/^iron_door\[/,'the lower Copy Bay door remains anchored');
assert.equal(a.get(0,-11,17),'air','the Copy Bay door opens into a real landing');
assert.equal(a.get(0,-11,18),'air','the Copy Bay landing continues into the room');
assert.equal(a.get(-2,-12,21),'air','the Copy Bay lectern keeps a clear reader position');
assert.match(a.get(-3,-12,21),/^dark_oak_stairs\[facing=east/,'the Copy Bay reader stool faces its working surface');
assert.equal(a.get(-3,-12,20),'brown_carpet','the Copy Bay has a small warm reading pad');
for(const [k,b] of a.cells)if(b.includes('lantern[hanging=true')) {
  const [x,y,z]=k.split(',').map(Number);
  assert.notEqual(a.get(x,y+1,z),'air','every suspended lantern is attached to a known support');
  assert.notEqual(a.get(x,y+1,z),'?','every suspended lantern support is present in the source model');
}
// The final window pass leaves two aligned bays per level, restores the posts,
// frames the clerestory, and closes the missing right side of the public box.
for(const z of [-16,1]) {
  for(const y of [2,3,6,7,11,12,13])
    assert.equal(a.get(26,y,z),'spruce_planks','the former third bay is closed at every window level');
  assert.match(a.get(17,6,z),/^stripped_spruce_log\[axis=y/,'the gallery bearing post is continuous');
  assert.match(a.get(24,6,z),/^stripped_spruce_log\[axis=y/,'the outer gallery bearing post is continuous');
  assert.match(a.get(12,2,z),/^stripped_spruce_log\[axis=y/,'the first window is centered between its bearing posts');
  assert.match(a.get(19,2,z),/^stripped_spruce_log\[axis=y/,'the second window is centered between its bearing posts');
  assert.match(a.get(13,1,z),/^stripped_spruce_log\[axis=x/,'a centered lower window has a log sill');
  assert.match(a.get(14,4,z),/^stripped_spruce_log\[axis=x/,'a broad lower window has a log lintel');
  assert.match(a.get(20,5,z),/^stripped_spruce_log\[axis=x/,'the gallery window has a centered log sill');
  assert.match(a.get(21,8,z),/^stripped_spruce_log\[axis=x/,'the gallery window has a log lintel');
  assert.match(a.get(13,10,z),/^stripped_spruce_log\[axis=x/,'the clerestory has a centered timber sill');
  assert.match(a.get(20,14,z),/^stripped_spruce_log\[axis=x/,'the clerestory has a matching timber lintel');
  for(const y of [2,3,6,7,11,12,13]) {
    for(const x of [13,14,20,21])assert.match(a.get(x,y,z),/^glass_pane/,'paired windows are centered in their log bays');
  }
}
for(const [z1,z2] of [[-12,-11],[-5,-4]]) {
  for(const z of [z1,z2])assert.match(a.get(29,3,z),/^glass_pane/,'side window panes are centered in their bay');
  assert.match(a.get(29,3,z1-1),/^stripped_spruce_log\[axis=y/,'side window keeps its near jamb');
  assert.match(a.get(29,3,z2+1),/^stripped_spruce_log\[axis=y/,'side window keeps its far jamb');
  assert.match(a.get(29,11,z1),/^glass_pane/,'upper side window aligns to the lower opening');
}
assert.match(a.get(-35,2,-8),/^stripped_dark_oak_log\[axis=y/,'the conservation windows have dark-oak jambs');
assert.match(a.get(-22,2,-11),/^stripped_dark_oak_log\[axis=y/,'the dispatch slit windows join the timber frame');
assert.match(a.get(-16,17,-5),/^stripped_dark_oak_log\[axis=y/,'the index-tower side window has a matching log jamb');
assert.match(a.get(-16,16,-3),/^stripped_dark_oak_log\[axis=z/,'the index-tower side window has a horizontal sill');
assert.match(a.get(-21,21,2),/^stripped_dark_oak_log\[axis=y/,'the upper end window has a matching log jamb');
assert.match(a.get(-19,23,2),/^stripped_dark_oak_log\[axis=x/,'the upper end window has a timber lintel');
assert.match(a.get(2,2,6),/^stripped_spruce_log\[axis=y/,'the right entrance wall begins with a framed post');
assert.equal(a.get(2,2,7),'spruce_planks','the right entrance wall is filled between its posts');
assert.equal(a.get(0,2,6),'air','the public entrance remains clear beside the new wall');
assert.equal(a.get(0,-12,0),'polished_deepslate','the lower ladder landing is a clear, readable floor');
assert.equal(a.get(0,-11,0),'air','the central ladder no longer has a lectern crowding its landing');
assert.match(a.get(1,-12,0),/^ladder\[facing=west/,'the central ladder keeps its bottom rung on the landing');
assert.match(a.get(1,-11,0),/^ladder\[facing=west/,'the original central ladder remains in place');
assert.match(a.get(2,-11,0),/^deepslate_bricks/,'the central ladder keeps its original backing');
assert.match(a.get(-4,-11,-2),/^lectern\[facing=north/,'the west reader faces its clear standing bay');
assert.match(a.get(4,-11,2),/^lectern\[facing=south/,'the east reader faces its clear standing bay');
for(const p of [[-4,-12,-3],[-4,-11,-3],[-4,-10,-3],[4,-12,3],[4,-11,3],[4,-10,3]])
  assert.equal(a.get(...p),'air',`each paired reader has a clear 3-block standing position at ${p.join(',')}`);
for(const p of [[4,-12,-6],[4,-12,6],[0,-12,-2]])
  assert.match(a.get(...p),/^barrel\[/,`the existing lower archive book container stays at ${p.join(',')}`);
assert.equal(a.get(0,-11,7),'air','the duplicated south counter row is removed');
assert.equal(a.get(0,-11,-7),'air','the duplicated north counter row is removed');
for(const z of [2,3,4,5,6,7])
  assert.equal(a.get(0,-12,z),'dark_oak_planks',`the Copy Bay route is visibly marked at z=${z}`);
assert.match(a.get(0,-12,8),/^polished_deepslate_stairs\[facing=south/,
  'the aisle inlay does not overwrite the existing supported passage stair');
console.log('Records House local geometry and preserved anchor spot checks pass (no block updates simulated).');
