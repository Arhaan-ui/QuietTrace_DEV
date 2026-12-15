// Check the four late surface links in a stopped disposable world.
const { createReader } = require('./read-world-blocks.cjs');
const { readMarkers } = require('./read-world-entities.cjs');
const world = process.argv[2];
if (!world) throw new Error('Usage: node tests/check-saved-surface-rails.cjs <stopped-world>');
const block = createReader(world), markers = readMarkers(world);
const names = ['last_underground_terminus','return_beacon','relay_hamlet','mirror_observatory','last_survey_gate'];
const sites = names.map(name => {
  const found = markers.filter(m => m.tags.includes('qt_' + name));
  if (found.length !== 1) throw new Error(name + ': expected one marker');
  return found[0].pos.map(Math.floor);
});
const rail = s => /^minecraft:(rail|powered_rail)(\[|$)/.test(s || '');
const clear = s => /^minecraft:(air|cave_air|light)(\[|$)/.test(s || '');
for (let i = 1; i < sites.length; i++) {
  const [sx,sy,sz] = sites[i-1], [dx,dy,dz] = sites[i];
  if (sz !== dz) throw new Error('Surface link requires a shared Z datum');
  let missing = 0, blocked = 0;
  const startY = i === 1 ? sy + 40 : sy;
  for (let x = sx+49; x <= dx-49; x++) {
    let y;
    for (let k = Math.min(startY,dy)-1; k <= Math.max(startY,dy)+1; k++)
      if (rail(block(x,k,dz))) { y = k; break; }
    if (y === undefined) { missing++; continue; }
    if (!clear(block(x,y+1,dz)) || !clear(block(x,y+2,dz))) blocked++;
  }
  console.log(names[i-1] + ' -> ' + names[i], { missing, blocked });
  if (missing || blocked) process.exitCode = 1;
}
