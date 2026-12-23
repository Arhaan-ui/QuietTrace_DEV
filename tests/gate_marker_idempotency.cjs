const assert = require('node:assert/strict');
const fs = require('node:fs');

const source = fs.readFileSync('data/quiet_trace/function/sites/last_survey_gate/build.mcfunction', 'utf8');
const lines = source.split(/\r?\n/);
const entities = [];

function executeBuilder() {
  for (const line of lines) {
    const kill = line.match(/^kill @e\[type=minecraft:marker,tag=([a-z0-9_]+)\]$/);
    if (kill) {
      for (let i = entities.length - 1; i >= 0; i--) {
        if (entities[i].tags.includes(kill[1])) entities.splice(i, 1);
      }
      continue;
    }
    const summon = line.match(/^summon minecraft:marker (~(?:-?\d+)?) (~(?:-?\d+)?) (~(?:-?\d+)?) \{Tags:\[(.*)\]\}$/);
    if (summon) {
      const tags = [...summon[4].matchAll(/"([a-z0-9_]+)"/g)].map(match => match[1]);
      entities.push({ tags });
    }
  }
}

executeBuilder();
executeBuilder();
assert.equal(entities.filter(entity => entity.tags.includes('qt_last_survey_gate')).length, 1,
  'rebuilding the Gate replaces its site marker rather than leaving an ambiguous duplicate');
assert.equal(entities.filter(entity => entity.tags.includes('qt_final_receiver')).length, 1,
  'rebuilding the Gate keeps exactly one canonical finale receiver');
assert.equal(entities.length, 2, 'one site marker and one receiver marker remain after repeated builder invocation');

console.log('Repeated Last Survey Gate builder invocation retains one site marker and one canonical receiver.');
