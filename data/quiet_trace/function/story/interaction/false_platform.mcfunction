function quiet_trace:story/visit/false_platform
fill ~18 ~1 ~-2 ~18 ~3 ~2 minecraft:air
setblock ~18 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~-15 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~0 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~15 ~1 ~0 minecraft:rail[shape=east_west]
particle minecraft:ash ~18 ~2 ~0 0.3 0.2 0.3 0.01 16 force @a[gamemode=survival,distance=..28]
tellraw @a[gamemode=survival,distance=..36] {text:"The arrival is recorded, but no carriage is present. The sound has returned from the unlisted platform.",color:"gray"}
