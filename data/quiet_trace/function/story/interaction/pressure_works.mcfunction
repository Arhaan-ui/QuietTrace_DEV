function quiet_trace:story/visit/pressure_works
fill ~18 ~1 ~-2 ~18 ~3 ~2 minecraft:air
setblock ~18 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~-14 ~2 ~-11 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~14 ~2 ~-11 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~-14 ~2 ~11 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~14 ~2 ~11 minecraft:oxidized_copper_bulb[lit=true,powered=false]
tellraw @a[gamemode=survival,distance=..32] {text:"Four needles settle. The fifth mark continues moving, though the pipe remains dry. The east rail gate lifts.",color:"gray"}
