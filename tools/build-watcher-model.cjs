// Generate the optional client model from the unchanged 64x64 reference skin.
const fs = require('node:fs');
const path = require('node:path');
const root = path.resolve(__dirname, '..');
const pack = path.join(root, 'resource-pack');
const reference = path.join(root, 'reference-assets/watcher/2024_02_20_full-black-skin-with-white-eyes-22347373.png');
function write(relative, value) {
  const file = path.join(pack, relative);
  fs.mkdirSync(path.dirname(file), {recursive: true});
  fs.writeFileSync(file, JSON.stringify(value, null, 2) + '\n');
}
const elements = [];
// Standard 64x64 player-skin UV layout, with a four-pixel-wide arm.
function cuboid(from, to, x, y, w, h, d, inflate = 0) {
  const uv = (a,b,c,e) => [a,b,c,e].map(n => n / 4);
  const face = (a,b,c,e) => ({uv:uv(a,b,c,e), texture:'#skin'});
  const faces = {
    up:face(x+d,y,x+d+w,y+d), down:face(x+d+w,y,x+d+2*w,y+d),
    east:face(x,y+d,x+d,y+d+h), south:face(x+d,y+d,x+d+w,y+d+h),
    west:face(x+d+w,y+d,x+2*d+w,y+d+h), north:face(x+2*d+w,y+d,x+2*d+2*w,y+d+h)
  };
  elements.push({from:from.map((n,i)=>n-inflate-(i===1?1:0)),
    to:to.map((n,i)=>n+inflate-(i===1?1:0)), faces});
}
const parts = [
  [[4,24,4],[12,32,12],0,0,8,8,8,32,0,0.5],
  [[4,12,6],[12,24,10],16,16,8,12,4,16,32,0.25],
  [[0,12,6],[4,24,10],40,16,4,12,4,40,32,0.25],
  [[12,12,6],[16,24,10],32,48,4,12,4,48,48,0.25],
  [[4,0,6],[8,12,10],0,16,4,12,4,0,32,0.25],
  [[8,0,6],[12,12,10],16,48,4,12,4,0,48,0.25]
];
for (const [from,to,x,y,w,h,d,ox,oy,inflate] of parts) {
  cuboid(from,to,x,y,w,h,d);
  cuboid(from,to,ox,oy,w,h,d,inflate);
}
write('pack.mcmeta', {pack:{description:'Quiet Trace optional Watcher appearance',min_format:[97,1],max_format:[97,1]}});
write('assets/quiet_trace/models/item/watcher.json', {
  ambientocclusion:false, gui_light:'front', textures:{skin:'quiet_trace:entity/watcher'},
  elements
});
write('assets/quiet_trace/items/watcher.json', {model:{type:'minecraft:model',model:'quiet_trace:item/watcher'}});
const texture = path.join(pack, 'assets/quiet_trace/textures/entity/watcher.png');
fs.mkdirSync(path.dirname(texture), {recursive:true});
fs.copyFileSync(reference, texture);
