// Verify the graded pilot in a stopped disposable world.
// Usage: node tests/check-saved-north-cut.cjs <world> <x> <y> <z>
const {createReader} = require('./read-world-blocks.cjs');
const [world, sx, sy, sz] = process.argv.slice(2);
if (!world || [sx, sy, sz].some(n => n === undefined || !Number.isInteger(Number(n)))) {
  throw new Error('Usage: node tests/check-saved-north-cut.cjs <world> <x> <y> <z>');
}
const [x,y,z] = [sx,sy,sz].map(Number), block = createReader(world);
const issues = [];
const id = b => (b || '').split('[')[0];
const floor = b => ['minecraft:polished_andesite','minecraft:polished_deepslate_stairs'].includes(id(b));
const clear = b => ['minecraft:air','minecraft:cave_air','minecraft:light'].includes(id(b));
const support = b => floor(b) || id(b)==='minecraft:cobbled_deepslate';
for (const [side,cx,cz,d] of [['north',-11,-16,1],['south',2,15,-1]]) {
  let last;
  for (let i=0;i<=8;i++) {
    let row;
    for (let j=-1;j<=1;j++) {
      const xx=x+cx+j, zz=z+cz+d*i, levels=[];
      for (let h=-9;h<=2;h++) if (floor(block(xx,y+h,zz))) levels.push(h);
      if (levels.length!==1) { issues.push({side,i,j,problem:'floor',levels}); continue; }
      const h=levels[0];
      if (row!==undefined && row!==h) issues.push({side,i,j,problem:'cross-grade'});
      row=h;
      for (let k=1;k<=3;k++) if (!clear(block(xx,y+h+k,zz))) issues.push({side,i,j,problem:'headroom',k});
      for (let k=1;k<=16;k++) if (!support(block(xx,y+h-k,zz))) {
        issues.push({side,i,j,problem:'support',k}); break;
      }
    }
    if (row!==undefined && last!==undefined && Math.abs(row-last)>1) issues.push({side,i,problem:'step'});
    last=row;
  }
}
console.log({columns:54,issues:issues.length,examples:issues.slice(0,12)});
if (issues.length) process.exitCode=1;
