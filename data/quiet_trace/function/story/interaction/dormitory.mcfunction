function quiet_trace:story/visit/dormitory
fill ~18 ~1 ~-2 ~18 ~3 ~2 minecraft:air
setblock ~18 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~-5 ~1 ~0 minecraft:redstone_lamp[lit=true]
setblock ~5 ~1 ~0 minecraft:redstone_lamp[lit=true]
setblock ~0 ~1 ~7 minecraft:bell[attachment=floor,facing=north,powered=false]
particle minecraft:small_flame ~0 ~2 ~0 0.15 0.2 0.15 0.01 10 force @a[gamemode=survival,distance=..22]
tellraw @a[gamemode=survival,distance=..30] {text:"Four bunks are assigned. The fifth frame has never appeared on a roster, but its blanket is warm.",color:"gray"}

tellraw @a[gamemode=survival,distance=..30] {text:"The roster bell answers. The east rail gate lifts; four names are recorded, and the fifth frame remains empty.",color:"gray"}
