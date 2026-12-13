function quiet_trace:story/visit/cabin
setblock ~-2 ~1 ~0 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~2 ~1 ~0 minecraft:oxidized_copper_bulb[lit=true,powered=false]
particle minecraft:electric_spark ~ ~2 ~ 0.18 0.12 0.18 0.01 8 force @a[gamemode=survival,distance=..20]
tellraw @a[gamemode=survival,distance=..30] {text:"The recorder gives back four notes. The fifth interval is silent.",color:"gray"}
