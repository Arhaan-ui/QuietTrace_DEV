# RECEIVER ACCESS — the outside plate opens the iron door without a hidden OP action.
setblock ~1 ~-1 ~6 minecraft:cobbled_deepslate
setblock ~1 ~0 ~6 minecraft:stone_pressure_plate[powered=false]
# Four floor-key pedestals stand beside the four existing surveyor lecterns.
setblock ~-7 ~-16 ~1 minecraft:polished_deepslate
setblock ~-7 ~-15 ~1 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~7 ~-16 ~-1 minecraft:polished_deepslate
setblock ~7 ~-15 ~-1 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~1 ~-16 ~-7 minecraft:polished_deepslate
setblock ~1 ~-15 ~-7 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~-1 ~-16 ~7 minecraft:polished_deepslate
setblock ~-1 ~-15 ~7 minecraft:stone_button[face=floor,facing=north,powered=false]
# Four small indicator bulbs sit one tile beyond the corresponding keys.
setblock ~-7 ~-16 ~2 minecraft:polished_deepslate
setblock ~-7 ~-15 ~2 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~7 ~-16 ~-2 minecraft:polished_deepslate
setblock ~7 ~-15 ~-2 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~2 ~-16 ~-7 minecraft:polished_deepslate
setblock ~2 ~-15 ~-7 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~-2 ~-16 ~7 minecraft:polished_deepslate
setblock ~-2 ~-15 ~7 minecraft:oxidized_copper_bulb[lit=false,powered=false]
