// Convert a complete offline proposal into a vanilla console command.
// The live survey rechecks coordinates. No world or server is modified here.
const fs=require('node:fs');
const layout=require('./campaign-layout.json').sites;
const integer=n=>Number.isSafeInteger(n)&&n>=-29990000&&n<=29990000;
function convert(plan) {
  if(!plan || plan.plannerVersion!==1 || plan.complete!==true ||
    !plan.origin || !integer(plan.origin.x) || !integer(plan.origin.z) ||
    !/^-?\d+$/.test(String(plan.worldSeed)) || !Array.isArray(plan.sites) || plan.sites.length!==28)
    throw Error('A complete version 1 plan, integer world seed and valid origin are required');
  const byStage=new Map();
  for(const p of plan.sites) {
    const site=layout.find(s=>String(s.stage)===String(p.id)||s.builder===p.id);
    if(!site || byStage.has(site.stage) || !integer(p.x) || !integer(p.z) ||
      (p.facing && p.facing!=='authored')) throw Error('Unknown, duplicate or invalid site '+p.id);
    byStage.set(site.stage,{stage:site.stage,x:p.x,z:p.z});
  }
  const anchors=layout.map(s=>byStage.get(s.stage));
  if(anchors.some(a=>!a)) throw Error('Missing canonical site');
  const entries=anchors.map(a=>`{stage:${a.stage},x:${a.x},z:${a.z}}`).join(',');
  return `data modify storage quiet_trace:campaign options.import set value {version:1,worldSeed:"${plan.worldSeed}",origin:{x:${plan.origin.x},z:${plan.origin.z}},anchors:[${entries}]}`;
}
module.exports={convert};
if(require.main===module) {
  if(!process.argv[2]) throw Error('Usage: node tools/import-campaign-plan.cjs proposal.json');
  console.log(convert(JSON.parse(fs.readFileSync(process.argv[2],'utf8'))));
}
