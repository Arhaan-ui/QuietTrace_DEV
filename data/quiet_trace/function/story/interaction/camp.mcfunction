function quiet_trace:story/visit/camp
setblock ~14 ~1 ~1 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~15 ~1 ~1 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~5 ~13 ~-4 minecraft:oak_trapdoor[facing=east,half=top,open=true,powered=false,waterlogged=false]
setblock ~8 ~13 ~-4 minecraft:oak_trapdoor[facing=west,half=top,open=true,powered=false,waterlogged=false]
particle minecraft:end_rod ~15 ~3 ~0 0.3 0.2 0.3 0.01 12 force @a[gamemode=survival,distance=..24]
tellraw @a[gamemode=survival,distance=..30] {text:"The two shutters lift together. The empty square changes position; the first ten survey sites do not.",color:"gray"}
