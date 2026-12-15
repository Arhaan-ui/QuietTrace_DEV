# Raised cable frames mark the relay roof and carry the glazed service canopy.
fill ~-11 ~7 ~5 ~11 ~7 ~8 minecraft:stone_bricks replace minecraft:air
fill ~-10 ~8 ~6 ~-10 ~10 ~6 minecraft:stripped_dark_oak_log[axis=y] replace minecraft:air
fill ~0 ~8 ~6 ~0 ~10 ~6 minecraft:stripped_dark_oak_log[axis=y] replace minecraft:air
fill ~10 ~8 ~6 ~10 ~10 ~6 minecraft:stripped_dark_oak_log[axis=y] replace minecraft:air
fill ~-10 ~10 ~6 ~10 ~10 ~6 minecraft:stripped_spruce_log[axis=x] replace minecraft:air
fill ~-10 ~11 ~5 ~10 ~11 ~8 minecraft:deepslate_tile_slab[type=bottom] replace minecraft:air
fill ~-10 ~8 ~8 ~10 ~10 ~8 minecraft:glass_pane replace minecraft:air
execute if block ~-10 ~10 ~7 minecraft:air run setblock ~-10 ~10 ~7 minecraft:lantern[hanging=true]
execute if block ~10 ~10 ~7 minecraft:air run setblock ~10 ~10 ~7 minecraft:lantern[hanging=true]
