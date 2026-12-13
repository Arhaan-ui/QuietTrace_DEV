function quiet_trace:story/visit/switchyard
fill ~22 ~1 ~-2 ~22 ~3 ~2 minecraft:air
setblock ~22 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~-15 ~2 ~-12 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~15 ~2 ~12 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~0 ~1 ~10 minecraft:oxidized_copper_bulb[lit=true,powered=false]
# The outer sidings remain buffers; only the centre line is released.
setblock ~22 ~1 ~4 minecraft:iron_door[facing=east,half=lower,hinge=left,open=true,powered=false]
setblock ~22 ~2 ~4 minecraft:iron_door[facing=east,half=upper,hinge=left,open=true,powered=false]
tellraw @a[gamemode=survival,distance=..40] {text:"The three points align. The centre rail gate lifts and the signal-lock opens beside the line; the two outer tracks remain inspection sidings.",color:"gray"}
