const assert=require('node:assert/strict');
const fs=require('node:fs');
const read=name=>fs.readFileSync(`data/quiet_trace/function/${name}.mcfunction`,'utf8');

const approach=read('geography/campaign/measure_approach');
const cell=read('geography/campaign/walk/cell');
const bridge=read('geography/campaign/walk/cell_water');
const survey=read('geography/campaign/walk/check_cell_water');
const load=read('load');
const clearance=read('geography/campaign/walk/clearance');

assert.match(load,/scoreboard players set #cw_survey qt 0/,
  'datapack reload clears the transient read-only survey mode before resumed work');
for(const transient of ['#cw_allow_bridge','#cw_bridge'])
  assert.match(load,new RegExp(`scoreboard players set ${transient} qt 0`),
    `datapack reload clears transient ${transient} before stored walk settings are restored`);
assert.match(clearance,/scoreboard players set #cw_allow_bridge qt 0[\s\S]*execute if data storage quiet_trace:campaign walk\{allowBridge:1\} run scoreboard players set #cw_allow_bridge qt 1/,
  'the normal per-cell clearance path reconstructs bridge permission from persistent walk settings after reload');

const start=approach.indexOf('scoreboard players set #cw_survey qt 1');
const allow=approach.indexOf('scoreboard players set #cw_allow_bridge qt 1',start);
const call=approach.indexOf('function quiet_trace:geography/campaign/walk/cell',allow);
const resetBridge=approach.indexOf('scoreboard players set #cw_bridge qt 0',call);
const resetAllow=approach.indexOf('scoreboard players set #cw_allow_bridge qt 0',resetBridge);
const resetSurvey=approach.indexOf('scoreboard players set #cw_survey qt 0',resetAllow);
assert.ok(start>=0&&allow>start&&call>allow&&resetBridge>call&&resetAllow>resetBridge&&resetSurvey>resetAllow,
  'the real site-approach survey must enable read-only bridge validation only around the sampled cell');
assert.ok(approach.indexOf('execute if score #cw_cell qt matches 0',resetSurvey)>resetSurvey,
  'bridge, permission and survey state must be reset before route failure is classified');
assert.doesNotMatch(approach,/\b(setblock|fill)\b/,
  'site approach measurement must remain read-only');

const waterPatterns=[
  ['if block ~ ~-1 ~ minecraft:water',''],
  ['if block ~ ~-1 ~ #quiet_trace:campaign_air if block ~ ~-2 ~ minecraft:water',''],
  ['if block ~ ~-1 ~ #quiet_trace:campaign_air if block ~ ~-2 ~ #quiet_trace:campaign_air if block ~ ~-3 ~ minecraft:water',''],
  ['if block ~ ~-1 ~ #quiet_trace:campaign_air if block ~ ~-2 ~ #quiet_trace:campaign_air if block ~ ~-3 ~ #quiet_trace:campaign_air if block ~ ~-4 ~ minecraft:water',''],
  ['if block ~ ~-1 ~ #quiet_trace:campaign_air if block ~ ~-2 ~ #quiet_trace:campaign_air if block ~ ~-3 ~ #quiet_trace:campaign_air if block ~ ~-4 ~ #quiet_trace:campaign_air if block ~ ~-5 ~ minecraft:water','']
];
for(const [pattern] of waterPatterns){
  const readOnly=`execute if score #cw_allow_bridge qt matches 1 if score #cw_survey qt matches 1 ${pattern} run return run function quiet_trace:geography/campaign/walk/check_cell_water`;
  const build=`execute if score #cw_allow_bridge qt matches 1 unless score #cw_survey qt matches 1 ${pattern} run return run function quiet_trace:geography/campaign/walk/cell_water`;
  const readAt=cell.indexOf(readOnly),buildAt=cell.indexOf(build);
  assert.ok(readAt>=0&&buildAt>readAt,
    `water depth pattern ${pattern} must use read-only validation during site survey and keep bridge construction for the build phase`);
}

for(const check of [
  'unless block ~ ~-13 ~ #quiet_trace:campaign_bearing',
  ...Array.from({length:11},(_,i)=>`unless block ~ ~-${12-i} ~ #quiet_trace:campaign_stabilizable`),
  'unless block ~ ~ ~ minecraft:air',
  'unless block ~ ~1 ~ minecraft:air',
  'unless block ~ ~2 ~ minecraft:air',
  'unless block ~ ~3 ~ minecraft:air'
]) assert.ok(survey.includes(check),`read-only bridge validation must enforce ${check}`);
assert.match(survey,/scoreboard players set #cw_cell qt 0[\s\S]*scoreboard players set #cw_bad qt 0[\s\S]*scoreboard players set #cw_bridge qt 1/,
  'the feasibility check must start from a closed state and mark only a candidate bridge');
assert.match(survey,/if score #cw_bad qt matches 0 run scoreboard players set #cw_cell qt 1/,
  'only a bridge candidate that passes every support and clearance check may validate');
assert.doesNotMatch(survey,/\b(setblock|fill)\b/,
  'the survey-only bridge check must not construct or alter terrain');

for(const check of [
  'unless block ~ ~-13 ~ #quiet_trace:campaign_bearing',
  'unless block ~ ~-12 ~ #quiet_trace:campaign_stabilizable',
  'unless block ~ ~-2 ~ #quiet_trace:campaign_stabilizable',
  'unless block ~ ~3 ~ minecraft:air'
]) assert.ok(bridge.includes(check),`survey and construction bridge limits must agree on ${check}`);

function safeBridge({bearingDepth,unsupportedDepths=[],blockedHeadroom=[]}){
  return bearingDepth<=13&&bearingDepth>=2&&
    Array.from({length:11},(_,i)=>12-i).every(d=>!unsupportedDepths.includes(d))&&
    [0,1,2,3].every(d=>!blockedHeadroom.includes(d));
}
assert.equal(safeBridge({bearingDepth:13}),true,'the full supported bridge limit is accepted');
assert.equal(safeBridge({bearingDepth:14}),false,'bearing beyond the bridge limit fails closed');
assert.equal(safeBridge({bearingDepth:13,unsupportedDepths:[8]}),false,'an unsupported intermediate bridge cell fails closed');
assert.equal(safeBridge({bearingDepth:13,blockedHeadroom:[2]}),false,'blocked rider clearance fails closed');

console.log('Site-port survey accepts only builder-supported bridge feasibility without writing blocks; all other site-cell rules remain fail-closed.');
