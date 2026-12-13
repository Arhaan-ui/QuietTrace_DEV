function quiet_trace:story/visit/carriage_hall
fill ~18 ~1 ~-2 ~18 ~3 ~2 minecraft:air
setblock ~18 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~-15 ~2 ~-8 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~0 ~2 ~-8 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~15 ~2 ~-8 minecraft:oxidized_copper_bulb[lit=true,powered=false]
tellraw @a[gamemode=survival,distance=..36] {text:"Four arrivals are recorded. The fifth seat remains warm. The east rail gate releases.",color:"gray"}
