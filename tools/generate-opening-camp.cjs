// Generate only the opening camp placement from its approved GenMC JSON.
// The display terrain has a shallow dirt base; the world placement instead
// measures the actual ground and fits each occupied column to its local profile.
const fs = require('node:fs');
const path = require('node:path');
const root = path.resolve(__dirname, '..');
const source = path.join(root, 'QT_BUILD_STAGE', 'final_datapack', 'opening_camp',
  'opening-camp-final-r8.json');
const destination = path.join(root, 'data', 'quiet_trace', 'function', 'sites', 'field_camp');
const input = JSON.parse(fs.readFileSync(source, 'utf8'));
const blocks = input.build.blocks;
const columns = new Map();
const relative = n => n === 0 ? '~' : '~' + n;
const position = (x, y, z) => [x, y, z].map(relative).join(' ');
const key = (x, z) => x + ',' + z;
const groundMaterials = new Set(['grass_block', 'coarse_dirt', 'podzol', 'dirt_path',
  'gravel', 'mossy_cobblestone']);
const prefix = state => state.startsWith('minecraft:') ? state : 'minecraft:' + state;
const transform = (x, y, z) => [x - 22, y - 3, z - 48];
const type = state => state.split('[')[0].replace(/^minecraft:/, '');

for (const block of blocks) {
  const [x, y, z, state] = block;
  const id = key(x, z);
  if (!columns.has(id)) columns.set(id, { x, z, cells: new Map() });
  columns.get(id).cells.set(y, state);
}

const geometry = [];
const terrain = [];
for (const column of columns.values()) {
  const { x, z, cells } = column;
  if (!cells.has(0)) {
    // A single canopy column reaches past the display substrate. Its exact
    // occupied leaves may be placed, but the land underneath is untouched.
    for (const [y, state] of cells) {
      if (type(state) !== 'spruce_leaves') throw new Error('Non-terrain column: ' + x + ',' + z);
      const [gx, gy, gz] = transform(x, y, z);
      geometry.push({ x: gx, y: gy, z: gz, state });
    }
    continue;
  }
  let surface = 0;
  while (type(cells.get(surface) || 'air') === 'dirt') surface++;
  const material = type(cells.get(surface) || 'air');
  if (surface < 1 || surface > 3 || !groundMaterials.has(material)) {
    throw new Error('Unexpected terrain column at ' + x + ',' + z + ': ' + material);
  }
  const boundary = [[1,0],[-1,0],[0,1],[0,-1]]
    .some(([dx,dz]) => !columns.has(key(x+dx,z+dz)));
  // Lift just the natural apron next to the field store, where an empty
  // border or doorstep needs a one-block transition to its finished floor.
  const apron = x >= 28 && x <= 37 && z >= 7 && z <= 17 &&
    (x === 28 || x === 37 || z === 7 || z === 16 || z === 17) &&
    !cells.has(3);
  const preparedSurface = apron ? Math.max(surface, 3) : surface;
  const [rx, ry, rz] = transform(x, preparedSurface, z);
  const highest = Math.max(...cells.keys());
  terrain.push({ x: rx, z: rz, ground: ry, top: Math.max(ry+2, highest-3),
    material, boundary, origin: false });
  for (const [y, state] of cells) {
    if (y <= surface) continue;
    const [gx, gy, gz] = transform(x, y, z);
    geometry.push({ x: gx, y: gy, z: gz, state });
  }
}

// The existing survey case, its activation plate and authored surroundings
// remain beside the new camp approach. Derive its actual column footprint
// and occupied heights from the original builder and finish functions.
const originDirectory = path.join(root, 'data', 'quiet_trace', 'function', 'sites');
const originSources = ['origin/build', 'details/origin', 'details/refine_origin',
  'details/patina_origin', 'details/extra_origin', 'details/ultra_origin'];
const originColumns = new Map();
function parseRelative(token) {
  if (!/^~(?:-?\d+)?$/.test(token)) throw new Error('Expected relative integer: ' + token);
  return Number(token.slice(1));
}
for (const name of originSources) {
  const lines = fs.readFileSync(path.join(originDirectory, name + '.mcfunction'), 'utf8').split(/\r?\n/);
  for (const line of lines) {
    const args = line.trim().split(/\s+/);
    if (args[0] !== 'fill' && args[0] !== 'setblock') continue;
    const a = args.slice(1, args[0] === 'fill' ? 7 : 4).map(parseRelative);
    if (args[0] === 'setblock') a.push(...a);
    for (let x = Math.min(a[0],a[3]); x <= Math.max(a[0],a[3]); x++) {
      for (let z = Math.min(a[2],a[5]); z <= Math.max(a[2],a[5]); z++) {
        const id = key(x,z);
        const top = Math.max(a[1],a[4],2,originColumns.get(id)?.top ?? 2);
        originColumns.set(id,{ x,z,ground:-1,top,material:'coarse_dirt',boundary:false,origin:true });
      }
    }
  }
}
for (const column of originColumns.values()) {
  column.boundary = [[1,0],[-1,0],[0,1],[0,-1]]
    .some(([dx,dz]) => !originColumns.has(key(column.x+dx,column.z+dz)));
}
terrain.push(...originColumns.values());
const all = new Map();
for (const column of terrain) {
  const id = key(column.x,column.z);
  if (all.has(id)) throw new Error('Camp overlaps the existing survey case at ' + id);
  all.set(id,column);
}

// Only read adjoining terrain, so steep cliff edges are rejected without
// flattening land outside either exact footprint.
const perimeter = new Map();
for (const column of terrain) {
  for (const [dx,dz] of [[1,0],[-1,0],[0,1],[0,-1]]) {
    const x=column.x+dx,z=column.z+dz,id=key(x,z);
    if (!all.has(id)) {
      const ground=column.ground;
      const previous=perimeter.get(id);
      if (!previous || Math.abs(previous.ground-ground)>1) perimeter.set(id,{x,z,ground});
    }
  }
}
const checkLine = (column, tolerance) => {
  const dy = column.ground + 1;
  return 'execute if score #opening_fit qt matches 1 positioned ' + position(column.x,0,column.z) +
    ' run function quiet_trace:sites/field_camp/check_column {dy:' + dy +
    ',min:' + (-tolerance) + ',max:' + tolerance + '}';
};
const preflight = terrain.map(column => checkLine(column, column.boundary ? 1 : 3));
for (const column of perimeter.values()) preflight.push(checkLine(column,1));
const prepare = [];
for (const column of terrain) {
  const {x,z,ground,top,material} = column;
  // Three supported layers are sufficient after the bounded preflight.
  // This fill is single-column and avoids replacing already-solid terrain.
  const below = position(x,ground-3,z), support = position(x,ground-1,z);
  prepare.push('fill ' + below + ' ' + support + ' minecraft:dirt replace #quiet_trace:campaign_foundation_fillable');
  prepare.push('fill ' + below + ' ' + support + ' minecraft:dirt replace #minecraft:logs');
  prepare.push('fill ' + below + ' ' + support + ' minecraft:dirt replace #minecraft:leaves');
  prepare.push('fill ' + position(x,ground+1,z) + ' ' + position(x,top,z) + ' minecraft:air');
  prepare.push('setblock ' + position(x,ground,z) + ' ' + prefix(material));
}
geometry.sort((a,b)=>a.y-b.y || a.z-b.z || a.x-b.x);
const blocksLines = geometry.map(block => 'setblock ' + position(block.x,block.y,block.z) + ' ' + prefix(block.state));
const write = (name, lines) => {
  fs.writeFileSync(path.join(destination,name+'.mcfunction'),
    '# Generated by tools/generate-opening-camp.cjs from the approved camp export.\n'+lines.join('\n')+'\n');
};
write('check_footprint',preflight);
write('prepare_footprint',prepare);
write('approved_geometry',blocksLines);
console.log(JSON.stringify({exportBlocks:blocks.length,terrainColumns:terrain.length-originColumns.size,originColumns:originColumns.size,
  perimeterReads:perimeter.size,geometryBlocks:geometry.length,preflightCommands:preflight.length,
  prepCommands:prepare.length}));
