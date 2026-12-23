const assert=require('node:assert/strict');
const fs=require('node:fs');
const {model}=require('./geometry.cjs');
const {createReader}=require('./read-world-blocks.cjs');

function assertSavedWorldParity(world) {
  const expected=new Map(model('archive').cells);
  const exhibit=fs.readFileSync('data/quiet_trace/function/exhibit/archive_build.mcfunction','utf8');
  for(const line of exhibit.split(/\r?\n/)) {
    const m=line.match(/^setblock ~(-?\d+) ~(-?\d+) ~(-?\d+) (minecraft:[^\s{]+)/);
    if(!m)continue;
    const [,x,y,z,block]=m;
    expected.set(`${Number(x)},${Number(y)},${Number(z)}`,block);
  }

  const read=createReader(world), mismatches=[];
  let matched=0;
  const parsed=s=>{
    const i=s.indexOf('['), id=(i<0?s:s.slice(0,i)).replace(/^minecraft:/,'');
    const props={};
    if(i>=0)for(const pair of s.slice(i+1,s.indexOf(']',i)).split(',')) {
      const eq=pair.indexOf('=');
      if(eq>=0)props[pair.slice(0,eq)]=pair.slice(eq+1);
    }
    return {id,props};
  };
  // Vanilla's palette omits values equal to a block state's default. Treat
  // those as equivalent to the explicit values in the source command.
  const implicitDefault=(id,key)=>{
    if(key==='axis' && /(?:_log|_wood|_stem|_hyphae)$/.test(id)) return 'y';
    if(key==='axis' && id==='iron_chain') return 'y';
    if(key==='type' && id.endsWith('_slab')) return 'bottom';
    if(id.endsWith('_stairs')) {
      if(key==='facing') return 'north';
      if(key==='half') return 'bottom';
      if(key==='shape') return 'straight';
      if(key==='waterlogged') return 'false';
    }
    if(id.endsWith('_door')) {
      if(key==='facing') return 'north';
      if(key==='half') return 'lower';
      if(key==='hinge') return 'left';
      if(key==='open' || key==='powered') return 'false';
    }
    if(id.endsWith('_trapdoor')) {
      if(key==='facing') return 'north';
      if(key==='half') return 'bottom';
      if(key==='open' || key==='powered' || key==='waterlogged') return 'false';
    }
    if(id==='lantern' && key==='hanging') return 'false';
    if(id==='lightning_rod') {
      if(key==='facing') return 'up';
      if(key==='waterlogged') return 'false';
    }
    if(id==='chiseled_bookshelf') {
      if(key==='facing') return 'north';
      if(/^slot_[0-5]_occupied$/.test(key)) return 'false';
    }
    if(['barrel','lectern','dark_oak_wall_sign'].includes(id)) {
      if(key==='facing') return 'north';
      if(id==='lectern' && key==='has_book') return 'false';
    }
    if(id.endsWith('_pressure_plate') && key==='powered') return 'false';
    return undefined;
  };
  for(const [key,want] of expected) {
    const [x,y,z]=key.split(',').map(Number);
    const have=read(x,y+80,z)||'minecraft:air';
    const e=parsed(want), a=parsed(have);
    let reason=e.id!==a.id?'block ID':null;
    if(!reason)for(const [name,value] of Object.entries(e.props)) {
      const actual=a.props[name] ?? implicitDefault(a.id,name);
      if(actual!==value){reason=`state ${name}`;break;}
    }
    if(reason)mismatches.push({x,y,z,reason,expected:want,actual:have});
    else matched++;
  }
  // The fixture's only aboveground substrate is flat grass. Also catch later
  // staged writes that leave an unintended block where the source model never
  // places anything inside the Records House envelope.
  const extras=[];
  for(let x=-36;x<=30;x++)for(let y=1;y<=28;y++)for(let z=-17;z<=24;z++) {
    const key=`${x},${y},${z}`;
    if(expected.has(key))continue;
    const actual=read(x,y+80,z)||'minecraft:air';
    if(actual!=='minecraft:air')extras.push({x,y,z,actual});
  }
  if(mismatches.length) throw new Error(
    `the final staged Paper world differs from the Records House source model in ${mismatches.length} cells: `+
    JSON.stringify(mismatches.slice(0,20))
  );
  if(extras.length) throw new Error(
    `the final staged Paper world has ${extras.length} unexpected aboveground blocks in the source envelope: `+
    JSON.stringify(extras.slice(0,20))
  );
  return {matched,world};
}

module.exports={assertSavedWorldParity};
if(require.main===module) {
  const world=process.argv[2];
  if(!world)throw new Error('Pass the stopped Paper world directory');
  const result=assertSavedWorldParity(world);
  console.log(`Records House saved-world parity passed for ${result.matched} authored block cells.`);
}
