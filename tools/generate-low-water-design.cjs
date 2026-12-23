const fs = require('node:fs');
const path = require('node:path');
const zlib = require('node:zlib');
const {model} = require('../tests/geometry.cjs');
const stage = path.resolve(__dirname, '../QT_BUILD_STAGE/final_datapack/low_water_station_review_pending');
const cells = new Map(), excavation = new Set();
const key = (x,y,z) => [x,y,z].join(',');
const put = (x,y,z,b) => {const k=key(x,y,z); cells.set(k,b); excavation.add(k);};
function box(x1,y1,z1,x2,y2,z2,b) {
  for(let x=x1;x<=x2;x++) for(let y=y1;y<=y2;y++) for(let z=z1;z<=z2;z++) put(x,y,z,b);
}
const stone='stone_bricks', polished='polished_andesite', dark='polished_deepslate', trim='chiseled_stone_bricks', air='air';
const stair = (b,facing) => b+'[facing='+facing+',half=bottom,shape=straight,waterlogged=false]';
const vary = (x,y,z,base) => {
  let r=((Math.imul(x+83,73856093)^Math.imul(y+101,19349663)^Math.imul(z+83,83492791))>>>0)%100;
  return r<7?'cracked_stone_bricks':r<10?'tuff_bricks':r<17?'andesite':base;
};
// 53 x 41 hall with side aisles and central stepped barrel vault, local floor y=0.
const profile = x => {const a=Math.abs(x); return a<=3?34:a<=6?33:a<=9?32:a<=12?30:a<=15?28:a<=17?24:a<=20?22:a<=23?19:a<=26?17:a<=29?16:a<=33?15:14;};
for(let x=-38;x<=38;x++) for(let z=-15;z<=38;z++) {
  let h=profile(x);
  box(x,-2,z,x,-1,z,stone);
  put(x,0,z,Math.abs(x)===17||Math.abs(x)===23||Math.abs(x)===36||z===-13||z===36?dark:((Math.abs(x)+z)%8===0?polished:'smooth_stone'));
  for(let y=1;y<h;y++) {
    if(Math.abs(x)>=37||z===-15||z===38) put(x,y,z,vary(x,y,z,stone));
    else put(x,y,z,air);
  }
  for(let y=h;y<=h+1;y++) put(x,y,z,vary(x,y,z,stone));
}
// Step changes have full connecting vertical faces between ceiling bands.
for(let x=-37;x<=37;x++) for(let z=-15;z<=38;z++) {
  let h=profile(x), adjacent=Math.min(profile(x-1),profile(x+1));
  if(h>adjacent+1) box(x,adjacent+1,z,x,h,z,stone);
}
// Seven monumental bays with oversized plinths, moulded piers and layered ribs.
for(const z of [-14,-6,2,10,18,26,36]) for(const side of [-1,1]) {
  const x=side*19;
  box(x-3,0,z-2,x+3,1,z+2,dark);
  box(x-2,2,z-2,x+2,3,z+2,polished);
  box(x-2,4,z-1,x+2,19,z+1,stone);
  box(x-1,4,z-2,x+1,19,z+2,stone);
  for(const y of [5,11,17]) {
    box(x-2,y,z-2,x+2,y,z+2,polished);
    put(x-side*2,y,z,trim);
  }
  for(let y=6;y<=18;y++) if(![11,17].includes(y)){
    put(x-side*2,y,z,polished);put(x,y,z-2,dark);put(x,y,z+2,dark);
  }
  box(x-3,20,z-2,x+3,20,z+2,dark);
  box(x-3,21,z-2,x+3,21,z+2,trim);
  box(x-2,22,z-1,x+2,22,z+1,polished);
  for(let xx=0;xx<=19;xx++) {
    const p=side*xx,h=profile(p);
    box(p,h-3,z-1,p,h,z+1,polished);put(p,h-4,z,trim);
  }
  for(let xx=20;xx<=37;xx++) {
    const p=side*xx,h=profile(p);box(p,h-2,z-1,p,h,z+1,polished);
  }
  box(side*36-1,0,z-1,side*36+1,2,z+1,dark);
  box(side*36-1,3,z-1,side*36+1,12,z+1,polished);
  box(side*36-2,13,z-1,side*36+2,13,z+1,trim);
  for(const y of [3,13]){
    put(x-side*3,y,z,polished);put(x-side*4,y,z,stone);
    put(x-side*4,y+1,z,'lantern[hanging=false]');
  }
}
for(const side of [-1,1]) for(const z of [-10,-2,6,14,22,31]) {
  const x=side*36;
  box(x,1,z-2,x,11,z+2,polished);
  box(x,3,z-1,x,9,z+1,air);
  box(side*37,3,z-1,side*37,9,z+1,'deepslate_bricks');
  for(const y of [2,10]) put(x,y,z,trim);
  box(x,3,z,x,7,z,'iron_bars');put(side*35,0,z,polished);put(side*35,1,z,'lantern[hanging=false]');
}
for(const z of [-10,-2,6,14,22,31]) for(const x of [-10,0,10]) {
  const h=profile(x);box(x,h-7,z,x,h-1,z,'iron_chain[axis=y]');put(x,h-8,z,'lantern[hanging=true]');
}
// Raised service galleries and supported stair runs along both outer aisles.
for(const side of [-1,1]) {
  const [a,b]=side<0?[-35,-28]:[28,35];
  box(a,8,-13,b,8,37,polished);
  const edge=side*28;box(edge,9,-13,edge,9,37,'iron_bars');
  for(const z of [-13,-6,2,10,18,26,36]){
    box(a,7,z-1,b,7,z+1,stone);
    box(side*35-1,0,z,side*35+1,7,z,stone);
    put(side*30,9,z,'lantern[hanging=false]');
  }
  const cx=side*32;
  for(let i=0;i<8;i++){
    const z=20+i,y=1+i;
    box(cx-1,0,z,cx+1,y-1,z,stone);
    for(let xx=cx-1;xx<=cx+1;xx++) put(xx,y,z,stair('polished_andesite_stairs','south'));
    box(cx-1,y+1,z,cx+1,10,z,air);
    put(cx-2,y,z,stone);put(cx+2,y,z,stone);
  }
  box(cx-1,8,28,cx+1,8,29,polished);box(cx-2,9,20,cx-2,9,27,'iron_bars');box(cx+2,9,20,cx+2,9,27,'iron_bars');box(cx-1,9,28,cx+1,10,29,air);
}
// Monumental end elevation with receding masonry panels and ribs.
for(const x of [-15,0,15]){
  box(x-2,0,36,x+2,2,37,dark);
  const top=Math.min(24,profile(x)-3);
  box(x-1,3,37,x+1,top,37,polished);box(x-2,top,37,x+2,top,37,trim);
  for(const y of [6,12,18]) {put(x,y,36,stone);put(x,y-1,36,'lantern[hanging=true]');}
}
for(const side of [-1,1]) for(let x=1;x<=14;x++){
  const xx=side*x,y=29-Math.floor(x/2);box(xx,y,37,xx,y+1,37,polished);
}
box(-12,3,37,-3,20,37,'deepslate_bricks');box(3,3,37,12,20,37,'deepslate_bricks');
for(const x of [-10,-6,6,10]) box(x,4,36,x,19,36,polished);
// Retain actual source water basin, instrument positions, chamber, pump hut and kiosk.
const original = model('pump');
for(const [k,b] of original.cells) {
  let [x,y,z]=k.split(',').map(Number);
  if(b==='?') continue;
  const state=b.split('{')[0].split(' ')[0];
  put(x,y,z,state);
}
// Open the access across north rail, add dry bypass and a sloping return step.
for(const x of [-7,0,7]) for(let y=1;y<=2;y++) put(x,y,-8,air);
for(const side of [-1,1]) {
  // Existing inspection lane stays readable with an outside promenade and a shallow escape stair.
  for(let z=-5;z<=7;z++) {put(side*8,1,z,air);put(side*8,2,z,air);}
  box(side*11,-2,-11,side*11,-1,9,stone);
  box(side*11,0,-11,side*11,0,9,polished);
  put(side*9,0,6,stair('stone_brick_stairs',side===1?'east':'west'));
  put(side*9,1,6,air);
  put(side*9,2,6,air);
}
// Supported viewing access across the existing glass, with clear side paths.
box(-2,0,-3,4,0,-2,'cut_copper');
for(let z=-3;z<=6;z++) {put(-2,0,z,polished);put(4,0,z,polished);}
for(let y=1;y<=2;y++) {put(-2,y,1,air);put(-2,y,3,air);put(4,y,1,air);put(4,y,3,air);}
put(0,0,-1,'glass');
// Bottom of existing instrument room rests on continuous stone.
box(-3,-8,-3,5,-8,6,stone);
// Extend existing hut foundations and make a genuine covered walkway behind it.
box(-6,-2,10,6,-1,17,stone);
for(let z=11;z<=17;z++) {put(-6,0,z,polished);put(6,0,z,polished);}
// service kiosk and spillway have contiguous footing from main floor
box(15,-2,-10,23,-2,-2,stone);
box(11,-2,12,15,-1,18,stone);
// Service aisle furniture at clear wall edges.
for(const z of [-10,4,14,21]) {
  box(-22,0,z-1,-20,0,z+1,polished);
  put(-22,1,z,'barrel[facing=east]');
  put(-21,1,z,'crafting_table');
  put(-20,1,z,'barrel[facing=east]');
  put(-21,2,z,'lantern[hanging=false]');
}
// North hall threshold into east aisle, then 40 block descent in two flights.
box(23,1,-15,27,6,-15,air);
for(const x of [22,28]) box(x,0,-16,x,6,-15,polished);
box(22,7,-16,28,7,-15,trim);
box(23,0,-39,27,0,-16,polished);
box(22,0,-39,22,5,-16,stone);
box(28,0,-39,28,5,-16,stone);
box(23,1,-39,27,4,-16,air);
box(22,5,-39,28,5,-16,stone);
for(let z=-36;z<=-17;z+=5) {
  box(22,1,z,22,4,z,polished);box(28,1,z,28,4,z,polished);
  put(25,4,z,'lantern[hanging=true]');
}
// Mid and bottom turn landings. First flight goes south, second north.
function flight(x,z0,y0,dz) {
  for(let i=0;i<20;i++) {
    const z=z0+dz*i,y=y0-i;
    box(x-3,y-1,z,x+3,y-1,z,stone);
    box(x-3,y,z,x-3,y+4,z,stone);
    box(x+3,y,z,x+3,y+4,z,stone);
    box(x-2,y+1,z,x+2,y+4,z,air);
    for(let p=x-2;p<=x+2;p++) put(p,y,z,stair('polished_andesite_stairs',dz===1?'north':'south'));
    box(x-3,y+5,z,x+3,y+5,z,stone);
    if(i%5===2){put(x-3,y+2,z,polished);put(x+3,y+2,z,polished);put(x,y+4,z,'lantern[hanging=true]');}
  }
}
flight(0,-38,39,1);
flight(8,-19,19,-1);
function landing(x1,x2,y,z1,z2) {
  box(x1-1,y-1,z1-1,x2+1,y-1,z2+1,stone);
  box(x1,y,z1,x2,y,z2,polished);
  box(x1,y+1,z1,x2,y+4,z2,air);
  box(x1-1,y,z1-1,x1-1,y+5,z2+1,stone);
  box(x2+1,y,z1-1,x2+1,y+5,z2+1,stone);
  box(x1,y,z1-1,x2,y+5,z1-1,stone);
  box(x1,y,z2+1,x2,y+5,z2+1,stone);
  box(x1-1,y+5,z1-1,x2+1,y+5,z2+1,stone);
}
landing(-2,10,20,-18,-16);
box(-2,21,-19,2,24,-19,air); box(6,20,-19,10,24,-19,air);
landing(6,27,0,-41,-39);
box(6,1,-38,10,4,-38,air); box(23,1,-38,27,4,-38,air);
box(6,0,-38,10,0,-38,polished);
for(const x of [0,8]) put(x,24,-17,'lantern[hanging=true]');
put(13,4,-40,'lantern[hanging=true]');
// Integrated terrain-level access pavilion; grade only its 13 x 13 footprint.
// First treads open in floor, with stone rib arches around the stair mouth.
box(-6,38,-44,6,39,-39,stone);
box(-6,38,-38,-3,39,-32,stone); box(3,38,-38,6,39,-32,stone);
for(let z=-44;z<=-32;z++) for(let x=-6;x<=6;x++) if(z<=-39||Math.abs(x)>=3) put(x,39,z,Math.abs(x)===6?polished:'gravel');
for(const z of [-43,-38,-33]) {
  for(const x of [-5,5]) {
    box(x-1,39,z-1,x+1,40,z+1,dark);
    box(x,41,z,x,44,z,stone);box(x-1,45,z,x+1,45,z,polished);
  }
  for(let x=-5;x<=5;x++){
    const y=46+Math.floor((5-Math.abs(x))/2);
    box(x,y-1,z,x,y,z,stone);
  }
}
for(let x=-6;x<=6;x++) {
  const y=46+Math.floor((6-Math.abs(x))/2);
  box(x,y,-44,x,y,-32,'stone_bricks');
  if(x===-6||x===6) box(x,y-1,-44,x,y-1,-32,'polished_andesite');
}
for(const x of [-4,4]) for(const z of [-42,-36,-33]) {put(x,45,z,stone);put(x,46,z,stone);put(x,44,z,'lantern[hanging=true]');}
// Beacon preserved at its authored local surface anchor.
box(6,39,-39,8,39,-37,'iron_block');
put(7,40,-38,'beacon');
// Water chamber escape: hold a dry standing landing immediately south of the glass.
box(-2,0,5,4,0,6,polished);
// Approaches through north bank and south edge keep a continuous dry route.
box(11,0,-13,15,0,-6,polished);box(11,1,-13,15,2,-6,air);
box(-10,0,-13,10,0,-11,polished);
for(const x of [-5,5]) for(let z=-11;z<=-8;z++) put(x,0,z,'light_gray_stained_glass');
box(8,1,-10,10,2,-10,air);box(8,0,-10,10,0,-10,polished);
box(8,1,-9,8,2,-6,air);box(7,1,-7,8,2,-7,air);box(7,0,-10,8,0,-6,polished);
box(-1,0,8,1,0,10,polished);box(-1,1,8,1,2,10,air);
box(-3,0,4,-3,0,8,polished);box(-3,1,4,-3,2,8,air);
// Restore explicit core source states after building access details.
for(const p of [[-5,2,-7],[5,2,-7],[-5,3,-6],[5,3,-6],[0,1,-6],[-3,1,14],[0,1,11],[0,2,11],[0,1,15]]) put(...p,original.get(...p).split('{')[0].split(' ')[0]);
for(const [k,b] of cells) if(b==='air') cells.delete(k);
const offset=[39,9,45], dims=[78,60,84];
const blocks=[...cells].map(([k,b])=>[...k.split(',').map((n,i)=>Number(n)+offset[i]),b]);
const palette=['minecraft:air',...new Set(blocks.map(b=>'minecraft:'+b[3]))];
const ids=new Map(palette.map((b,i)=>[b,i]));
const data=new Uint16Array(dims[0]*dims[1]*dims[2]);
for(const [x,y,z,b] of blocks) {
  if(x<0||y<0||z<0||x>=dims[0]||y>=dims[1]||z>=dims[2]) throw Error('bounds '+[x,y,z,b]);
  data[x+z*dims[0]+y*dims[0]*dims[2]]=ids.get('minecraft:'+b);
}
const bytes=[];
for(let i of data){while(i>=128){bytes.push((i&127)|128);i>>=7;}bytes.push(i);}
const u16=n=>{const b=Buffer.alloc(2);b.writeUInt16BE(n);return b;};
const i32=n=>{const b=Buffer.alloc(4);b.writeInt32BE(n);return b;};
const str=s=>Buffer.concat([u16(Buffer.byteLength(s)),Buffer.from(s)]);
const tag=(id,name,payload)=>Buffer.concat([Buffer.from([id]),str(name),payload]);
const compound=(name,children)=>tag(10,name,Buffer.concat([...children,Buffer.from([0])]));
const blockCompound=compound('Blocks',[
  compound('Palette',palette.map((v,i)=>tag(3,v,i32(i)))),
  tag(7,'Data',Buffer.concat([i32(bytes.length),Buffer.from(bytes)])),
  tag(9,'BlockEntities',Buffer.concat([Buffer.from([10]),i32(0)]))
]);
const root=compound('',[compound('Schematic',[
  tag(3,'Version',i32(3)),tag(3,'DataVersion',i32(4800)),
  tag(2,'Width',u16(dims[0])),tag(2,'Height',u16(dims[1])),tag(2,'Length',u16(dims[2])),
  tag(11,'Offset',Buffer.concat([i32(3),i32(0),i32(0),i32(0)])),blockCompound
])]);
fs.writeFileSync(path.join(stage,'low-water-design.schem'),zlib.gzipSync(root));
fs.writeFileSync(path.join(stage,'design-source.json'),JSON.stringify({offset,dims,blocks,excavation:[...excavation]}));
console.log('blocks',blocks.length,'palette',palette.length,'excavation',excavation.size,'dimensions',dims);
