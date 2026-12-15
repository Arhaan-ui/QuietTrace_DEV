// Read saved Paper/Java overworld blocks without changing the world.
// Usage: node tests/read-world-blocks.cjs <world-directory> <x> <y> <z> [...]
const fs = require('node:fs');
const path = require('node:path');
const zlib = require('node:zlib');

function readNbt(buffer) {
  let offset = 0;
  const byte = () => buffer.readUInt8(offset++);
  const short = () => { const v = buffer.readInt16BE(offset); offset += 2; return v; };
  const int = () => { const v = buffer.readInt32BE(offset); offset += 4; return v; };
  const string = () => {
    const length = buffer.readUInt16BE(offset);
    offset += 2;
    const v = buffer.toString('utf8', offset, offset + length);
    offset += length;
    return v;
  };
  function value(type) {
    switch (type) {
      case 1: return buffer.readInt8(offset++);
      case 2: return short();
      case 3: return int();
      case 4: { const v = buffer.readBigInt64BE(offset); offset += 8; return v; }
      case 5: { const v = buffer.readFloatBE(offset); offset += 4; return v; }
      case 6: { const v = buffer.readDoubleBE(offset); offset += 8; return v; }
      case 7: { const n = int(); const v = buffer.subarray(offset, offset + n); offset += n; return v; }
      case 8: return string();
      case 9: { const kind = byte(), n = int(); return Array.from({ length: n }, () => value(kind)); }
      case 10: {
        const v = {};
        for (let kind; (kind = byte()) !== 0;) { const name = string(); v[name] = value(kind); }
        return v;
      }
      case 11: { const n = int(); return Array.from({ length: n }, int); }
      case 12: {
        const n = int();
        return Array.from({ length: n }, () => { const v = buffer.readBigUInt64BE(offset); offset += 8; return v; });
      }
      default: throw new Error('Unsupported NBT type ' + type);
    }
  }
  const type = byte();
  string();
  return value(type);
}

function createReader(world) {
  const regionDir = path.join(world, 'dimensions', 'minecraft', 'overworld', 'region');
  const regions = new Map(), chunks = new Map();
  const mod = (a, b) => ((a % b) + b) % b;
  function chunk(cx, cz) {
    const key = cx + ',' + cz;
    if (chunks.has(key)) return chunks.get(key);
    const rx = Math.floor(cx / 32), rz = Math.floor(cz / 32);
    const region = path.join(regionDir, `r.${rx}.${rz}.mca`);
    if (!regions.has(region)) regions.set(region, fs.existsSync(region) ? fs.readFileSync(region) : null);
    const data = regions.get(region);
    if (!data) return null;
    const index = mod(cx, 32) + 32 * mod(cz, 32);
    const start = data.readUIntBE(index * 4, 3) * 4096;
    if (!start) return null;
    const length = data.readUInt32BE(start), compression = data[start + 4];
    const compressed = data.subarray(start + 5, start + 4 + length);
    const nbt = compression === 2 ? zlib.inflateSync(compressed)
      : compression === 1 ? zlib.gunzipSync(compressed)
      : compression === 3 ? compressed : null;
    if (!nbt) throw new Error('Unsupported chunk compression ' + compression);
    const result = readNbt(nbt);
    chunks.set(key, result);
    return result;
  }
  return function block(x, y, z) {
    const c = chunk(Math.floor(x / 16), Math.floor(z / 16));
    if (!c) return null;
    const section = (c.sections || []).find(s => s.Y === Math.floor(y / 16));
    const states = section?.block_states;
    if (!states?.palette?.length) return 'minecraft:air';
    const palette = states.palette;
    const describe = state => {
      // Recent Java versions use compact id/properties or an empty key for a bare block ID.
      if (typeof state === 'string') return state;
      const name = state.id ?? state.Name ?? state[''];
      if (!name) throw new Error('Unknown block state encoding ' + JSON.stringify(state));
      const props = Object.entries(state.properties || state.Properties || {}).map(([k, v]) => k + '=' + v).join(',');
      return name + (props ? '[' + props + ']' : '');
    };
    if (palette.length === 1) return describe(palette[0]);
    const bits = Math.max(4, Math.ceil(Math.log2(palette.length)));
    const perLong = Math.floor(64 / bits);
    const index = (mod(y, 16) * 16 + mod(z, 16)) * 16 + mod(x, 16);
    const packed = states.data[Math.floor(index / perLong)];
    const entry = Number((packed >> BigInt((index % perLong) * bits)) & ((1n << BigInt(bits)) - 1n));
    const state = palette[entry];
    if (!state) throw new Error('Invalid block palette index ' + entry);
    return describe(state);
  };
}

module.exports = { createReader, readNbt };
if (require.main === module) {
  const [world, ...coords] = process.argv.slice(2);
  if (!world || !coords.length || coords.length % 3 || coords.some(v => !/^-?\d+$/.test(v))) {
    throw new Error('Usage: node tests/read-world-blocks.cjs <world> <x> <y> <z> [...]');
  }
  const block = createReader(world);
  for (let i = 0; i < coords.length; i += 3) {
    const [x, y, z] = coords.slice(i, i + 3).map(Number);
    console.log(x, y, z, block(x, y, z) ?? '(chunk not saved)');
  }
}
