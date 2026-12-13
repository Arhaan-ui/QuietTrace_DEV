function quiet_trace:story/visit/listening
setblock ~-7 ~-15 ~2 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~7 ~-15 ~-2 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~2 ~-15 ~-7 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~-2 ~-15 ~7 minecraft:oxidized_copper_bulb[lit=true,powered=false]
particle minecraft:end_rod ~ ~-14 ~ 0.6 0.25 0.6 0.01 20 force @a[gamemode=survival,distance=..26]
tellraw @a[gamemode=survival,distance=..34] {text:"Four recording alcoves answer. The receiver is ready only when all twenty-eight site mechanisms have been recorded.",color:"gray"}
