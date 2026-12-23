const assert=require('node:assert/strict');
const fs=require('node:fs');
const read=name=>fs.readFileSync(`data/quiet_trace/function/${name}.mcfunction`,'utf8');

const select=read('geography/campaign/select');
const measure=read('geography/campaign/measure');
const exhausted=read('geography/campaign/exhausted');
const status=read('admin/campaign_status');
const rejection=read('admin/campaign_rejection');

const resetAt=select.indexOf('data remove storage quiet_trace:campaign work.firstFailure');
const selectAt=select.indexOf('function quiet_trace:geography/campaign/generated/select_site');
assert.ok(resetAt>=0&&resetAt<selectAt,
  'a new candidate must clear the previous candidate’s diagnostic before selection');

const surfaceAt=measure.indexOf('function quiet_trace:geography/campaign/measure_surface');
const undergroundAt=measure.indexOf('function quiet_trace:geography/campaign/measure_underground');
const captureAt=measure.indexOf('work.firstFailure set value {}');
const measuredAt=measure.indexOf('scoreboard players set #cp_measured qt 1');
const killAt=measure.indexOf('kill @s');
assert.ok(surfaceAt>=0&&undergroundAt>surfaceAt&&captureAt>undergroundAt&&captureAt<measuredAt&&measuredAt<killAt,
  'the real heightmap sample path must capture a failure after both terrain modes and before deleting its marker');
for(const field of ['x','y','z'])
  assert.match(measure,new RegExp(`unless data storage quiet_trace:campaign work\\.firstFailure\\.${field} store result storage quiet_trace:campaign work\\.firstFailure\\.${field} int 1 run data get entity @s Pos\\[`),
    `the first failing sample must save its exact ${field} coordinate`);
for(const field of ['reason','stage','sample'])
  assert.match(measure,new RegExp(`work\\.firstFailure\\.${field} int 1 run scoreboard players get #cp_${field==='reason'?'reason':field==='stage'?'stage':'sample'} qt`),
    `the first failing sample must save ${field}`);
assert.match(measure,/unless data storage quiet_trace:campaign work.firstFailure.x store result/,
  'later failures within the same candidate must not replace the first diagnostic');

const persist=exhausted.indexOf('plan.failedCandidate.failure set from storage quiet_trace:campaign work.firstFailure');
const statusLine=status.indexOf('First failing sample (x,y,z; reason)');
assert.ok(persist>=0,'candidate exhaustion must persist the first failure into plan.failedCandidate');
assert.ok(statusLine>=0,'campaign_status must show the saved failure location and reason');
for(const field of ['x','y','z','reason'])
  assert.ok(status.includes(`plan.failedCandidate.failure.${field}`),`status output must include ${field}`);

const candidateAt=exhausted.indexOf('plan.failedCandidate set from storage quiet_trace:campaign work.result');
const lastReasonAt=exhausted.indexOf('plan.failedCandidate.lastReason int 1 run scoreboard players get #cp_reason qt');
assert.ok(candidateAt>=0&&lastReasonAt>candidateAt,
  'survey exhaustion must persist the last rejection code before a subsequent command can overwrite the working score');
assert.ok(status.includes('function quiet_trace:admin/campaign_rejection'),
  'campaign status must invoke the rejection explanation helper');
for (const [code, label] of [
  [0,'overlapping reserved footprint'],
  [1,'surface material'],
  [2,'foundation bearing depth'],
  [3,'unsupported or incompatible geology'],
  [4,'relief or excavation-depth envelope'],
  [5,'world-height bounds'],
  [6,'approach grade'],
  [7,'approach cell or clearance']
]) {
  assert.match(rejection,new RegExp(`plan\\.failedCandidate\\{lastReason:${code}\\}`),
    `saved rejection code ${code} must have a user-readable mapping`);
  assert.ok(rejection.includes(label),`saved rejection code ${code} must explain ${label}`);
}

console.log('Candidate failure diagnostics reset, capture the first sampled coordinate, persist on exhaustion, and appear in campaign status.');
