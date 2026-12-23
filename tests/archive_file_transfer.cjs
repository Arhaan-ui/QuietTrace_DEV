const assert=require('node:assert/strict');
const fs=require('node:fs');
const {model}=require('./geometry.cjs');

const archive=model('archive');
const builder=fs.readFileSync('data/quiet_trace/function/sites/archive/build.mcfunction','utf8');
const transferPath='data/quiet_trace/function/sites/archive/file_transfer.mcfunction';

function block(x,y,z){return archive.get(x,y,z)}
function passable(value){
  return value==='air'||value.startsWith('ladder[')||value.startsWith('light[')
    ||value.startsWith('torch[')||value.startsWith('wall_torch[')
    ||value.startsWith('dark_oak_wall_sign[')
    ||value.startsWith('stone_pressure_plate[')||value.startsWith('polished_blackstone_button[');
}
function standingNodes(){
  const nodes=new Map();
  const add=(x,y2,z,isLadder=false)=>{
    const k=`${x},${y2},${z}`;
    nodes.set(k,{x,y2,z,isLadder});
  };
  for(let x=-11;x<=11;x++)for(let z=-11;z<=16;z++)for(let y=-14;y<=4;y++){
    const value=block(x,y,z);
    if(value.startsWith('ladder[')){
      const y2=2*y;
      if(passable(block(x,y+1,z))&&passable(block(x,y+2,z)))add(x,y2,z,true);
      continue;
    }
    if(value==='?'||passable(value))continue;
    const y2=value.includes('stairs[')&&value.includes('half=bottom')?2*y+1:2*(y+1);
    const firstBodyY=Math.ceil(y2/2);
    if([firstBodyY,firstBodyY+1,firstBodyY+2].every(yy=>passable(block(x,yy,z))))add(x,y2,z,false);
  }
  return nodes;
}
function canReach(start,target){
  const nodes=standingNodes(),key=p=>`${p.x},${p.y2},${p.z}`;
  const initial=nodes.get(start.join(','));
  assert.ok(initial,`start position ${start.join(',')} is a real walkable/laddable cell`);
  const queue=[initial],seen=new Set([key(initial)]);
  while(queue.length){
    const current=queue.shift();
    if(current.x===target[0]&&current.z===target[1])return true;
    const next=[];
    if(current.isLadder){
      next.push(nodes.get(`${current.x},${current.y2-2},${current.z}`),nodes.get(`${current.x},${current.y2+2},${current.z}`));
    }
    for(const [dx,dz] of [[1,0],[-1,0],[0,1],[0,-1]])
      for(const candidate of nodes.values()){
        if(candidate.x!==current.x+dx||candidate.z!==current.z+dz)continue;
        const dy=(candidate.y2-current.y2)/2;
        if(dy<=0.5&&dy>=-1)next.push(candidate);
      }
    for(const candidate of next){
      if(!candidate)continue;
      const candidateKey=key(candidate);
      if(!seen.has(candidateKey)){seen.add(candidateKey);queue.push(candidate);}
    }
  }
  return false;
}

// RED: the current source has neither a connected file line nor a walkable Copy Bay entrance.
assert.ok(builder.includes('function quiet_trace:sites/archive/file_transfer'),
  'the canonical Records House builder installs its lower file-transfer connection');
assert.ok(builder.indexOf('function quiet_trace:sites/archive/sorting_gallery')
  <builder.indexOf('function quiet_trace:sites/archive/file_transfer')
  &&builder.indexOf('function quiet_trace:sites/archive/file_transfer')
  <builder.indexOf('function quiet_trace:sites/archive/index_tower'),
  'the transfer infrastructure is built after the hoist and before the tower closes its roofline');
assert.ok(fs.existsSync(transferPath),'the file-transfer build pass exists');
for(let x=9;x<=23;x++)assert.match(block(x,7,-2),/^iron_chain\[axis=x/,
  `the horizontal file chain is oriented along its run at ${x},7,-2`);
for(let x of [24,25])for(let y=2;y<=6;y++)assert.match(block(x,y,-2),/^iron_chain\[axis=y/,
  `the original hoist drop remains vertical at ${x},${y},-2`);
for(let x of [24,25])assert.match(block(x,7,-2),/^barrel\[/,
  `the chain line meets the original hoist carriage at ${x},7,-2`);
for(let z=-4;z<=-2;z++)assert.match(block(9,7,z),/^iron_chain\[/,`the hoist track turns toward the lift at 9,7,${z}`);
for(let y=-12;y<=6;y++){
  assert.match(block(9,y,-4),/^ladder\[facing=west/,`the service lift is climbable at 9,${y},-4`);
  assert.equal(block(10,y,-4),'deepslate_bricks',`the lift ladder has a solid backing at 10,${y},-4`);
}
for(let x=5;x<=8;x++)for(let z=-4;z<=-3;z++)
  {
    assert.equal(block(x,-13,z),'deepslate_tiles',`the lower transfer aisle is supported at ${x},-13,${z}`);
    for(let y=-12;y<=-9;y++)assert.ok(passable(block(x,y,z)),`the lower transfer aisle has nonblocking clearance at ${x},${y},${z}`);
  }
for(let x=-1;x<=1;x++)for(let y=-11;y<=-9;y++)
  assert.ok(passable(block(x,y,8)),`the Copy Bay entrance has three clear headroom cells through the shelf row at ${x},${y},8`);
for(let x=-1;x<=1;x++)
  assert.match(block(x,-12,8),/^polished_deepslate_stairs\[facing=south,half=bottom/,
    `the entrance step aligns with the raised Copy Bay floor at ${x},-12,8`);
assert.equal(canReach([1,-24,0],[0,9]),true,
  'a player descending the original reading-room ladder can walk through the lower archive into the Copy Bay');
assert.equal(canReach([9,-24,-4],[5,-4]),true,
  'the service lift ladder reaches the lower transfer aisle and the main vault');
assert.equal(canReach([5,-24,-4],[0,9]),true,
  'the main vault connects the service aisle to the Copy Bay portal');
assert.equal(canReach([9,-24,-4],[0,9]),true,
  'the new service lift opens into the transfer aisle and reaches the Copy Bay without teleporting');
assert.match(block(2,-10,8),/^dark_oak_wall_sign\[facing=west/,
  'the newly opened Copy Bay portal is marked by its existing yellow-sign language');
assert.equal(block(3,-10,8).includes('chiseled_bookshelf'),true,
  'the portal sign retains a solid bookshelf backing');

console.log('Records House file-transfer line, service lift, lower aisle, Copy Bay entrance, and source-model walking paths are connected.');
