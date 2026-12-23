// Run from the pack root with node tests/finale_silence.cjs.
// This checks the actual datapack timer and audio-ownership call path.
const assert = require('node:assert/strict')
const fs = require('node:fs')

const read = name => fs.readFileSync(`data/quiet_trace/function/${name}.mcfunction`, 'utf8')
const finale = read('story/finale/tick')
const activate = read('story/finale/activate')
const dispatch = read('audio/dispatch')
const pause = read('audio/pause_finale')
const resume = read('audio/resume_finale')
const play = read('audio/play')
const runtime = read('runtime/tick')
const second = read('clock/second')

assert.match(runtime, /execute if score #tick qt matches 20\.\. run function quiet_trace:clock\/second/,
  'runtime cadence invokes the finale clock once per twenty game ticks')
assert.match(second, /run function quiet_trace:story\/finale\/tick/,
  'the finale timer is advanced by the once-per-second clock path')

const sounds = [...finale.matchAll(/execute if score #finaltimer qt matches (\d+) run function quiet_trace:audio\/play/g)]
  .map(match => Number(match[1]))
assert.deepEqual(sounds, [1, 2, 3, 4, 7, 10, 12],
  'the four notes play first, then the response follows a full silent fifth beat')
assert.match(finale, /execute if score #finaltimer qt matches 5 run function quiet_trace:audio\/stop_owned/,
  'the fourth note is stopped at the fifth position')
assert.match(finale, /execute if score #finaltimer qt matches 5 run scoreboard players set #audio_silence qt 1/,
  'the shared sound guard starts at the fifth position')
assert.match(finale, /execute if score #finaltimer qt matches 7 run scoreboard players set #audio_silence qt 0/,
  'the shared sound guard releases before the separate response')
assert.match(finale, /execute if score #finaltimer qt matches 7 run function quiet_trace:events\/watcher\/finale/,
  'the post-interval watcher response is scheduled after the quiet boundary')
assert.match(finale, /execute if score #finaltimer qt matches 14 run scoreboard players set #ending qt 2/,
  'the finale keeps exclusive audio ownership through the complete response sequence')
assert.match(finale, /execute if score #ending qt matches 2 run scoreboard players set #audio_owner qt 0/,
  'audio ownership is released only after the finale has completed')
assert.match(activate, /scoreboard players set #audio_owner qt 2/,
  'the finale claims the shared audio owner before it begins')
assert.match(dispatch, /execute unless score #audio_owner qt matches 0 run return 0/,
  'ordinary queued and dispatched cues are blocked while the finale owns audio')
assert.match(play, /execute if score #audio_silence qt matches 1 run return 0/,
  'direct audio/play calls cannot bypass the protected silence')
assert.match(pause, /scoreboard players set #audio_silence qt 0/,
  'pausing an interrupted finale clears the global silence guard')
assert.match(resume, /scoreboard players set #audio_silence qt 0/,
  'resuming the finale begins outside the protected silence guard')

const functionRoot = 'data/quiet_trace/function'
const soundCommands = fs.readdirSync(functionRoot, { recursive: true })
  .filter(name => name.endsWith('.mcfunction'))
  .flatMap(name => fs.readFileSync(`${functionRoot}/${name}`, 'utf8').split(/\r?\n/)
    .map(line => ({ name: name.replaceAll('\\', '/'), line })))
  .filter(({ line }) => /\bplaysound\b/.test(line))
assert.deepEqual(soundCommands.map(({ name }) => name), ['audio/play.mcfunction'],
  'all authored playsound commands pass through the protected shared audio/play gate')

console.log('Finale protected silence and post-interval audio ownership passed.')
