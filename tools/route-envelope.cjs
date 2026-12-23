'use strict';

// Discrete route-envelope reference validator. The datapack planner samples
// every block on pedestrian paths; this also densifies authored segments so
// exported or rail paths cannot skip cells between samples.
function lineCells(a, b) {
  const dx=b.x-a.x, dy=b.y-a.y, dz=b.z-a.z;
  const n=Math.max(Math.abs(dx),Math.abs(dy),Math.abs(dz));
  const out=[];
  for(let i=0;i<=n;i++) {
    const p={x:Math.round(a.x+dx*i/(n||1)),y:Math.round(a.y+dy*i/(n||1)),z:Math.round(a.z+dz*i/(n||1))};
    if(!out.length||key(out[out.length-1])!==key(p)) out.push(p);
  }
  return out;
}
const key=p=>`${p.x},${p.y},${p.z}`;

function cells(route) {
  const points=route.path.length?[route.path[0]]:[];
  for(let i=1;i<route.path.length;i++) points.push(...lineCells(route.path[i-1],route.path[i]).slice(1));
  const seen=new Set(), out=[];
  const add=(p,role)=>{const k=`${key(p)}:${role}`;if(!seen.has(k)){seen.add(k);out.push({...p,role});}};
  for(const p of points) {
    if(route.type==='trail') {
      add({x:p.x,y:p.y-1,z:p.z},'surface');
      for(let h=0;h<3;h++) add({x:p.x,y:p.y+h,z:p.z},'clearance');
      for(const p2 of route.supportCells||[]) add(p2,'support');
    } else if(route.type==='rail') {
      for(let dx=-1;dx<=1;dx++) for(let dz=-1;dz<=1;dz++) {
        add({x:p.x+dx,y:p.y,z:p.z+dz},'corridor');
        for(let h=1;h<=3;h++) add({x:p.x+dx,y:p.y+h,z:p.z+dz},'clearance');
        for(const p2 of route.supportCells||[]) if(p2.x===p.x&&p2.z===p.z) add(p2,'support');
      }
    } else throw Error(`Unknown route type ${route.type}`);
  }
  return out;
}

function validateRoute(route, accepted) {
  const next=cells(route);
  for(const a of accepted) for(const ac of a.cells) for(const nc of next) {
    const occupied=r=>['surface','corridor','support'].includes(r);
    if(nc.x!==ac.x||nc.z!==ac.z) continue;
    if(nc.y!==ac.y) {
      if(nc.role!=='surface'||ac.role!=='surface') continue;
      const x=nc.x,z=nc.z,gap=Math.abs(nc.y-ac.y);
      const crossing=route.crossings?.some(c=>a.crossings?.some(d=>c.id===d.id&&c.supported===true&&d.supported===true&&c.clearance>=3&&d.clearance>=3&&c.x===x&&c.z===z&&d.x===x&&d.z===z))&&gap>=8;
      if(crossing) continue;
      return {ok:false,edge:route.id,other:a.id,cell:nc,roles:[nc.role,ac.role]};
    }
    if(!occupied(ac.role)&&!occupied(nc.role)) continue; // shared air is harmless
    {
      const connector=route.connectors?.find(c=>a.connectors?.some(d=>
        c.id===d.id&&c.compatibleTypes?.includes(route.type)&&d.compatibleTypes?.includes(a.type)&&key(c.cell)===key(nc)&&key(d.cell)===key(ac)));
      if(connector&&(nc.role==='surface'||nc.role==='clearance')&&(ac.role==='surface'||ac.role==='clearance')) continue;
    }
    return {ok:false,edge:route.id,other:a.id,cell:nc,roles:[nc.role,ac.role]};
  }
  return {ok:true,cells:next};
}
function acceptCandidate(route, accepted) {
  const result=validateRoute(route,accepted);
  if(!result.ok) return result; // failed candidates never mutate reservations
  return {ok:true,accepted:[...accepted,{...route,cells:result.cells}]};
}
module.exports={lineCells,cells,validateRoute,acceptCandidate};
