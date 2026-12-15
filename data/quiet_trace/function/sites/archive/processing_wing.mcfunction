# Records House east wing. The corridor joins the reading hall at its east door.
fill ~8 ~-12 ~-17 ~30 ~-5 ~2 minecraft:cobbled_deepslate replace minecraft:air
fill ~-6 ~-3 ~-9 ~7 ~-1 ~-4 minecraft:cobbled_deepslate
fill ~-6 ~ ~-9 ~7 ~ ~-4 minecraft:polished_andesite
fill ~-6 ~1 ~-9 ~7 ~4 ~-4 minecraft:air
fill ~-6 ~1 ~-9 ~7 ~4 ~-9 minecraft:tuff_bricks
fill ~-6 ~1 ~-4 ~7 ~4 ~-4 minecraft:tuff_bricks
fill ~-6 ~4 ~-9 ~7 ~4 ~-4 minecraft:stone_bricks
setblock ~0 ~3 ~-3 minecraft:lantern[hanging=true]
fill ~7 ~-4 ~-17 ~30 ~-1 ~2 minecraft:cobbled_deepslate
fill ~8 ~ ~-16 ~29 ~ ~1 minecraft:polished_andesite
fill ~8 ~1 ~-16 ~29 ~6 ~1 minecraft:tuff_bricks hollow
fill ~9 ~1 ~-15 ~28 ~5 ~0 minecraft:air
fill ~7 ~1 ~-8 ~9 ~3 ~-5 minecraft:air
fill ~-7 ~1 ~-8 ~-5 ~3 ~-5 minecraft:air
fill ~8 ~ ~-3 ~9 ~ ~0 minecraft:spruce_planks
fill ~7 ~6 ~-17 ~30 ~6 ~2 minecraft:stone_bricks
fill ~9 ~7 ~-15 ~28 ~7 ~0 minecraft:deepslate_tiles
fill ~11 ~8 ~-13 ~26 ~8 ~-2 minecraft:deepslate_tile_slab[type=bottom]
fill ~10 ~1 ~-16 ~10 ~5 ~-16 minecraft:stone_bricks
fill ~10 ~1 ~1 ~10 ~5 ~1 minecraft:stone_bricks
fill ~10 ~5 ~-15 ~10 ~5 ~0 minecraft:stripped_spruce_log[axis=z]
setblock ~10 ~4 ~-8 minecraft:lantern[hanging=true]
fill ~17 ~1 ~-16 ~17 ~5 ~-16 minecraft:stone_bricks
fill ~17 ~1 ~1 ~17 ~5 ~1 minecraft:stone_bricks
fill ~17 ~5 ~-15 ~17 ~5 ~0 minecraft:stripped_spruce_log[axis=z]
setblock ~17 ~4 ~-8 minecraft:lantern[hanging=true]
fill ~24 ~1 ~-16 ~24 ~5 ~-16 minecraft:stone_bricks
fill ~24 ~1 ~1 ~24 ~5 ~1 minecraft:stone_bricks
fill ~24 ~5 ~-15 ~24 ~5 ~0 minecraft:stripped_spruce_log[axis=z]
setblock ~24 ~4 ~-8 minecraft:lantern[hanging=true]
fill ~28 ~1 ~-16 ~28 ~5 ~-16 minecraft:stone_bricks
fill ~28 ~1 ~1 ~28 ~5 ~1 minecraft:stone_bricks
fill ~28 ~5 ~-15 ~28 ~5 ~0 minecraft:stripped_spruce_log[axis=z]
setblock ~28 ~4 ~-8 minecraft:lantern[hanging=true]
# Processing benches divide the wing into receiving, sorting and dispatch spaces.
fill ~12 ~1 ~-14 ~15 ~2 ~-13 minecraft:spruce_planks
setblock ~13 ~3 ~-13 minecraft:lectern[facing=south]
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
