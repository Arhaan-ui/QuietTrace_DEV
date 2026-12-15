# Twin indicators above the two original sluice handles.
setblock ~-5 ~2 ~-6 minecraft:polished_deepslate
setblock ~5 ~2 ~-6 minecraft:polished_deepslate
setblock ~-5 ~3 ~-6 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~5 ~3 ~-6 minecraft:oxidized_copper_bulb[lit=false,powered=false]

# Inverted gauge chamber below the water. A second, lit instrument bench behind glass.
fill ~-2 ~-7 ~-2 ~4 ~-2 ~5 minecraft:polished_deepslate hollow
fill ~-1 ~-2 ~-1 ~3 ~-2 ~4 minecraft:glass
fill ~-1 ~-6 ~3 ~3 ~-6 ~3 minecraft:stripped_spruce_log[axis=x]
setblock ~-1 ~-5 ~3 minecraft:lantern
setblock ~3 ~-5 ~3 minecraft:lantern
setblock ~1 ~-5 ~3 minecraft:lectern[facing=north]
fill ~-1 ~-7 ~0 ~3 ~-7 ~1 minecraft:white_concrete
setblock ~1 ~-7 ~0 minecraft:sea_lantern
fill ~-1 ~-4 ~-2 ~3 ~-4 ~-2 minecraft:cut_copper
fill ~-1 ~-5 ~-2 ~3 ~-5 ~-2 minecraft:oxidized_copper
fill ~-1 ~-3 ~-2 ~3 ~-3 ~-2 minecraft:waxed_copper_block
# Give both north indicators actual posts and leave a walk to the glass.
fill ~-5 ~1 ~-6 ~-5 ~2 ~-6 minecraft:polished_deepslate
fill ~5 ~1 ~-6 ~5 ~2 ~-6 minecraft:polished_deepslate
fill ~-2 ~0 ~-3 ~4 ~0 ~-2 minecraft:cut_copper
fill ~-1 ~0 ~-1 ~3 ~0 ~4 minecraft:glass
fill ~-1 ~-1 ~-1 ~3 ~-1 ~4 minecraft:water
fill ~-1 ~1 ~-1 ~3 ~2 ~4 minecraft:air
fill ~-1 ~0 ~5 ~3 ~0 ~6 minecraft:cut_copper
