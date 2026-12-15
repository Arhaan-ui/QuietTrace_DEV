// Read a stopped Java/Paper world. Unknown blocks and unsaved chunks are omitted.
const {createReader}=require('../tests/read-world-blocks.cjs');
const id=s=>s?.split('[')[0]?.replace(/^minecraft:/,'');
const air=s=>['air','cave_air','void_air'].includes(s);
const cover=s=>/^(.*_leaves|.*_log|.*_wood|.*_stem|.*_roots|.*_vines|.*_vines_plant|short_grass|tall_grass|fern|large_fern|dead_bush|vine|snow|.*_flower|dandelion|poppy|seagrass|tall_seagrass)$/.test(s);
// Deliberately conservative. Unknown surface or subsurface blocks need review.
const solid=s=>/^(grass_block|dirt|coarse_dirt|rooted_dirt|podzol|mycelium|mud|packed_mud|clay|sand|red_sand|gravel|stone|granite|diorite|andesite|deepslate|tuff|calcite|sandstone|red_sandstone|terracotta|.*_terracotta|snow_block|ice|packed_ice|blue_ice|netherrack|bedrock|.*_ore|raw_.*_block)$/.test(s);
function summarizeColumn(block,x,z,minY,maxY) {
  let surface=null,bearing=null,waterDepth=0,lava=false,cave=false,gap=false,water=false;
  for(let y=maxY;y>=minY;y--) {
    const raw=block(x,y,z);
    if(raw===null || raw===undefined) return null;
    const s=id(raw);
    if(surface===null) {
      if(air(s)||cover(s)) continue;
      if(s==='water') {water=true;waterDepth++;continue;}
      if(s==='lava') return null;
      if(!solid(s)) return null;
      surface=y; bearing=y; continue;
    }
    if(s==='lava') lava=true;
    if(air(s)||s==='water'||s==='lava') {gap=true;cave=true;continue;}
    if(!solid(s)) {gap=true;cave=true;continue;}
    if(!gap) bearing=y;
  }
  if(surface===null || surface===maxY) return null;
  return {surface,bearing,water,lava,cave,...(water?{waterDepth}:{})};
}
function exportTerrain(world,bounds) {
  const {minX,maxX,minZ,maxZ,minY,maxY}=bounds;
  if(!Object.values(bounds).every(Number.isSafeInteger) || minX>maxX || minZ>maxZ ||
    minY>=maxY || (maxX-minX+1)*(maxZ-minZ+1)>262144) throw Error('Invalid or oversized survey bounds');
  const block=createReader(world), terrain={};
  let omitted=0;
  for(let x=minX;x<=maxX;x++) for(let z=minZ;z<=maxZ;z++) {
    const c=summarizeColumn(block,x,z,minY,maxY);
    if(c) terrain[`${x},${z}`]=c; else omitted++;
  }
  return {terrain,omitted};
}
module.exports={summarizeColumn,exportTerrain};
if(require.main===module) {
  const [world,...args]=process.argv.slice(2);
  if(!world || args.length!==6 || args.some(v=>! /^-?\d+$/.test(v)))
    throw Error('Usage: node tools/export-terrain.cjs <stopped-world> <minX> <maxX> <minZ> <maxZ> <minY> <maxY>');
  const [minX,maxX,minZ,maxZ,minY,maxY]=args.map(Number);
  const result=exportTerrain(world,{minX,maxX,minZ,maxZ,minY,maxY});
  console.error(`Omitted ${result.omitted} unknown or unsaved columns.`);
  process.stdout.write(JSON.stringify(result.terrain)+'\n');
}
