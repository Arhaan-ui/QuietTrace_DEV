const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const root = path.resolve(__dirname, '..');
const functionsRoot = path.join(root, 'data', 'quiet_trace', 'function');
const galleryPath = path.join(functionsRoot, 'sites', 'archive', 'sorting_gallery.mcfunction');
const obsolete = [];

function inspect(directory) {
  for (const entry of fs.readdirSync(directory, { withFileTypes: true })) {
    const file = path.join(directory, entry.name);
    if (entry.isDirectory()) inspect(file);
    else if (entry.isFile() && file.endsWith('.mcfunction')) {
      const lines = fs.readFileSync(file, 'utf8').split(/\r?\n/);
      lines.forEach((line, index) => {
        if (/\bminecraft:chain(?=\s|\[|$)/.test(line)) obsolete.push(`${path.relative(root, file)}:${index + 1}`);
      });
    }
  }
}

inspect(functionsRoot);
assert.deepEqual(obsolete, [], `Minecraft 26.3 no longer registers the old block ID: ${obsolete.join(', ')}`);
assert.match(fs.readFileSync(galleryPath, 'utf8'), /minecraft:iron_chain\[axis=y\]/,
  'the sorting gallery chain racks must use the registered 26.3 iron_chain block');

console.log('Minecraft 26.3 chain block IDs passed source registry regression checks.');
