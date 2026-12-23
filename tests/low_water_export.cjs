const fs = require('node:fs'), path = require('node:path'), zlib = require('node:zlib'), assert = require('node:assert/strict');
const {readNbt,createReader}=require('./read-world-blocks.cjs');
const stage=path.resolve(__dirname,'../QT_BUILD_STAGE/final_datapack/low_water_station_review_pending');
const design=JSON.parse(fs.readFileSync(path.join(stage,'low-water-grand-vault-r2.json'),'utf8')).build;
const canonical=s=>s.replace(/^minecraft:/,'').replace(/^water$/,'water[level=0]').replace(/\[(.*?)\]/,(_,v)=>'['+v.split(',').sort().join(',')+']');
const map=new Map(design.blocks.map(([x,y,z,b])=>[[x,y,z].join(','),canonical(b)]));
const func=fs.readFileSync(path.join(stage,'low-water-grand-vault-r2.mcfunction'),'utf8').split(/\r?\n/).filter(l=>l.startsWith('setblock '));
assert.equal(func.length,map.size);
for(const l of func){
 const [,x,y,z,s]=l.split(' '),key=[x,y,z].map(v=>Number(v.slice(1))).join(',');
 assert.equal(canonical(s),map.get(key),'Function mismatch '+key);
}
const nbt=readNbt(zlib.gunzipSync(fs.readFileSync(path.join(stage,'low-water-grand-vault-r2.schem'))));
const schem=nbt.Schematic||nbt;
const byId=Object.fromEntries(Object.entries(schem.Blocks.Palette).map(([s,i])=>[i,canonical(s)]));
const data=schem.Blocks.Data;let p=0,nonAir=0;
for(let y=0;y<schem.Height;y++)for(let z=0;z<schem.Length;z++)for(let x=0;x<schem.Width;x++){
 let i=0,shift=0,b;do{b=data[p++];i|=(b&127)<<shift;shift+=7;}while(b&128);
 const expected=map.get([x,y,z].join(','))||'air';
 assert.equal(byId[i],expected,'Schematic mismatch '+[x,y,z].join(','));
 if(expected!=='air')nonAir++;
}
assert.equal(nonAir,map.size);
let result={json:map.size,mcfunction:func.length,schematic:nonAir,schematicDimensions:[schem.Width,schem.Height,schem.Length],mismatches:0};
const exportReport=JSON.parse(fs.readFileSync(path.join(stage,'verification-r2.json'),'utf8'));
exportReport.parity=result;
fs.writeFileSync(path.join(stage,'verification-r2.json'),JSON.stringify(exportReport,null,2)+'\n');
console.log('Exact exported block states:',result);
if(process.argv[2]){
 const world=createReader(process.argv[2]),worldReport=[];
 for(const [cx,cz] of [[0,0],[200,0],[400,0],[620,-400],[840,-400],[1040,-400],[1240,-400]]){
  let changed=[],waterLeaks=[],occupied=new Set();
  for(const [key,b] of map){
   const [x,y,z]=key.split(',').map(Number),p=[cx+x-38,60+y-8,cz+z-44];
   const actual=world(...p),expectedId=b.split('[')[0],actualId=(actual||'unloaded').replace(/^minecraft:/,'').split('[')[0];
   occupied.add(p.join(','));
   if(expectedId!==actualId)changed.push({p,expected:expectedId,actual:actualId});
  }
  for(const [key,b] of map)if(b.startsWith('water')){
   const [x,y,z]=key.split(',').map(Number);
   for(const [dx,dy,dz] of [[1,0,0],[-1,0,0],[0,0,1],[0,0,-1],[0,-1,0]]) {
    const q=[cx+x-38+dx,60+y-8+dy,cz+z-44+dz];
    if(!occupied.has(q.join(','))&&world(...q)?.startsWith('minecraft:water'))waterLeaks.push(q);
   }
  }
  const weatheringBase = id=>id.replace(/^(exposed_|weathered_|oxidized_)/,'');
  const nonWeathering = changed.filter(d=>!((/copper|lightning_rod/.test(d.expected))&&weatheringBase(d.expected)===weatheringBase(d.actual)));
  assert.equal(nonWeathering.length,0,JSON.stringify(nonWeathering));
  assert.equal(waterLeaks.length,0,JSON.stringify(waterLeaks));
  assert.equal(world(cx+43,65,cz),'minecraft:gold_block');
  worldReport.push({anchor:[cx,100,cz],expected:map.size,nonWeatheringMismatches:nonWeathering.length,naturalCopperWeathering:changed,leaks:waterLeaks.length,sentinel:'gold_block'});
 }
 fs.writeFileSync(path.join(stage,'settled-world-checks.json'),JSON.stringify(worldReport,null,2)+'\n');
 console.log('Settled geometry IDs, bounded water and external sentinel:',JSON.stringify(worldReport));
}
