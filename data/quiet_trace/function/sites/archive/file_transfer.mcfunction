# A suspended file chain from the processing hoist meets a braced service lift.
setblock ~9 ~8 ~-2 minecraft:stripped_spruce_log[axis=x]
fill ~11 ~8 ~-2 ~16 ~8 ~-2 minecraft:stripped_spruce_log[axis=x]
fill ~18 ~8 ~-2 ~23 ~8 ~-2 minecraft:stripped_spruce_log[axis=x]
fill ~25 ~8 ~-2 ~26 ~8 ~-2 minecraft:stripped_spruce_log[axis=x]
fill ~9 ~8 ~-4 ~9 ~8 ~-3 minecraft:stripped_spruce_log[axis=z]
fill ~9 ~7 ~-2 ~23 ~7 ~-2 minecraft:iron_chain[axis=x]
fill ~9 ~7 ~-4 ~9 ~7 ~-3 minecraft:iron_chain[axis=z]

# The lift backing is founded in the vault wall and rises to the processing roof.
fill ~10 ~-12 ~-4 ~10 ~8 ~-4 minecraft:deepslate_bricks
fill ~9 ~-12 ~-4 ~9 ~6 ~-4 minecraft:air
fill ~9 ~-12 ~-4 ~9 ~6 ~-4 minecraft:ladder[facing=west]

# Open a two-wide, three-clearance service aisle through the lower catalogue racks.
fill ~5 ~-13 ~-4 ~8 ~-13 ~-3 minecraft:deepslate_tiles
fill ~5 ~-12 ~-4 ~8 ~-9 ~-3 minecraft:air
fill ~8 ~-8 ~-4 ~8 ~-8 ~-3 minecraft:deepslate_bricks
setblock ~6 ~-11 ~-4 minecraft:light[level=10] keep
setblock ~6 ~-11 ~-3 minecraft:light[level=10] keep

# A framed one-block door lets the reading-room ladder reach the lower south aisle.
fill ~5 ~-12 ~-2 ~5 ~-10 ~-2 minecraft:air
setblock ~5 ~-9 ~-2 minecraft:deepslate_bricks
fill ~5 ~-12 ~2 ~5 ~-10 ~2 minecraft:air
setblock ~5 ~-9 ~2 minecraft:deepslate_bricks

# The lower throat now opens through the final shelf row with a shallow, supported step.
fill ~-1 ~-12 ~8 ~1 ~-9 ~8 minecraft:air
fill ~-1 ~-12 ~8 ~1 ~-12 ~8 minecraft:polished_deepslate_stairs[facing=south,half=bottom,shape=straight,waterlogged=false]
setblock ~2 ~-10 ~8 minecraft:dark_oak_wall_sign[facing=west]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["COPY BAY","Lower files","Follow aisle","Key at end"]}}
