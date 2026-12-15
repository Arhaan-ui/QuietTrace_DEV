// Inspect the saved pedestrian approach in a stopped disposable Paper world.
const { createReader } = require('./read-world-blocks.cjs');
const { readMarkers } = require('./read-world-entities.cjs');
const world = process.argv[2];
if (!world) throw new Error('Usage: node tests/check-saved-approach.cjs <stopped-world>');
const markers = readMarkers(world);
const find = tag => {
  const found = markers.filter(m => m.tags.includes(tag));
  if (found.length !== 1) throw new Error(`${tag}: expected one marker, got ${found.length}`);
  return found[0].pos.map(Math.floor);
};
const [cx, cy, cz] = find('qt_crossroads');
const [lx, ly, lz] = find('qt_listening');
const dx = lx-cx+16, dz = lz-cz, lane = Math.min(-96,dz-24);
const total = -40-lane-dx+dz-lane, delta = ly-1-cy-39;
if ([dx,dz,lane,total].some(n => n % 8)) throw new Error('Unaligned approach');
const block = createReader(world);
let travel=0, bad=0;
const examples=[];
const legs = [
  { length:-40-lane, x:0, z:-40, vx:0, vz:-1 },
  { length:-dx, x:0, z:lane, vx:-1, vz:0 },
  { length:dz-lane, x:dx, z:lane, vx:0, vz:1 }
];
for (const leg of legs) {
  for (let cursor=0; cursor<leg.length; cursor+=8) {
    const y0=39+Math.floor(delta*travel/total);
    const y1=39+Math.floor(delta*(travel+8)/total);
    for (let i=0;i<8;i++) {
      const x=cx+leg.x+leg.vx*(cursor+i), z=cz+leg.z+leg.vz*(cursor+i);
      const y=cy+y0+Math.round(i*(y1-y0)/7);
      const floor=block(x,y,z);
      const clear = n => /^minecraft:(air|cave_air|light)(\[|$)/.test(block(x,n,z)||'');
      if (!/minecraft:(deepslate_bricks|deepslate_tiles|polished_deepslate|.*stairs)/.test(floor||'') ||
          !clear(y+1)||!clear(y+2)) {
        bad++;
        if (examples.length<12) examples.push({x,y,z,floor,above:block(x,y+1,z)});
      }
    }
    travel+=8;
  }
}
console.log({travel,total,invalidColumns:bad,examples});
if (bad || travel!==total) process.exitCode=1;
