// Inspect a stopped disposable world. This checks block clearance, not player traversal.
const { createReader } = require('./read-world-blocks.cjs');
const { readMarkers } = require('./read-world-entities.cjs');
const world = process.argv[2];
if (!world) throw new Error('Usage: node tests/check-saved-crossroads.cjs <stopped-world>');
const found = readMarkers(world).filter(m => m.tags.includes('qt_crossroads'));
if (found.length !== 1) throw new Error('Expected exactly one Junction marker');
const [ox, oy, oz] = found[0].pos.map(Math.floor), block = createReader(world);
const pass = s => /^minecraft:(air|cave_air|light|rail|powered_rail|detector_rail|stone_pressure_plate)(\[|$)/.test(s || '');
const floor = s => !!s && !pass(s) && !/^minecraft:(water|lava|.*lantern|.*fence|.*wall)(\[|$)/.test(s);
const at = (x,y,z) => block(ox+x, oy+y, oz+z);
const valid = (x,y,z) => x >= -23 && x <= 3 && z >= -9 && z <= 19 &&
  y >= 1 && y <= 2 && floor(at(x,y-1,z)) && pass(at(x,y,z)) && pass(at(x,y+1,z));
const key = (x,y,z) => [x,y,z].join(',');
const queue = [[0,1,-5]], seen = new Set();
while (queue.length) {
  const [x,y,z] = queue.shift(), k = key(x,y,z);
  if (seen.has(k) || !valid(x,y,z)) continue;
  seen.add(k);
  for (const [dx,dz] of [[1,0],[-1,0],[0,1],[0,-1]])
    for (const ny of [1,2]) if (Math.abs(ny-y) <= 1) queue.push([x+dx,ny,z+dz]);
}
for (const [x,z] of [[-12,-6],[-21,-6],[-21,0],[-21,17],[-6,17],[-6,7],[-6,4],[-3,3]]) {
  const reached = [1,2].some(y => seen.has(key(x,y,z)));
  console.log(`Junction relative ${x}, ${z}: ${reached ? 'reachable' : 'blocked'}`);
  if (!reached) process.exitCode = 1;
}
