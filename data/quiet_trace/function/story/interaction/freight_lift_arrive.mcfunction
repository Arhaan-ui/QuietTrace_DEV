function quiet_trace:story/visit/freight_lift
fill ~18 ~1 ~-2 ~18 ~3 ~2 minecraft:air
setblock ~18 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~22 ~16 ~-8 minecraft:iron_door[facing=east,half=lower,hinge=left,open=true,powered=false]
setblock ~22 ~17 ~-8 minecraft:iron_door[facing=east,half=upper,hinge=left,open=true,powered=false]
setblock ~-5 ~2 ~-15 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~5 ~2 ~-15 minecraft:oxidized_copper_bulb[lit=true,powered=false]
tellraw @a[gamemode=survival,distance=..34] {text:"The lift records its arrival before its own departure. The east rail gate releases.",color:"gray"}
