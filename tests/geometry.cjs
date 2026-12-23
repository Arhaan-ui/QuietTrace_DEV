// Replay literal placements in builder order, including nested detail functions.
// Unspecified terrain stays unknown. No neighbor updates, fluid or entity simulation.
const fs = require('node:fs'), assert = require('node:assert/strict')
const read = name => fs.readFileSync('data/quiet_trace/function/' + name + '.mcfunction','utf8')
function model(site, before = []) {
  const cells = new Map(), books = [], skipped = [], bounds = [[Infinity,Infinity,Infinity],[-Infinity,-Infinity,-Infinity]]
  const get = (...p) => cells.get(p.join(',')) || '?'
  function build(name, offset=[0,0,0]) {
    for (let line of read(name).split(/\r?\n/)) {
      if (!line || line.startsWith('#')) continue
      const pos = s => s.map((v,i) => offset[i] + Number(v.slice(1)))
      const call = line.match(/^(?:execute positioned (~\S* ~\S* ~\S*) run )?function quiet_trace:(sites\/\S+)/)
      if (call) { build(call[2],call[1]? pos(call[1].split(' ')):offset); continue }
      const [op,...args]=line.split(/\s+/)
      if (line.startsWith('item replace block ') && line.includes('written_book')) books.push(pos(args.slice(2,5)))
      if (!['setblock','fill'].includes(op)) {
        if (/setblock|fill |clone |function /.test(line)) skipped.push(line)
        continue
      }
      const a=pos(args.splice(0,3)), b=op==='fill'?pos(args.splice(0,3)):a
      const lo=a.map((v,i)=>Math.min(v,b[i])), hi=a.map((v,i)=>Math.max(v,b[i]))
      assert(hi.reduce((v,n,i)=>v*(n-lo[i]+1),1)<=32768,name+' '+line)
      lo.forEach((v,i)=>{bounds[0][i]=Math.min(bounds[0][i],v); bounds[1][i]=Math.max(bounds[1][i],hi[i])})
      const block=(op==='setblock'?args.join(' '):args[0]).replace(/^minecraft:/,'')
      const mode=args[1], filter=args[2]
      for(let x=lo[0];x<=hi[0];x++) for(let y=lo[1];y<=hi[1];y++) for(let z=lo[2];z<=hi[2];z++){
        const p=[x,y,z], inside=p.every((v,i)=>v>lo[i]&&v<hi[i])
        if(mode==='outline'&&inside || mode==='replace'&&filter&&!get(...p).startsWith(filter) || mode==='keep'&&!['?','air'].includes(get(...p))) continue
        cells.set(p.join(','),mode==='hollow'&&inside?'air':block)
      }
    }
  }
  for (const name of before) build(name)
  build('sites/'+site+'/build')
  function reachable(start) {
    const open=(x,y,z)=>/^(air$|.*_carpet$|.*_door\[.*open=true|.*rail\[|.*button\[|.*pressure_plate\[|redstone_wire|lever|ladder|.*sign(?:\[|\{)|light\[|wall_torch)/.test(get(x,y,z))
    const seen=new Set(), q=[start]
    for (const p of q) {
      if(seen.has(String(p)))continue
      const [x,y,z]=p
      if(!open(x,y,z)||!open(x,y+1,z)||open(x,y-1,z)||get(x,y-1,z)==='?')continue
      seen.add(String(p))
      for(const [a,b] of [[1,0],[-1,0],[0,1],[0,-1]])for(const d of [-1,0,1]){
        if(d===1&&!open(x,y+2,z)||d===-1&&!open(x+a,y+1,z+b))continue
        q.push([x+a,y+d,z+b])
      }
    }
    return seen
  }
  return {get,cells,books,skipped,bounds,reachable}
}
module.exports={model,read}
if(require.main===module)for(const site of process.argv.slice(2)){
  const {get,books,skipped,bounds}=model(site)
  console.log(site,bounds,'unmodeled',skipped.length,'books',books.length,'missing containers',books.filter(p=>!/(barrel|chest|lectern)/.test(get(...p))))
}
