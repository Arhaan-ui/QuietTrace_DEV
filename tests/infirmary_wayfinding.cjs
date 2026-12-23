const assert = require('node:assert/strict')
const fs = require('node:fs')
const layout = require('../tools/campaign-layout.json')

const root = 'data/quiet_trace/function/'
const read = name => fs.readFileSync(`${root}${name}.mcfunction`, 'utf8')
const build = read('sites/surveyor_infirmary/build')
const wayfinding = read('sites/surveyor_infirmary/wayfinding')
const scan = read('sites/interact_scan')
const charts = [
  { name: 'NW', x: -12, z: -11, signX: -13, rotation: 12, fn: 'infirmary_nw' },
  { name: 'NE', x: 12, z: -11, signX: 13, rotation: 4, fn: 'infirmary_ne' },
  { name: 'SW', x: -12, z: 9, signX: -13, rotation: 12, fn: 'infirmary_sw' },
  { name: 'SE', x: 12, z: 9, signX: 13, rotation: 4, fn: 'infirmary_se' }
]

for (const { name, x, z, signX, rotation, fn } of charts) {
  assert(build.includes(`setblock ~${x} ~2 ~${z} minecraft:stone_button[face=floor,facing=north,powered=false]`),
    `${name} retains its bedside key`)
  const plinth = `fill ~${signX < 0 ? -13 : 11} ~1 ~${z - 1} ~${signX < 0 ? -11 : 13} ~1 ~${z + 1} minecraft:polished_blackstone_bricks`
  assert(build.includes(plinth), `${name} plaque stands on its authored bedside plinth`)
  const sign = wayfinding.split(/\r?\n/).find(line =>
    line.startsWith(`setblock ~${signX} ~2 ~${z} minecraft:dark_oak_sign[rotation=${rotation}]`))
  assert(sign, `${name} has a local plaque beside, not over, its key`)
  for (const phrase of [`${name} CHART`, 'Press key once', 'Any order'])
    assert(sign.includes(`"${phrase}"`), `${name} plaque includes ${JSON.stringify(phrase)}`)
  assert(sign.includes('color:"yellow"') && sign.includes('has_glowing_text:1b'),
    `${name} plaque uses the established yellow control language`)
  assert(scan.includes(`if block ~${x} ~2 ~${z} minecraft:stone_button[powered=true] run function quiet_trace:story/mechanism/${fn}`),
    `${name} plaque maps to its actual bedside handler`)
}

assert(wayfinding.includes('READ FOUR CHARTS') && wayfinding.includes('Bedside keys') &&
  wayfinding.includes('Any order') && wayfinding.includes('Then recorder'),
  'the site-wide any-order instruction remains intact')
assert(scan.includes('if block ~0 ~2 ~14 minecraft:stone_button[powered=true] run function quiet_trace:story/interaction/surveyor_infirmary'),
  'the separate recorder key remains unchanged')
assert(build.includes('function quiet_trace:sites/surveyor_infirmary/wayfinding'),
  'the canonical builder invokes bedside labels')

const stage = layout.sites.find(site => site.builder === 'surveyor_infirmary')?.stage
assert(Number.isInteger(stage), 'Surveyor\'s Infirmary has a generated campaign stage')
const parts = fs.readdirSync(`${root}geography/campaign/generated/construct_part`)
  .filter(name => new RegExp(`^${stage}_\\d+\\.mcfunction$`).test(name))
  .filter(name => fs.readFileSync(`${root}geography/campaign/generated/construct_part/${name}`, 'utf8')
    .includes('function quiet_trace:sites/surveyor_infirmary/wayfinding'))
assert.equal(parts.length, 1, 'bedside labels are included once in staged campaign construction')

console.log('Surveyor’s Infirmary chart plaques map to the four real keys; any-order reading and separate recorder remain intact.')
