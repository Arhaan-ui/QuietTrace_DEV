const assert = require('node:assert/strict')
const fs = require('node:fs')
const { read } = require('./geometry.cjs')
const campaignLayout = require('../tools/campaign-layout.json')

const sites = ['last_survey_gate', 'mirror_observatory', 'relay_hamlet', 'return_beacon']
const foundationCalls = [0, 1, 2, 3].map(i => `function quiet_trace:sites/shared/monument_foundation_${i}`)
const foundationFiles = [0, 1, 2, 3].map(i => `sites/shared/monument_foundation_${i}`)
let maxFill = 0
for (const file of foundationFiles) for (const line of read(file).split(/\r?\n/).filter(Boolean)) {
  const match = line.match(/^fill ~(-?\d*) ~(-?\d*) ~(-?\d*) ~(-?\d*) ~(-?\d*) ~(-?\d*) /)
  assert(match, `${file}: expected literal fill`)
  const [, x0, y0, z0, x1, y1, z1] = match.map(Number)
  const volume = (Math.abs(x1 - x0) + 1) * (Math.abs(y1 - y0) + 1) * (Math.abs(z1 - z0) + 1)
  maxFill = Math.max(maxFill, volume)
  assert.equal(line.split(' ').at(-1), 'minecraft:cobbled_deepslate', `${file}: preserve foundation material`)
}
assert(maxFill <= 8192, `foundation slice ${maxFill} exceeds per-command target`)
const cells = new Set()
for (const file of foundationFiles) {
  for (const line of read(file).split(/\r?\n/).filter(Boolean)) {
    const match = line.match(/^fill ~(-?\d*) ~(-?\d*) ~(-?\d*) ~(-?\d*) ~(-?\d*) ~(-?\d*) minecraft:cobbled_deepslate$/)
    assert(match, `${file}: expected a literal cobbled-deepslate fill`)
    const [, x0, y0, z0, x1, y1, z1] = match.map(Number)
    for (let x = Math.min(x0, x1); x <= Math.max(x0, x1); x++)
      for (let y = Math.min(y0, y1); y <= Math.max(y0, y1); y++)
        for (let z = Math.min(z0, z1); z <= Math.max(z0, z1); z++) {
          const key = `${x},${y},${z}`
          assert(!cells.has(key), `foundation slices overlap at ${key}`)
          cells.add(key)
        }
  }
}
assert.equal(cells.size, 73 * 6 * 49, 'slices reproduce the complete contiguous slab volume')
for (let x = -36; x <= 36; x++) for (let y = -6; y <= -1; y++) for (let z = -24; z <= 24; z++)
  assert(cells.has(`${x},${y},${z}`), `foundation gap at ${x},${y},${z}`)

for (const site of sites) {
  const lines = read(`sites/${site}/build`).split(/\r?\n/)
  assert(!lines.includes('fill ~-36 ~-6 ~-24 ~36 ~-1 ~24 minecraft:cobbled_deepslate'), `${site}: old oversized fill removed`)
  const positions = foundationCalls.map(line => lines.indexOf(line))
  assert(positions.every(index => index >= 0), `${site}: all slices called`)
  assert.deepEqual(positions, [...positions].sort((a, b) => a - b), `${site}: slices stay ordered`)

  const stage = campaignLayout.sites.find(entry => entry.builder === site)?.stage
  assert(Number.isInteger(stage), `${site}: canonical stage exists`)
  const root = 'data/quiet_trace/function/geography/campaign/generated/construct_part'
  const parts = fs.readdirSync(root)
    .filter(name => new RegExp(`^${stage}_\\d+\\.mcfunction$`).test(name))
    .map(name => [name, fs.readFileSync(`${root}/${name}`, 'utf8')])
  const found = parts.flatMap(([name, text]) => text.split(/\r?\n/).filter(line => foundationCalls.includes(line)).map(line => [name, line]))
  assert.deepEqual(found.map(([, line]) => line), foundationCalls, `${site}: generated calls preserve slice order`)
  assert.equal(new Set(found.map(([name]) => name)).size, foundationCalls.length,
    `${site}: each slice is a separate campaign step`)
}
console.log(`Shared monumental foundation passed: largest fill ${maxFill}; ${sites.length} builders preserve a continuous slab.`)
