function quiet_trace:story/visit/signal_lab
fill ~18 ~1 ~-2 ~18 ~3 ~2 minecraft:air
setblock ~18 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~-8 ~3 ~6 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~0 ~3 ~6 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~8 ~3 ~6 minecraft:oxidized_copper_bulb[lit=true,powered=false]
tellraw @a[gamemode=survival,distance=..36] {text:"The receiver returns the four surveyors' voices. The fifth pulse is only the sound of a map folding from the other side.",color:"gray"}
