const assert=require('node:assert/strict');
const {createReader}=require('./read-world-blocks.cjs');

const world=process.argv[2];
if(!world)throw new Error('Pass the stopped Records House world directory');
const read=createReader(world);
const at=(x,y,z)=>read(x,y+80,z)||'minecraft:air';
const panes=new Set();
for(let x=-36;x<=30;x++)for(let y=0;y<=28;y++)for(let z=-17;z<=24;z++)
  if(at(x,y,z).startsWith('minecraft:glass_pane'))panes.add(`${x},${y},${z}`);

const openings=[];
while(panes.size){
  const queue=[panes.values().next().value],cells=[];
  panes.delete(queue[0]);
  while(queue.length){
    const key=queue.pop(),[x,y,z]=key.split(',').map(Number);
    cells.push([x,y,z]);
    for(const [dx,dy,dz] of [[1,0,0],[-1,0,0],[0,1,0],[0,-1,0],[0,0,1],[0,0,-1]]){
      const next=`${x+dx},${y+dy},${z+dz}`;
      if(panes.delete(next))queue.push(next);
    }
  }
  openings.push(cells);
}

const isLog=b=>/^minecraft:stripped_(?:spruce|dark_oak)_log(?:\[|$)/.test(b);
function frameGaps(cells,plane){
  const xs=cells.map(p=>p[0]),ys=cells.map(p=>p[1]),zs=cells.map(p=>p[2]);
  const fixed=plane==='x'?xs[0]:zs[0];
  if(!(plane==='x'?xs.every(v=>v===fixed):zs.every(v=>v===fixed)))return null;
  const loY=Math.min(...ys),hiY=Math.max(...ys);
  const lo=plane==='x'?Math.min(...zs):Math.min(...xs);
  const hi=plane==='x'?Math.max(...zs):Math.max(...xs);
  const get=(y,v)=>plane==='x'?at(fixed,y,v):at(v,y,fixed);
  const gaps=[];
  for(let y=loY;y<=hiY;y++)for(const v of [lo-1,hi+1])
    if(!isLog(get(y,v)))gaps.push(`${v},${y}`);
  for(const y of [loY-1,hiY+1])for(let v=lo;v<=hi;v++)
    if(!isLog(get(y,v)))gaps.push(`${v},${y}`);
  return gaps;
}

assert.equal(openings.length,51,'the current Records House has 51 separate glazed openings');
assert.equal(openings.reduce((n,c)=>n+c.length,0),210,'all expected panes survive the final staged writes');
for(const cells of openings){
  const candidates=['x','z'].map(plane=>frameGaps(cells,plane)).filter(gaps=>gaps!==null);
  assert.ok(candidates.some(gaps=>gaps.length===0),
    `opening ${JSON.stringify(cells)} has a complete stripped-log surround in its wall plane`);
}

// The right sorting wing keeps two centered bays on each long face and two
// centered windows at each of its two side elevations.
for(const z of [-16,1])for(const y of [2,3,6,7,11,12,13])
  for(const x of [13,14,20,21])assert.ok(at(x,y,z).startsWith('minecraft:glass_pane'),
    `sorting bay remains centered at ${x},${y},${z}`);
for(const [low,high,z1,z2] of [[3,4,-12,-11],[3,4,-5,-4],[11,13,-12,-11],[11,13,-5,-4]]){
  for(let y=low;y<=high;y++)for(const z of [z1,z2])
    assert.ok(at(29,y,z).startsWith('minecraft:glass_pane'),`east-side pane remains centered at 29,${y},${z}`);
  for(let y=low;y<=high;y++)for(const z of [z1-1,z2+1])
    assert.ok(isLog(at(29,y,z)),`east-side jamb remains at 29,${y},${z}`);
  for(const z of [z1,z2])for(const y of [low-1,high+1])
    assert.ok(isLog(at(29,y,z)),`east-side sill or lintel remains at 29,${y},${z}`);
}

console.log(`Records House saved-world window audit passed: ${openings.length} openings, 210 panes, complete log frames.`);
