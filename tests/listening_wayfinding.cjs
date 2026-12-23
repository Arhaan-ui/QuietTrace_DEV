const assert=require('node:assert/strict');
const fs=require('node:fs');
const {model}=require('./geometry.cjs');

const site=model('listening');
const build=fs.readFileSync('data/quiet_trace/function/sites/listening/build.mcfunction','utf8');
const wayfinding=fs.readFileSync('data/quiet_trace/function/sites/listening/wayfinding.mcfunction','utf8');
const interaction=fs.readFileSync('data/quiet_trace/function/sites/details/interaction_listening.mcfunction','utf8');
const scan=fs.readFileSync('data/quiet_trace/function/sites/interact_scan.mcfunction','utf8');

const sign=site.get(0,-13,10);
assert.match(sign,/dark_oak_wall_sign\[facing=north\]/,'the lower chamber gets one readable instruction sign');
assert.match(site.get(0,-13,11),/deepslate_bricks/,'the wall sign is supported by the existing chamber shell');
assert.match(wayfinding,/has_glowing_text:1b,color:"yellow"/);
for(const phrase of ['FOUR CONTACTS','Press each once','Any order','Center clear'])
  assert.ok(wayfinding.includes(phrase),`missing concise instruction ${phrase}`);

const signCall=build.indexOf('function quiet_trace:sites/listening/wayfinding');
const interactionCall=build.indexOf('function quiet_trace:sites/details/interaction_listening');
assert.ok(signCall>interactionCall,'the readable sign is the final authored detail pass');
assert.ok(site.reachable([4,-16,0]).has('0,-14,9'),
  'the sign can be read from a reachable approach beside the existing south reading barrel');

const keys=[[-7,-15,1],[7,-15,-1],[1,-15,-7],[-1,-15,7]];
for(const [x,y,z] of keys)
  assert.match(site.get(x,y,z),/^stone_button\[face=floor/,'all four existing floor keys remain reachable and intact');
assert.match(interaction,/Four small indicator bulbs/);
assert.match(scan,/if score #listen_n qt matches 1 if score #listen_e qt matches 1 if score #listen_s qt matches 1 if score #listen_w qt matches 1/,
  'all four signals still complete the existing interaction');
assert.match(build,/qt_listening/);
assert.doesNotMatch(build,/qt_final_receiver|qt_final_room|story\/finale\/activate/,
  'Listening Place remains independent from the canonical finale receiver');

console.log('Listening Place guidance is visible, supported, outside its four keys, and preserves independent progression and finale ownership.');
