// Read saved entity markers without opening or modifying a test world.
const fs = require('node:fs');
const path = require('node:path');
const zlib = require('node:zlib');
const { readNbt } = require('./read-world-blocks.cjs');

function readMarkers(world) {
  const dir = path.join(world, 'dimensions', 'minecraft', 'overworld', 'entities');
  const markers = [];
  for (const file of fs.readdirSync(dir).filter(f => /^r\.-?\d+\.-?\d+\.mca$/.test(f))) {
    const region = fs.readFileSync(path.join(dir, file));
    for (let i = 0; i < 1024; i++) {
      const offset = region.readUIntBE(i * 4, 3) * 4096;
      if (!offset) continue;
      const length = region.readUInt32BE(offset), compression = region[offset + 4];
      const data = region.subarray(offset + 5, offset + 4 + length);
      const nbt = compression === 2 ? zlib.inflateSync(data)
        : compression === 1 ? zlib.gunzipSync(data) : compression === 3 ? data : null;
      if (!nbt) throw new Error(`Unsupported entity compression ${compression}`);
      for (const entity of readNbt(nbt).Entities || []) {
        if (entity.id === 'minecraft:marker') markers.push({ pos: entity.Pos, tags: entity.Tags || [] });
      }
    }
  }
  return markers;
}

module.exports = { readMarkers };
if (require.main === module) {
  if (!process.argv[2]) throw new Error('Usage: node tests/read-world-entities.cjs <stopped-world>');
  console.log(JSON.stringify(readMarkers(process.argv[2]).filter(m => m.tags.includes('qt_site')), null, 2));
}
