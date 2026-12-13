function quiet_trace:story/visit/cairn
setblock ~0 ~3 ~-4 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~4 ~3 ~0 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~0 ~3 ~4 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~-4 ~3 ~0 minecraft:oxidized_copper_bulb[lit=true,powered=false]
particle minecraft:end_rod ~ ~3 ~ 0.6 0.2 0.6 0.01 18 force @a[gamemode=survival,distance=..24]
tellraw @a[gamemode=survival,distance=..30] {text:"Four points answer around the ring. The centre remains untouched.",color:"gray"}
