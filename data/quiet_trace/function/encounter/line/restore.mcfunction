# Only operate the replaceable pieces of the installed point. Never dig through an obstruction.
execute if block ~-21 ~-13 ~ minecraft:redstone_block run setblock ~-21 ~-13 ~ minecraft:polished_blackstone
execute if block ~18 ~-13 ~ minecraft:redstone_block run setblock ~18 ~-13 ~ minecraft:polished_blackstone
execute if block ~21 ~-12 ~1 minecraft:rail[shape=north_south] run setblock ~21 ~-12 ~1 minecraft:air
execute if block ~22 ~-12 ~ minecraft:air run setblock ~22 ~-12 ~ minecraft:rail[shape=east_west]
execute if block ~21 ~-12 ~ minecraft:rail run setblock ~21 ~-12 ~ minecraft:rail[shape=east_west]
execute if block ~-15 ~-11 ~2 minecraft:waxed_exposed_copper_bulb[lit=true] run setblock ~-15 ~-11 ~2 minecraft:waxed_exposed_copper_bulb[lit=false]
execute if block ~-5 ~-11 ~2 minecraft:waxed_exposed_copper_bulb[lit=true] run setblock ~-5 ~-11 ~2 minecraft:waxed_exposed_copper_bulb[lit=false]
execute if block ~5 ~-11 ~2 minecraft:waxed_exposed_copper_bulb[lit=true] run setblock ~5 ~-11 ~2 minecraft:waxed_exposed_copper_bulb[lit=false]
execute if block ~15 ~-11 ~2 minecraft:waxed_exposed_copper_bulb[lit=true] run setblock ~15 ~-11 ~2 minecraft:waxed_exposed_copper_bulb[lit=false]
