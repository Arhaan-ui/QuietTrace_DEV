# The western index tower rises from the dispatch hall's structural frame.
# The dispatch roof used to continue through the tower footprint and clip its
# lower room. End the roof at the tower walls, then keep the tower's own floor
# as a separate deck above the hall.
fill ~-22 ~9 ~-7 ~-16 ~14 ~2 minecraft:air
fill ~-22 ~0 ~-7 ~-22 ~15 ~-7 minecraft:stripped_dark_oak_log[axis=y]
fill ~-22 ~0 ~2 ~-22 ~15 ~2 minecraft:stripped_dark_oak_log[axis=y]
fill ~-16 ~0 ~-7 ~-16 ~15 ~-7 minecraft:stripped_dark_oak_log[axis=y]
fill ~-16 ~0 ~2 ~-16 ~15 ~2 minecraft:stripped_dark_oak_log[axis=y]
fill ~-23 ~14 ~-8 ~-15 ~14 ~3 minecraft:deepslate_tile_slab[type=bottom]
# Four bearing beams seat the tower floor on its continuous timber posts.
fill ~-22 ~14 ~-7 ~-16 ~14 ~-7 minecraft:stripped_dark_oak_log[axis=x]
fill ~-22 ~14 ~2 ~-16 ~14 ~2 minecraft:stripped_dark_oak_log[axis=x]
fill ~-22 ~14 ~-6 ~-22 ~14 ~1 minecraft:stripped_dark_oak_log[axis=z]
fill ~-16 ~14 ~-6 ~-16 ~14 ~1 minecraft:stripped_dark_oak_log[axis=z]
fill ~-22 ~15 ~-7 ~-16 ~15 ~2 minecraft:dark_oak_planks
# The shell starts above the timber floor. A hollow cuboid here would put a
# solid masonry layer through the first occupied storey.
fill ~-21 ~16 ~-6 ~-17 ~22 ~1 minecraft:air
fill ~-22 ~16 ~-7 ~-22 ~22 ~2 minecraft:stone_bricks
fill ~-16 ~16 ~-7 ~-16 ~22 ~2 minecraft:stone_bricks
fill ~-21 ~16 ~-7 ~-17 ~22 ~-7 minecraft:stone_bricks
fill ~-21 ~16 ~2 ~-17 ~22 ~2 minecraft:stone_bricks
fill ~-22 ~23 ~-7 ~-16 ~23 ~2 minecraft:stone_bricks
fill ~-21 ~19 ~-6 ~-17 ~19 ~1 minecraft:dark_oak_planks
# The ladder passes through both floors and stops at the upper landing.
fill ~-22 ~6 ~-5 ~-22 ~20 ~-5 minecraft:stripped_dark_oak_log[axis=y]
fill ~-21 ~6 ~-5 ~-21 ~20 ~-5 minecraft:ladder[facing=east]
fill ~-16 ~17 ~-4 ~-16 ~18 ~-2 minecraft:glass_pane
fill ~-16 ~21 ~-4 ~-16 ~22 ~-2 minecraft:glass_pane
fill ~-20 ~17 ~-7 ~-18 ~18 ~-7 minecraft:glass_pane
fill ~-20 ~21 ~2 ~-18 ~22 ~2 minecraft:glass_pane
setblock ~-18 ~16 ~0 minecraft:lectern[facing=north]
setblock ~-18 ~20 ~-4 minecraft:cartography_table
setblock ~-20 ~18 ~-1 minecraft:lantern[hanging=true]
setblock ~-20 ~22 ~-1 minecraft:lantern[hanging=true]
# A narrow card-file bay uses the tower's masonry wall as its back and leaves
# the ladder landing and both window lines open.
fill ~-21 ~16 ~-1 ~-21 ~18 ~1 minecraft:chiseled_bookshelf[facing=east,slot_0_occupied=false,slot_1_occupied=false,slot_2_occupied=false,slot_3_occupied=false,slot_4_occupied=false,slot_5_occupied=false]
# Stepped eaves sit on the masonry shell.
# Stepped eaves sit on the masonry shell.
fill ~-23 ~24 ~-8 ~-15 ~24 ~3 minecraft:deepslate_tiles
fill ~-22 ~25 ~-7 ~-16 ~25 ~2 minecraft:deepslate_tiles
fill ~-21 ~26 ~-6 ~-17 ~26 ~1 minecraft:deepslate_tiles
fill ~-20 ~27 ~-5 ~-18 ~27 ~0 minecraft:deepslate_tile_slab[type=bottom]
# A full-height ridge footing reaches the base of the lightning rod.
setblock ~-19 ~27 ~-2 minecraft:deepslate_tiles
setblock ~-19 ~28 ~-2 minecraft:lightning_rod[facing=up]
