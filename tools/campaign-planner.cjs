// Offline planning core. Input terrain columns must be captured from the target world.
// This tool never places blocks or approves a plan for installation.
const fs = require('node:fs');
const VERSION = 1;
const key = (x,z) => `${x},${z}`;
const integer = n => Number.isSafeInteger(n);
const overlap = (a,b) => a.minX <= b.maxX && a.maxX >= b.minX && a.minZ <= b.maxZ && a.maxZ >= b.minZ;
const box = (x,z,b) => ({minX:x+b.minX,maxX:x+b.maxX,minZ:z+b.minZ,maxZ:z+b.maxZ});
function hash(text) {
  let h = 2166136261;
  for (const c of String(text)) h = Math.imul(h ^ c.charCodeAt(0), 16777619) >>> 0;
  return h;
}
function candidates(seed,id,range,step) {
  const offsets = [];
  for (let x=-range; x<=range; x+=step) for (let z=-range; z<=range; z+=step) {
    if (x || z) offsets.push({x,z});
  }
  offsets.sort((a,b) => Math.max(Math.abs(a.x),Math.abs(a.z))-Math.max(Math.abs(b.x),Math.abs(b.z))
    || hash(`${seed}:${id}:${a.x}:${a.z}`)-hash(`${seed}:${id}:${b.x}:${b.z}`) || a.x-b.x || a.z-b.z);
  return [{x:0,z:0},...offsets];
}
function column(terrain,x,z) {
  const c = terrain[key(x,z)];
  if (!c || !integer(c.surface) || !integer(c.bearing) ||
      !['water','lava','cave'].every(k=>typeof c[k] === 'boolean') ||
      (c.water && (!integer(c.waterDepth) || c.waterDepth<1))) return null;
  return c;
}
function validBox(b) {
  return b && ['minX','maxX','minZ','maxZ','minY','maxY'].every(k=>integer(b[k]))
    && b.minX<=b.maxX && b.minZ<=b.maxZ && b.minY<=b.maxY;
}
// bearing is the lowest continuously solid Y below the natural surface.
function supported(c,y,depth) {
  return c.surface>=y-depth && c.bearing<=Math.min(c.surface,y)-1;
}
function assessSite(site,x,z,terrain,reserved,occupied,limits) {
  const b = site.bounds, rect = box(x,z,b), center = column(terrain,x,z);
  if (!center) return {error:'missing terrain'};
  const y = site.mode === 'underground' ? center.surface-site.depth : center.surface+(center.water?center.waterDepth:0)+1;
  if (y+b.minY<limits.minY || y+b.maxY>limits.maxY) return {error:'build height'};
  if ([...reserved,...occupied].some(r=>overlap(rect,r))) return {error:'reserved or occupied'};
  for (let xx=rect.minX; xx<=rect.maxX; xx++) for (let zz=rect.minZ; zz<=rect.maxZ; zz++) {
    const c = column(terrain,xx,zz);
    if (!c) return {error:'missing terrain'};
    if (c.lava) return {error:'lava'};
    if (!supported(c,y+b.minY,site.maxSupport ?? 8)) return {error:'unsupported or cave'};
    if (site.mode === 'underground') {
      if (c.water || c.surface-(y+b.maxY)<(site.cover ?? 4)) return {error:'insufficient cover'};
    } else {
      if (c.water && c.waterDepth > (site.maxWater ?? 0)) return {error:'water'};
      if (Math.abs(c.surface+(c.water?c.waterDepth:0)+1-y)>(site.maxRelief ?? 4)) return {error:'relief'};
    }
  }
  return {id:site.id,x,y,z,bounds:{...rect,minY:y+b.minY,maxY:y+b.maxY},entrance:{x:x+site.entrance.x,y:y+site.entrance.y,z:z+site.entrance.z},
    exit:{x:x+site.exit.x,y:y+site.exit.y,z:z+site.exit.z}};
}
function line(a,b) {
  const points = [{x:a.x,z:a.z}];
  let {x,z}=a;
  while (x!==b.x) { x+=Math.sign(b.x-x); points.push({x,z}); }
  while (z!==b.z) { z+=Math.sign(b.z-z); points.push({x,z}); }
  return points;
}
function routeOptions(a,b) {
  const variants = [[a,b], [a,{x:a.x,z:b.z},b]];
  for (const d of [32,-32,64,-64]) {
    variants.push([a,{x:a.x+d,z:a.z},{x:a.x+d,z:b.z},b]);
    variants.push([a,{x:a.x,z:a.z+d},{x:b.x,z:a.z+d},b]);
  }
  return variants;
}
function planRoute(from,to,spec,terrain,reserved,occupied,limits) {
  const a=from.exit, b=to.entrance, width=spec.width ?? 2;
  if (!integer(width) || width<0 || width>16) throw Error('invalid route width');
  if (spec.bridge && (!integer(spec.maxSpan ?? 12) || (spec.maxSpan ?? 12)<1 || (spec.maxSpan ?? 12)>16
    || !integer(spec.maxPier ?? 32) || (spec.maxPier ?? 32)<1 || (spec.maxPier ?? 32)>48))
    throw Error('invalid bridge limits');
  for (const way of routeOptions(a,b)) {
    if (way.slice(1).reduce((n,p,i)=>n+Math.abs(p.x-way[i].x)+Math.abs(p.z-way[i].z),0)>8191) continue;
    let points=[];
    for (let i=1;i<way.length;i++) {
      const part=line(way[i-1],way[i]);
      if (i>1) part.shift();
      points.push(...part);
    }
    if (points.length>8192 || points.length<2) continue;
    const rise = Math.abs(b.y-a.y), every=spec.kind==='rail'?4:1;
    if (rise*every>points.length-1) continue;
    const cells=[], path=[];
    let valid=true, lastY=a.y, span=0;
    for (let i=0;i<points.length && valid;i++) {
      const p=points[i], y=Math.round(a.y+(b.y-a.y)*i/(points.length-1));
      if (y<limits.minY || y+3>limits.maxY || Math.abs(y-lastY)>1) {valid=false; break;}
      lastY=y;
      const rect={minX:p.x-width,maxX:p.x+width,minZ:p.z-width,maxZ:p.z+width};
      if (reserved.some(r=>overlap(rect,r)) || occupied.some(r=>overlap(rect,r))) {valid=false; break;}
      let bridge=false;
      for (let x=rect.minX;x<=rect.maxX && valid;x++) for (let z=rect.minZ;z<=rect.maxZ;z++) {
        const c=column(terrain,x,z);
        if (!c || c.lava) {valid=false; break;}
        if (spec.kind==='tunnel') {
          if (c.water || c.surface<y+3+(spec.cover ?? 4) || !supported(c,y,0)) {valid=false; break;}
        } else {
          if (c.surface-y>(spec.maxCut ?? 4)) {valid=false; break;}
          const needsBridge=c.water || y-c.surface>(spec.maxFill ?? 6);
          if (needsBridge) {
            if (!spec.bridge || !supported(c,y,spec.maxPier ?? 32)) {valid=false; break;}
            bridge=true;
          } else if (!supported(c,y,spec.maxSupport ?? 8)) {valid=false; break;}
        }
      }
      span=bridge?span+1:0;
      if (span>(spec.maxSpan ?? 12) || (bridge && (i===0 || i===points.length-1))) valid=false;
      cells.push({...rect,minY:y-1,maxY:y+3}); path.push({...p,y,assembly:bridge?'bridge':spec.kind});
    }
    if (valid) return {from:from.id,to:to.id,kind:spec.kind,width,path,envelopes:cells};
  }
  return null;
}
function plan(input) {
  if (!input || input.seed===undefined || input.worldSeed===undefined || !input.origin || !input.terrain || !Array.isArray(input.sites)
      || !input.limits || !Array.isArray(input.protected)) throw Error('missing planner inputs');
  const {seed,origin,terrain,limits}=input;
  if (!integer(origin.x)||!integer(origin.z)||!integer(limits.minY)||!integer(limits.maxY)||limits.minY>=limits.maxY)
    throw Error('invalid origin or limits');
  const reserved=input.protected;
  if (reserved.some(r=>!['minX','maxX','minZ','maxZ'].every(k=>integer(r[k])) || r.minX>r.maxX || r.minZ>r.maxZ))
    throw Error('invalid protected region');
  const placed=[], routes=[], failures=[], occupied=[], corridors=[];
  const ids=new Set();
  for (const s of input.sites) {
    if (!s.id || ids.has(s.id) || !validBox(s.bounds) || !['surface','underground'].includes(s.mode)
      || !integer(s.dx)||!integer(s.dz)|| !s.entrance || !s.exit
      || [s.entrance,s.exit].some(p=>!['x','y','z'].every(k=>integer(p[k])))
      || (s.mode==='underground' && (!integer(s.depth)||s.depth<1))) throw Error('invalid site');
    if (s.bounds.maxX-s.bounds.minX>512 || s.bounds.maxZ-s.bounds.minZ>512) throw Error('site footprint too large');
    if (s.facing && s.facing!=='authored') throw Error('rotated builders require separate approval');
    ids.add(s.id);
    if (s.link && (!['rail','walk','tunnel'].includes(s.link.kind) || !placed.some(p=>p.id===s.link.from)))
      throw Error('link must reference an earlier placed site');
    const range=s.range ?? 64, step=s.step ?? 16;
    if (!integer(range)||!integer(step)||range<0||range>256||step<1||range%step||range/step>16) throw Error('invalid search bounds');
    let accepted=null, reason='no candidate';
    for (const [index,o] of candidates(seed,s.id,range,step).entries()) {
      const result=assessSite(s,origin.x+s.dx+o.x,origin.z+s.dz+o.z,terrain,reserved,[...occupied,...corridors],limits);
      if (result.error) {reason=result.error; continue;}
      let route=null;
      if (s.link) {
        const from=placed.find(p=>p.id===s.link.from);
        // Endpoint structures are intentionally excluded from this corridor collision test.
        const other=[...placed.filter(p=>p.id!==from.id).map(p=>p.bounds),
          ...corridors.filter(r=>!overlap(r,from.bounds))];
        route=planRoute(from,result,s.link,terrain,reserved,other,limits);
        if (!route) {reason='no safe corridor'; continue;}
      }
      accepted={...result,candidate:index,facing:s.facing ?? 'authored'};
      if (route) {routes.push(route); corridors.push(...route.envelopes);}
      break;
    }
    if (!accepted) {failures.push({id:s.id,reason}); break;}
    placed.push(accepted); occupied.push(accepted.bounds);
  }
  if (failures.length===0) for (const link of (input.links ?? [])) {
    const from=placed.find(p=>p.id===link.from), to=placed.find(p=>p.id===link.to);
    if (!from || !to || from===to || !['rail','walk','tunnel'].includes(link.kind)) throw Error('invalid additional link');
    const other=[...placed.filter(p=>p!==from && p!==to).map(p=>p.bounds),
      ...corridors.filter(r=>!overlap(r,from.bounds) && !overlap(r,to.bounds))];
    const route=planRoute(from,to,link,terrain,reserved,other,limits);
    if (!route) {failures.push({id:`${link.from}->${link.to}`,reason:'no safe corridor'}); break;}
    routes.push(route); corridors.push(...route.envelopes);
  }
  return {plannerVersion:VERSION,plannerSeed:seed,worldSeed:input.worldSeed,origin,protected:reserved,complete:failures.length===0,
    sites:placed,routes,failures};
}
module.exports={plan,overlap,candidates};
if (require.main===module) {
  if (!process.argv[2]) throw Error('Usage: node tools/campaign-planner.cjs input.json');
  const result=plan(JSON.parse(fs.readFileSync(process.argv[2],'utf8')));
  process.stdout.write(JSON.stringify(result)+'\n');
  if (!result.complete) process.exitCode=1;
}
