function quiet_trace:story/visit/return_beacon
fill ~18 ~0 ~-2 ~18 ~2 ~2 minecraft:air
setblock ~18 ~0 ~0 minecraft:rail[shape=east_west]
setblock ~-17 ~2 ~-18 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~17 ~2 ~-18 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~-17 ~2 ~18 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~17 ~2 ~18 minecraft:oxidized_copper_bulb[lit=true,powered=false]
tellraw @a[gamemode=survival,distance=..36] {text:"Four bearings align. The beacon returns a light from a valley absent from every map. The east rail gate releases.",color:"gray"}
