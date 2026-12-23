# Quiet Trace architectural detail pass — archive
# Library craft: labelled storage bays, reading desks, cataloguing counter and a stronger lower-level layout.
fill ~-9 ~-12 ~-9 ~-9 ~-9 ~9 minecraft:dark_oak_planks
fill ~9 ~-12 ~-9 ~9 ~-9 ~9 minecraft:dark_oak_planks
fill ~-8 ~-12 ~-9 ~8 ~-12 ~-9 minecraft:chiseled_bookshelf[facing=south,slot_0_occupied=false,slot_1_occupied=false,slot_2_occupied=false,slot_3_occupied=false,slot_4_occupied=false,slot_5_occupied=false]
fill ~-8 ~-12 ~9 ~8 ~-12 ~9 minecraft:chiseled_bookshelf[facing=north,slot_0_occupied=false,slot_1_occupied=false,slot_2_occupied=false,slot_3_occupied=false,slot_4_occupied=false,slot_5_occupied=false]
# Separate work counters leave cross-aisles around the original central ladder.
# The staged builder may have laid the earlier, wider dais before this pass.
fill ~-2 ~-12 ~-2 ~2 ~-12 ~-2 minecraft:air
fill ~-2 ~-12 ~2 ~2 ~-12 ~2 minecraft:air
fill ~-5 ~-12 ~-2 ~-3 ~-12 ~-2 minecraft:dark_oak_planks
fill ~3 ~-12 ~-2 ~5 ~-12 ~-2 minecraft:dark_oak_planks
fill ~-5 ~-12 ~2 ~-3 ~-12 ~2 minecraft:dark_oak_planks
fill ~3 ~-12 ~2 ~5 ~-12 ~2 minecraft:dark_oak_planks
setblock ~-4 ~-11 ~-2 minecraft:lectern[facing=east,has_book=false]
setblock ~4 ~-11 ~2 minecraft:lectern[facing=west,has_book=false]
setblock ~-3 ~-11 ~-2 minecraft:candle[lit=true,candles=2,waterlogged=false]
setblock ~3 ~-11 ~2 minecraft:candle[lit=true,candles=2,waterlogged=false]
setblock ~-8 ~-12 ~0 minecraft:barrel[facing=up]
setblock ~8 ~-12 ~0 minecraft:barrel[facing=up]
setblock ~-8 ~-11 ~0 minecraft:lantern[hanging=false]
setblock ~8 ~-11 ~0 minecraft:lantern[hanging=false]
setblock ~0 ~-12 ~-6 minecraft:cartography_table
setblock ~1 ~-12 ~-6 minecraft:composter
setblock ~2 ~-12 ~-6 minecraft:potted_dead_bush
fill ~-10 ~-12 ~-5 ~-10 ~-8 ~5 minecraft:iron_bars
fill ~10 ~-12 ~-5 ~10 ~-8 ~5 minecraft:iron_bars
