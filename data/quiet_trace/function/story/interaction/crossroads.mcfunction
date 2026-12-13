function quiet_trace:story/visit/crossroads
setblock ~17 ~1 ~-6 minecraft:iron_door[facing=east,half=lower,hinge=left,open=true,powered=false]
setblock ~17 ~2 ~-6 minecraft:iron_door[facing=east,half=upper,hinge=left,open=true,powered=false]
setblock ~15 ~1 ~-8 minecraft:oxidized_copper_bulb[lit=true,powered=false]
particle minecraft:ash ~17 ~2 ~-6 0.3 0.2 0.3 0.01 14 force @a[gamemode=survival,distance=..24]
tellraw @a[gamemode=survival,distance=..32] {text:"The left-hand gate opens. The right track returns to the same platform; the line continues only through the left passage.",color:"gray"}

# When the left-hand warning is defied, the old iron door is removed and the rail is restored through its frame.
fill ~17 ~1 ~-6 ~17 ~2 ~-6 minecraft:air
setblock ~17 ~1 ~-6 minecraft:rail[shape=east_west]
