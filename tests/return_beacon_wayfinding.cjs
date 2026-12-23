const assert = require('node:assert/strict')
const fs = require('node:fs')
const layout = require('../tools/campaign-layout.json')

const root = 'data/quiet_trace/function/'
const read = name => fs.readFileSync(`${root}${name}.mcfunction`, 'utf8')
const build = read('sites/return_beacon/build')
const wayfinding = read('sites/return_beacon/wayfinding')
const scan = read('sites/interact_scan')

const bearings = [
  { name: 'NW', x: -17, z: -13, signX: -19, rotation: 12, cue: 'beacon_nw' },
  { name: 'NE', x: 17, z: -13, signX: 19, rotation: 4, cue: 'beacon_ne' },
  { name: 'SW', x: -17, z: 13, signX: -19, rotation: 12, cue: 'beacon_sw' },
  { name: 'SE', x: 17, z: 13, signX: 19, rotation: 4, cue: 'beacon_se' }
]

for (const { name, x, z, signX, rotation, cue } of bearings) {
  assert(build.includes(`setblock ~${x} ~1 ~${z} minecraft:lever[face=floor,facing=north,powered=false]`),
    `${name} retains its original lever`)
  const minZ = Math.min(z - 2, z + 2)
  const maxZ = Math.max(z - 2, z + 2)
  assert(build.includes(`fill ~${signX < 0 ? -19 : 15} ~0 ~${minZ} ~${signX < 0 ? -15 : 19} ~0 ~${maxZ} minecraft:cut_copper`),
    `${name} label position has a supported copper plinth`)
  const sign = wayfinding.split(/\r?\n/).find(line =>
    line.startsWith(`setblock ~${signX} ~1 ~${z} minecraft:dark_oak_sign[rotation=${rotation}]`))
  assert(sign, `${name} has an inward-facing local plaque`)
  for (const phrase of [`${name} BEARING`, 'Raise once', 'Any order'])
    assert(sign.includes(`"${phrase}"`), `${name} plaque says ${JSON.stringify(phrase)}`)
  assert(sign.includes('color:"yellow"') && sign.includes('has_glowing_text:1b'),
    `${name} plaque uses glowing-yellow controls language`)
  assert(scan.includes(`if block ~${x} ~1 ~${z} minecraft:lever[powered=true] run function quiet_trace:story/mechanism/${cue}`),
    `${name} plaque identifies the actual ${cue} lever`)
}

assert(wayfinding.includes('FOUR BEARINGS') && wayfinding.includes('Raise all 4') &&
  wayfinding.includes('Any order') && wayfinding.includes('Then record'),
  'the shared instruction remains intact')
assert(build.includes('setblock ~0 ~1 ~20 minecraft:stone_button[face=floor,facing=north,powered=false]'),
  'the recorder stays separate from the four bearings')
assert(build.includes('function quiet_trace:sites/return_beacon/wayfinding'),
  'the canonical builder invokes the compass labels')

const stage = layout.sites.find(site => site.builder === 'return_beacon')?.stage
assert(Number.isInteger(stage), 'Return Beacon has a generated campaign stage')
const parts = fs.readdirSync(`${root}geography/campaign/generated/construct_part`)
  .filter(name => new RegExp(`^${stage}_\\d+\\.mcfunction$`).test(name))
  .filter(name => fs.readFileSync(`${root}geography/campaign/generated/construct_part/${name}`, 'utf8')
    .includes('function quiet_trace:sites/return_beacon/wayfinding'))
assert.equal(parts.length, 1, 'the compass plaques appear once in the staged campaign builder')

console.log('Return Beacon bearing plaques map to the four real levers; recorder and any-order behavior remain separate.')
