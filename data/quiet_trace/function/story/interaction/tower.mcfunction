function quiet_trace:story/visit/tower
setblock ~-1 ~17 ~0 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~1 ~17 ~0 minecraft:oxidized_copper_bulb[lit=true,powered=false]
particle minecraft:electric_spark ~ ~17 ~ 0.25 0.18 0.25 0.01 12 force @a[gamemode=survival,distance=..24]
tellraw @a[gamemode=survival,distance=..30] {text:"The twin signal lamps align. The sound points beyond the ridge toward Morrow Cut.",color:"gray"}
