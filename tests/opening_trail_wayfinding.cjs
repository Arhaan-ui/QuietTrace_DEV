const assert = require('node:assert/strict');
const fs = require('node:fs');

const root = 'data/quiet_trace/function/';
const read = name => fs.readFileSync(root + name + '.mcfunction', 'utf8');

// Replay the real install and repair builder calls. Unknown terrain is not
// relevant to this bounded fixture; only literal authored block writes apply.
function replay(entries) {
  const cells = new Map();
  const visited = [];
  function run(name, depth = 0) {
    assert(depth < 12, `unexpected recursive builder call at ${name}`);
    visited.push(name);
    for (const line of read(name).split(/\r?\n/)) {
      if (!line || line.startsWith('#')) continue;
      const call = line.match(/^function quiet_trace:(\S+)$/);
      if (call) { run(call[1], depth + 1); continue; }
      const [op, ...args] = line.split(/\s+/);
      if (op !== 'setblock' && op !== 'fill') continue;
      const coordCount = op === 'fill' ? 6 : 3;
      const coords = args.slice(0, coordCount).map(token => Number(token.slice(1)));
      assert.equal(coords.length, coordCount, `${name}: malformed relative placement ${line}`);
      const block = args.slice(coordCount).join(' ');
      if (op === 'setblock') {
        cells.set(coords.join(','), block);
        continue;
      }
      const [x0, y0, z0, x1, y1, z1] = coords;
      for (let x = Math.min(x0, x1); x <= Math.max(x0, x1); x++)
        for (let y = Math.min(y0, y1); y <= Math.max(y0, y1); y++)
          for (let z = Math.min(z0, z1); z <= Math.max(z0, z1); z++)
            cells.set(`${x},${y},${z}`, block);
    }
  }
  for (const entry of Array.isArray(entries) ? entries : [entries]) run(entry);
  return { cells, visited };
}

const markers = [
  { id: 1, title: 'FIRST MARK', onward: 'SAME BEARING' },
  { id: 2, title: 'SECOND MARK', onward: 'KEEP THIS LINE' },
  { id: 3, title: 'THIRD MARK', onward: 'MARKED ENTRY' }
];

for (const marker of markers) {
  const install = replay(`install/place/${marker.id}`);
  assert(install.visited.includes(`sites/trail/${['', 'one', 'two', 'three'][marker.id]}`),
    `installer stage ${marker.id} reaches the real cairn builder`);

  const repair = replay([
    `sites/trail/${['', 'one', 'two', 'three'][marker.id]}`,
    `sites/trail/upgrade_${['', 'one', 'two', 'three'][marker.id]}`
  ]);
  for (const [path, built] of [['installation', install], ['marker repair', repair]]) {
    assert.equal(built.cells.get('2,0,0'), 'minecraft:polished_andesite',
      `${path} gives marker ${marker.id}'s local instruction sign a stable footing`);
    const sign = built.cells.get('2,1,0') || '';
    assert.match(sign, /^minecraft:spruce_sign\[rotation=4,waterlogged=false\]/,
      `${path} places marker ${marker.id}'s instruction where an arriving player can read it`);
    assert.match(sign, /has_glowing_text:1b/,
      `${path} highlights marker ${marker.id}'s control instruction in yellow`);
    assert.match(sign, new RegExp(marker.title));
    assert.match(sign, /STEP ON PLATE/,
      `${path} identifies the physical control at marker ${marker.id}`);
    assert.equal((sign.match(/STEP ON PLATE/g) || []).length, 2,
      `${path} keeps marker ${marker.id}'s control instruction readable from both approach directions`);
    assert.match(sign, new RegExp(marker.onward));
    assert.match(built.cells.get('1,1,0') || '', /^minecraft:stone_pressure_plate/,
      `${path} preserves marker ${marker.id}'s existing progression control`);
  }
}

console.log('Opening cairn controls are locally labeled through both installation and marker repair builders.');
