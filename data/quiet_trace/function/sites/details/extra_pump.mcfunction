# Basin-edge footing: only the outer rim is stone-backed; the central water remains open and visible.
fill ~-9 ~-1 ~-8 ~-9 ~-1 ~8 minecraft:polished_deepslate
fill ~9 ~-1 ~-8 ~9 ~-1 ~8 minecraft:polished_deepslate
fill ~-9 ~-1 ~-8 ~9 ~-1 ~-8 minecraft:polished_deepslate
fill ~-9 ~-1 ~8 ~9 ~-1 ~8 minecraft:polished_deepslate

# EXTRA FINISH — LOW WATER STATION. A full sluice assembly, pipe supports, filter beds and an instrument bench.
# Maintenance deck supports the filter equipment above the water; basin water remains below at y=-1.
fill ~-9 ~0 ~-10 ~9 ~0 ~-6 minecraft:polished_deepslate
fill ~-9 ~-1 ~-10 ~9 ~-1 ~-10 minecraft:gravel
fill ~-9 ~-1 ~10 ~9 ~-1 ~10 minecraft:gravel
fill ~-10 ~0 ~-10 ~-10 ~2 ~10 minecraft:deepslate_bricks
fill ~10 ~0 ~-10 ~10 ~2 ~10 minecraft:deepslate_bricks
fill ~-9 ~2 ~-10 ~9 ~2 ~-10 minecraft:stripped_dark_oak_log[axis=x]
fill ~-9 ~2 ~10 ~9 ~2 ~10 minecraft:stripped_dark_oak_log[axis=x]
fill ~-9 ~3 ~-10 ~9 ~3 ~-10 minecraft:dark_oak_slab[type=bottom]
fill ~-9 ~3 ~10 ~9 ~3 ~10 minecraft:dark_oak_slab[type=bottom]
fill ~-8 ~0 ~-8 ~8 ~0 ~-8 minecraft:cut_copper
fill ~-8 ~0 ~8 ~8 ~0 ~8 minecraft:cut_copper
fill ~-7 ~1 ~-8 ~7 ~1 ~-8 minecraft:iron_bars
fill ~-7 ~1 ~8 ~7 ~1 ~8 minecraft:iron_bars
setblock ~-7 ~1 ~-7 minecraft:cauldron
setblock ~-5 ~1 ~-7 minecraft:composter
setblock ~-3 ~1 ~-7 minecraft:barrel[facing=up]
setblock ~3 ~1 ~-7 minecraft:crafting_table
setblock ~6 ~1 ~-7 minecraft:stone_bricks
setblock ~5 ~1 ~-7 minecraft:grindstone[facing=west,face=wall]
fill ~-8 ~1 ~-4 ~-8 ~4 ~-4 minecraft:oxidized_copper
fill ~8 ~1 ~-4 ~8 ~4 ~-4 minecraft:weathered_copper
fill ~-8 ~4 ~-4 ~8 ~4 ~-4 minecraft:iron_chain[axis=x]
setblock ~-8 ~4 ~-4 minecraft:cut_copper
setblock ~8 ~4 ~-4 minecraft:cut_copper
setblock ~-8 ~5 ~-4 minecraft:lantern[hanging=false]
setblock ~8 ~5 ~-4 minecraft:lantern[hanging=false]
fill ~-4 ~0 ~-12 ~4 ~0 ~-12 minecraft:stone_bricks
fill ~-4 ~1 ~-12 ~-4 ~3 ~-12 minecraft:stone_brick_wall
fill ~4 ~1 ~-12 ~4 ~3 ~-12 minecraft:stone_brick_wall
fill ~-3 ~1 ~-12 ~3 ~1 ~-12 minecraft:iron_bars
# The control slot is intentionally left as iron bars; the working signal circuit is at the detector rails.
setblock ~-2 ~1 ~-12 minecraft:polished_deepslate
setblock ~2 ~1 ~-12 minecraft:polished_deepslate
setblock ~-2 ~2 ~-12 minecraft:lightning_rod[facing=up,waterlogged=false]
setblock ~2 ~2 ~-12 minecraft:lightning_rod[facing=up,waterlogged=false]
# A contained spillway runs beside the pump building, away from the journal barrel at x=-3.
fill ~11 ~-1 ~12 ~15 ~-1 ~18 minecraft:polished_deepslate
fill ~11 ~0 ~12 ~11 ~1 ~18 minecraft:stone_bricks
fill ~15 ~0 ~12 ~15 ~1 ~18 minecraft:stone_bricks
fill ~11 ~0 ~12 ~15 ~1 ~12 minecraft:stone_bricks
fill ~11 ~0 ~18 ~15 ~1 ~18 minecraft:stone_bricks
fill ~12 ~0 ~13 ~14 ~0 ~17 minecraft:water[level=0]
