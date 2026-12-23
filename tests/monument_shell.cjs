const assert = require('node:assert/strict')
const fs = require('node:fs')
const { model, read } = require('./geometry.cjs')
const campaignLayout = require('../tools/campaign-layout.json')

const shellCalls = [
  ...[0, 1, 2, 3, 4].map(i => `function quiet_trace:sites/shared/monument_shell_${i}`),
  'function quiet_trace:sites/shared/monument_shell_seams'
]
const shellFiles = [
  ...[0, 1, 2, 3, 4].map(i => `sites/shared/monument_shell_${i}`),
  'sites/shared/monument_shell_seams'
]
const maximumFill = 8192
let largestFill = 0

for (const file of shellFiles) {
  for (const line of read(file).split(/\r?\n/).filter(Boolean)) {
    const match = line.match(/^fill ~(-?\d+) ~(-?\d+) ~(-?\d+) ~(-?\d+) ~(-?\d+) ~(-?\d+) /)
    assert(match, `${file}: expected literal relative fill`)
    const [, x0, y0, z0, x1, y1, z1] = match.map(Number)
    const volume = (Math.abs(x1 - x0) + 1) * (Math.abs(y1 - y0) + 1) * (Math.abs(z1 - z0) + 1)
    largestFill = Math.max(largestFill, volume)
  }
}
assert(largestFill <= maximumFill, `monument shell fill ${largestFill} exceeds ${maximumFill}`)

for (const site of ['surveyor_infirmary', 'false_platform', 'fifth_ledger']) {
  const build = read(`sites/${site}/build`).split(/\r?\n/)
  assert(!build.includes('fill ~-28 ~1 ~-20 ~28 ~11 ~20 minecraft:deepslate_bricks hollow'),
    `${site}: unbounded shell command has been removed`)
  const positions = shellCalls.map(call => build.indexOf(call))
  assert(positions.every(index => index >= 0), `${site}: all shell batches are called`)
  assert.deepEqual(positions, [...positions].sort((a, b) => a - b), `${site}: shell batches remain ordered`)
  assert(positions[5] < build.indexOf('fill ~-28 ~11 ~-20 ~28 ~11 ~20 minecraft:deepslate_tiles'),
    `${site}: shell seams clear before the roof cap`)

  const layout = model(site)
  for (const [x, z] of [[-28, 8], [28, -8], [0, -20], [0, 20]]) {
    assert.equal(layout.get(x, 5, z), 'deepslate_bricks', `${site}: continuous shell wall at ${x},5,${z}`)
  }
  for (const y of [2, 3, 4, 5, 6, 7, 8, 9, 10])
    assert.equal(layout.get(0, y, 0), 'air', `${site}: shell interior open at y=${y}`)
  assert.equal(layout.get(0, 11, 0), 'deepslate_tiles', `${site}: roof cap preserved`)

  const stage = campaignLayout.sites.find(entry => entry.builder === site)?.stage
  assert(Number.isInteger(stage), `${site}: canonical campaign stage exists`)
  const partDirectory = 'data/quiet_trace/function/geography/campaign/generated/construct_part'
  const parts = fs.readdirSync(partDirectory)
    .filter(name => new RegExp(`^${stage}_\\d+\\.mcfunction$`).test(name))
    .sort((a, b) => Number(a.match(/_(\d+)\.mcfunction$/)[1]) - Number(b.match(/_(\d+)\.mcfunction$/)[1]))
    .map(name => [name, fs.readFileSync(`${partDirectory}/${name}`, 'utf8')])
  const found = parts.flatMap(([name, text]) => text.split(/\r?\n/).filter(line => shellCalls.includes(line)).map(line => [name, line]))
  assert.deepEqual(found.map(([, line]) => line), shellCalls, `${site}: campaign dispatcher preserves ordered shell calls`)
  assert.equal(new Set(found.map(([name]) => name)).size, shellCalls.length,
    `${site}: each shell operation is isolated in its own construction step`)
  assert.equal(parts.length > 0, true, `${site}: generated stage ${stage} exists`)
}

console.log(`Shared monumental shell passed: largest fill ${largestFill}; 3 builders, exact seams and generated order verified.`)
