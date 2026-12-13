function quiet_trace:story/visit/mirror_observatory
fill ~18 ~0 ~-2 ~18 ~2 ~2 minecraft:air
setblock ~18 ~0 ~0 minecraft:rail[shape=east_west]
setblock ~-23 ~6 ~-11 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~23 ~6 ~-11 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~0 ~6 ~15 minecraft:oxidized_copper_bulb[lit=true,powered=false]
particle minecraft:enchant ~0 ~5 ~12 0.5 0.3 0.5 0.01 18 force @a[gamemode=survival,distance=..30]
tellraw @a[gamemode=survival,distance=..36] {text:"The three reflections agree on the missing coastline. The east route releases.",color:"gray"}
