const assert = require('node:assert/strict')
const fs = require('node:fs')
const layout = require('../tools/campaign-layout.json')

const root = 'data/quiet_trace/function/'
const read = name => fs.readFileSync(`${root}${name}.mcfunction`, 'utf8')
const build = read('sites/signal_lab/build')
const wayfinding = read('sites/signal_lab/wayfinding')
const scan = read('sites/interact_scan')

const controls = [
  { x: -8, label: '1 / SHORT', cue: 'First control', after: 'Then medium' },
  { x: 0, label: '2 / MEDIUM', cue: 'After short', after: 'Then long' },
  { x: 8, label: '3 / LONG', cue: 'After medium', after: 'South key' }
]

for (const { x, label, cue, after } of controls) {
  const button = `setblock ~${x} ~1 ~9 minecraft:stone_button[face=floor,facing=north,powered=false]`
  assert(build.includes(button), `preserve the ${label} control at its original position`)
  assert(build.includes(`setblock ~${x} ~3 ~6 minecraft:oxidized_copper_bulb[lit=false,powered=false]`),
    `${label} retains its response lamp`)
  assert(build.includes(`fill ~${x - 1} ~2 ~6 ~${x + 1} ~2 ~6 minecraft:polished_andesite`),
    `${label} retains its supported local backplate`)

  const sign = wayfinding.split(/\r?\n/).find(line =>
    line.startsWith(`setblock ~${x} ~2 ~7 minecraft:dark_oak_wall_sign[facing=south]`))
  assert(sign, `${label} has a sign behind its button, facing the approach`)
  for (const phrase of [label, cue, 'Tap once', after])
    assert(sign.includes(`"${phrase}"`), `${label} label includes ${JSON.stringify(phrase)}`)
  assert(sign.includes('color:"yellow"') && sign.includes('has_glowing_text:1b'),
    `${label} uses the established glowing-yellow control language`)
}

for (const [x, suffix] of [[-8, 'short'], [0, 'medium'], [8, 'long']]) {
  assert(scan.includes(`if block ~${x} ~1 ~9 minecraft:stone_button[powered=true] run function quiet_trace:story/mechanism/signal_${suffix}`),
    `${suffix} label is attached to the actual ${suffix} input`)
}
assert(scan.includes('if block ~0 ~1 ~13 minecraft:stone_button[powered=true] run function quiet_trace:story/interaction/signal_lab'),
  'the separate south confirmation button retains its canonical interaction')

assert(wayfinding.includes('Short > medium') && wayfinding.includes('Then long') &&
  wayfinding.includes('South key to confirm'), 'the existing sequence plaque remains intact')
assert(wayfinding.includes('CONFIRM') && wayfinding.includes('After all 3') &&
  wayfinding.includes('Press once'), 'the separate confirmation key remains clearly labeled')
assert(build.includes('function quiet_trace:sites/signal_lab/wayfinding'),
  'the canonical Signal Laboratory builder invokes the labels')

const stage = layout.sites.find(site => site.builder === 'signal_lab')?.stage
assert(Number.isInteger(stage), 'Signal Laboratory has a generated campaign stage')
const parts = fs.readdirSync(`${root}geography/campaign/generated/construct_part`)
  .filter(name => new RegExp(`^${stage}_\\d+\\.mcfunction$`).test(name))
  .filter(name => fs.readFileSync(`${root}geography/campaign/generated/construct_part/${name}`, 'utf8')
    .includes('function quiet_trace:sites/signal_lab/wayfinding'))
assert.equal(parts.length, 1, 'the labels are included once in the staged campaign build')

console.log('Signal Laboratory controls retain their sequence and now have supported, approach-facing local labels.')
