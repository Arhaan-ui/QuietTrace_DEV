// Draft bounds from literal builder replay. Conditional and external placements need review.
const {model}=require('../tests/geometry.cjs');
const builders=[
  'cabin','cairn','station','tower','quarry','pump','settlement','camp','archive','listening',
  'crossroads','dormitory','relay_exchange','pressure_works','copy_vault','switchyard',
  'carriage_hall','freight_lift','signal_lab','surveyor_infirmary','false_platform',
  'flood_gauge_hall','fifth_ledger','last_underground_terminus','return_beacon',
  'relay_hamlet','mirror_observatory','last_survey_gate'
];
function inventory() {
  return builders.map((builder,i)=>{
    const {bounds,skipped}=model(builder);
    const [[minX,minY,minZ],[maxX,maxY,maxZ]]=bounds;
    return {stage:i+4,builder,bounds:{minX,maxX,minY,maxY,minZ,maxZ},
      unmodeledCommands:skipped.length,reviewRequired:true};
  });
}
module.exports={builders,inventory};
if(require.main===module) process.stdout.write(JSON.stringify(inventory(),null,2)+'\n');
