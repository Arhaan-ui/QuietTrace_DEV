function quiet_trace:story/visit/flood_gauge_hall
fill ~18 ~1 ~-2 ~18 ~3 ~2 minecraft:air
setblock ~18 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~-12 ~3 ~-8 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~12 ~3 ~-8 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~-12 ~3 ~8 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~12 ~3 ~8 minecraft:oxidized_copper_bulb[lit=true,powered=false]
tellraw @a[gamemode=survival,distance=..34] {text:"All four gauges settle at zero. The waterline on the copied chart moves anyway.",color:"gray"}
