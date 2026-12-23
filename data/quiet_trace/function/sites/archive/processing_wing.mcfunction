# Records House east wing. The corridor joins the reading hall at its east door.
# Keep the original vault cavity intact where the new wing overlaps it.
fill ~11 ~-12 ~-17 ~30 ~-5 ~2 minecraft:cobbled_deepslate replace minecraft:air
fill ~8 ~-12 ~-17 ~10 ~-5 ~-11 minecraft:cobbled_deepslate replace minecraft:air
fill ~-6 ~-3 ~-9 ~7 ~-1 ~-4 minecraft:cobbled_deepslate
fill ~-6 ~ ~-9 ~7 ~ ~-4 minecraft:polished_andesite
fill ~-6 ~1 ~-9 ~7 ~4 ~-4 minecraft:air
fill ~-6 ~1 ~-9 ~7 ~4 ~-9 minecraft:stone_bricks
# Preserve the central entry axis into the existing processing corridor.
fill ~-6 ~1 ~-4 ~-2 ~3 ~-4 minecraft:stone_bricks
fill ~2 ~1 ~-4 ~7 ~3 ~-4 minecraft:stone_bricks
fill ~-6 ~4 ~-9 ~7 ~4 ~-4 minecraft:stone_bricks
# Parcel counter at the junction. Leave three clear lanes across the hall.
fill ~-2 ~1 ~-8 ~2 ~1 ~-8 minecraft:birch_planks
fill ~-2 ~2 ~-8 ~-2 ~3 ~-8 minecraft:bookshelf
fill ~2 ~2 ~-8 ~2 ~3 ~-8 minecraft:bookshelf
fill ~-1 ~2 ~-9 ~1 ~3 ~-9 minecraft:glass
setblock ~0 ~2 ~-8 minecraft:lantern[hanging=false]
setblock ~-1 ~2 ~-8 minecraft:birch_slab[type=bottom]
# Twin brick porch piers carry a stepped roof over the existing entry walk.
fill ~-2 ~-1 ~7 ~2 ~-1 ~8 minecraft:stone_bricks
fill ~-2 ~1 ~8 ~-2 ~2 ~8 minecraft:bricks
fill ~2 ~1 ~8 ~2 ~2 ~8 minecraft:bricks
setblock ~-2 ~2 ~8 minecraft:stripped_spruce_log[axis=y]
setblock ~2 ~2 ~8 minecraft:stripped_spruce_log[axis=y]
fill ~-2 ~3 ~7 ~-2 ~3 ~8 minecraft:cut_sandstone
fill ~2 ~3 ~7 ~2 ~3 ~8 minecraft:cut_sandstone
fill ~-3 ~4 ~7 ~3 ~4 ~8 minecraft:deepslate_tiles
fill ~-3 ~4 ~9 ~3 ~4 ~9 minecraft:deepslate_tile_slab[type=top]
fill ~-2 ~5 ~5 ~2 ~5 ~8 minecraft:dark_oak_planks
fill ~-1 ~6 ~5 ~1 ~6 ~8 minecraft:deepslate_tile_slab[type=bottom]
setblock ~-2 ~3 ~7 minecraft:spruce_stairs[facing=south,half=top]
setblock ~2 ~3 ~7 minecraft:spruce_stairs[facing=south,half=top]
setblock ~-2 ~3 ~8 minecraft:spruce_slab[type=top]
setblock ~2 ~3 ~8 minecraft:spruce_slab[type=top]
fill ~-5 ~2 ~5 ~-3 ~2 ~5 minecraft:glass_pane
fill ~3 ~2 ~5 ~5 ~2 ~5 minecraft:glass_pane
setblock ~0 ~3 ~-3 minecraft:lantern[hanging=true]
fill ~7 ~-4 ~-17 ~30 ~-1 ~2 minecraft:cobbled_deepslate
fill ~8 ~ ~-16 ~29 ~ ~1 minecraft:polished_andesite
fill ~8 ~1 ~-16 ~29 ~6 ~1 minecraft:spruce_planks hollow
fill ~9 ~1 ~-15 ~28 ~5 ~0 minecraft:air
fill ~7 ~1 ~-8 ~9 ~3 ~-5 minecraft:air
fill ~-7 ~1 ~-8 ~-5 ~3 ~-5 minecraft:air
fill ~8 ~ ~-3 ~9 ~ ~0 minecraft:spruce_planks
fill ~7 ~6 ~-17 ~30 ~6 ~2 minecraft:stone_bricks
fill ~9 ~7 ~-15 ~28 ~7 ~0 minecraft:deepslate_tiles
fill ~11 ~8 ~-13 ~26 ~8 ~-2 minecraft:deepslate_tile_slab[type=bottom]
fill ~10 ~1 ~-16 ~10 ~1 ~-16 minecraft:stone_bricks
fill ~10 ~1 ~1 ~10 ~1 ~1 minecraft:stone_bricks
fill ~10 ~2 ~-16 ~10 ~5 ~-16 minecraft:stripped_spruce_log[axis=y]
fill ~10 ~2 ~1 ~10 ~5 ~1 minecraft:stripped_spruce_log[axis=y]
fill ~10 ~5 ~-15 ~10 ~5 ~0 minecraft:stripped_spruce_log[axis=z]
fill ~17 ~1 ~-16 ~17 ~1 ~-16 minecraft:stone_bricks
fill ~17 ~1 ~1 ~17 ~1 ~1 minecraft:stone_bricks
fill ~17 ~2 ~-16 ~17 ~5 ~-16 minecraft:stripped_spruce_log[axis=y]
fill ~17 ~2 ~1 ~17 ~5 ~1 minecraft:stripped_spruce_log[axis=y]
fill ~17 ~5 ~-15 ~17 ~5 ~0 minecraft:stripped_spruce_log[axis=z]
fill ~24 ~1 ~-16 ~24 ~1 ~-16 minecraft:stone_bricks
fill ~24 ~1 ~1 ~24 ~1 ~1 minecraft:stone_bricks
fill ~24 ~2 ~-16 ~24 ~5 ~-16 minecraft:stripped_spruce_log[axis=y]
fill ~24 ~2 ~1 ~24 ~5 ~1 minecraft:stripped_spruce_log[axis=y]
fill ~24 ~5 ~-15 ~24 ~5 ~0 minecraft:stripped_spruce_log[axis=z]
fill ~28 ~1 ~-16 ~28 ~1 ~-16 minecraft:stone_bricks
fill ~28 ~1 ~1 ~28 ~1 ~1 minecraft:stone_bricks
fill ~28 ~2 ~-16 ~28 ~5 ~-16 minecraft:stripped_spruce_log[axis=y]
fill ~28 ~2 ~1 ~28 ~5 ~1 minecraft:stripped_spruce_log[axis=y]
fill ~28 ~5 ~-15 ~28 ~5 ~0 minecraft:stripped_spruce_log[axis=z]
# Processing benches divide the wing into receiving, sorting and dispatch spaces.
fill ~12 ~1 ~-14 ~15 ~1 ~-13 minecraft:spruce_planks
setblock ~13 ~2 ~-13 minecraft:lectern[facing=south]
fill ~19 ~1 ~-14 ~22 ~2 ~-13 minecraft:stone_bricks
fill ~19 ~3 ~-14 ~22 ~3 ~-14 minecraft:barrel[facing=south]
fill ~25 ~1 ~-5 ~27 ~1 ~-3 minecraft:dark_oak_planks
setblock ~26 ~2 ~-4 minecraft:cartography_table
fill ~18 ~1 ~-15 ~18 ~4 ~-10 minecraft:stone_bricks
fill ~18 ~1 ~-5 ~18 ~4 ~0 minecraft:stone_bricks
setblock ~18 ~4 ~-8 minecraft:spruce_log[axis=z]
setblock ~10 ~3 ~0 minecraft:dark_oak_wall_sign[facing=north]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["PROCESSING","Records desk","",""]}}
# Low light levels prevent natural spawning in the occupied aisles.
setblock ~11 ~1 ~-11 minecraft:light[level=12] keep
setblock ~11 ~1 ~-4 minecraft:light[level=12] keep
setblock ~15 ~1 ~-11 minecraft:light[level=12] keep
setblock ~15 ~1 ~-4 minecraft:light[level=12] keep
setblock ~19 ~1 ~-11 minecraft:light[level=12] keep
setblock ~19 ~1 ~-4 minecraft:light[level=12] keep
setblock ~23 ~1 ~-11 minecraft:light[level=12] keep
setblock ~23 ~1 ~-4 minecraft:light[level=12] keep
setblock ~27 ~1 ~-11 minecraft:light[level=12] keep
setblock ~27 ~1 ~-4 minecraft:light[level=12] keep
# The courier annex door in the projecting south porch opens through this
# facade into the processing hall. Keep the two-block opening after this
# builder runs both directly and as a staged construction part.
fill ~16 ~1 ~1 ~16 ~2 ~1 minecraft:air
fill ~15 ~1 ~1 ~15 ~2 ~1 minecraft:stripped_spruce_log[axis=y]
fill ~15 ~3 ~1 ~17 ~3 ~1 minecraft:stripped_spruce_log[axis=x]
