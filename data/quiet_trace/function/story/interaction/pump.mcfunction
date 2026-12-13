function quiet_trace:story/visit/pump
setblock ~-5 ~3 ~-7 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~5 ~3 ~-7 minecraft:oxidized_copper_bulb[lit=true,powered=false]
particle minecraft:splash ~ ~0 ~ 0.8 0.15 0.8 0.02 20 force @a[gamemode=survival,distance=..24]
tellraw @a[gamemode=survival,distance=..30] {text:"Both sluice handles are set. The water settles, but the second room below the well remains.",color:"gray"}
