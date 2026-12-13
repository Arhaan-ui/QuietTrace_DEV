function quiet_trace:story/visit/copy_vault
fill ~19 ~1 ~-2 ~19 ~3 ~2 minecraft:air
setblock ~19 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~19 ~1 ~4 minecraft:iron_door[facing=east,half=lower,hinge=left,open=true,powered=false]
setblock ~19 ~2 ~4 minecraft:iron_door[facing=east,half=upper,hinge=left,open=true,powered=false]
setblock ~0 ~1 ~2 minecraft:oxidized_copper_bulb[lit=true,powered=false]
particle minecraft:ash ~19 ~2 ~0 0.25 0.25 0.25 0.01 18 force @a[gamemode=survival,distance=..24]
tellraw @a[gamemode=survival,distance=..32] {text:"All four copies agree. The dates are older than the surveyors. The centre rail gate lifts, and the duplicate-index side room unlocks. The main line continues east.",color:"gray"}
