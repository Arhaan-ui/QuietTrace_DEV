// Inspect saved block states in a stopped disposable world. This is not a cart traversal test.
const { createReader } = require('./read-world-blocks.cjs');
const { readMarkers } = require('./read-world-entities.cjs');
const world = process.argv[2];
if (!world) throw new Error('Usage: node tests/check-saved-rails.cjs <stopped-world>');
const block = createReader(world), markers = readMarkers(world);
const tags = ['crossroads','dormitory','relay_exchange','pressure_works','copy_vault','switchyard',
  'carriage_hall','freight_lift','signal_lab','surveyor_infirmary','false_platform',
  'flood_gauge_hall','fifth_ledger','last_underground_terminus'];
const sites = tags.map(tag => {
  const found = markers.filter(m => m.tags.includes(`qt_${tag}`));
  if (found.length !== 1) throw new Error(`${tag}: expected one saved marker, got ${found.length}`);
  return found[0].pos.map(Math.floor);
});
let problems = 0;
const shapeDirs = {
  east_west: ['e','w'], north_south: ['n','s'], north_east: ['n','e'],
  north_west: ['n','w'], south_east: ['s','e'], south_west: ['s','w'],
  ascending_east: ['e','w'], ascending_west: ['e','w'],
  ascending_north: ['n','s'], ascending_south: ['n','s']
};
const direction = ([x,z],[nx,nz]) => nx>x?'e':nx<x?'w':nz>z?'s':'n';
for (let i = 1; i < sites.length; i++) {
  const [sx, sy, sz] = sites[i-1], [dx, dy, dz] = sites[i];
  const points = [];
  if (sz !== dz && i <= 8) {
    for (let x=sx+48; x<dx-400; x++) points.push([x,sz]);
    const step = dz>sz ? 1 : -1;
    for (let z=sz; z!==dz+step; z+=step) points.push([dx-400,z]);
    for (let x=dx-399; x<=dx-49; x++) points.push([x,dz]);
  } else for (let x=sx+48; x<=dx-49; x++) points.push([x,dz]);
  let missing = 0, obstructed = 0, wrongShape = 0;
  const examples = [];
  for (const [index,[x,z]] of points.entries()) {
    const required = [];
    if (index > 0) required.push(direction(points[index], points[index-1]));
    if (index+1 < points.length) required.push(direction(points[index], points[index+1]));
    const candidates = [];
    for (let y=Math.min(sy,dy)+1; y<=Math.max(sy,dy)+2; y++) {
      const state = block(x,y,z) || '';
      if (/^minecraft:(rail|powered_rail|detector_rail)(\[|$)/.test(state)) {
        const shape = state.match(/shape=([a-z_]+)/)?.[1] || 'north_south';
        candidates.push({ y, fits: required.every(d => (shapeDirs[shape] || []).includes(d)) });
      }
    }
    // A separate tunnel can cross the same X/Z at another elevation.
    const railY = (candidates.find(c => c.fits) || candidates[0])?.y;
    if (railY === undefined) { missing++; if (examples.length<3) examples.push([x,z,'missing']); continue; }
    const state = block(x,railY,z), shape = state.match(/shape=([a-z_]+)/)?.[1] || 'north_south';
    const dirs = shapeDirs[shape] || [];
    if ((index>0 && !dirs.includes(direction(points[index],points[index-1]))) ||
        (index+1<points.length && !dirs.includes(direction(points[index],points[index+1])))) {
      wrongShape++; if (examples.length<3) examples.push([x,z,shape]);
    }
    const clear = y => /^minecraft:(air|cave_air)(\[|$)/.test(block(x,y,z) || '');
    if (!clear(railY+1) || !clear(railY+2)) { obstructed++; if (examples.length<3) examples.push([x,z,'headroom']); }
  }
  console.log(`${tags[i-1]} -> ${tags[i]}: ${points.length} positions, ${missing} missing, ${obstructed} obstructed, ${wrongShape} misaligned`, examples);
  problems += missing + obstructed + wrongShape;
}
if (problems) process.exitCode = 1;
