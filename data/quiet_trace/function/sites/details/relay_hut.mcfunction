# West relay house. Bench test circuit is independent of the railway.
fill ~-22 ~0 ~6 ~-14 ~0 ~14 minecraft:spruce_planks
fill ~-22 ~1 ~6 ~-14 ~4 ~14 minecraft:tuff_bricks
fill ~-21 ~1 ~7 ~-15 ~4 ~13 minecraft:air
fill ~-22 ~1 ~6 ~-22 ~4 ~6 minecraft:stripped_spruce_log
fill ~-22 ~1 ~14 ~-22 ~4 ~14 minecraft:stripped_spruce_log
fill ~-22 ~2 ~8 ~-22 ~3 ~12 minecraft:light_gray_stained_glass
fill ~-14 ~1 ~6 ~-14 ~4 ~6 minecraft:stripped_spruce_log
fill ~-14 ~1 ~14 ~-14 ~4 ~14 minecraft:stripped_spruce_log
fill ~-14 ~2 ~8 ~-14 ~3 ~12 minecraft:light_gray_stained_glass
fill ~-22 ~4 ~6 ~-14 ~4 ~6 minecraft:dark_oak_log[axis=x]
fill ~-20 ~2 ~6 ~-16 ~3 ~6 minecraft:iron_bars
fill ~-22 ~4 ~14 ~-14 ~4 ~14 minecraft:dark_oak_log[axis=x]
fill ~-20 ~2 ~14 ~-16 ~3 ~14 minecraft:iron_bars
fill ~-14 ~1 ~9 ~-14 ~3 ~10 minecraft:air
fill ~-14 ~4 ~9 ~-14 ~4 ~10 minecraft:waxed_weathered_cut_copper
fill ~-23 ~5 ~5 ~-13 ~5 ~15 minecraft:deepslate_tiles
fill ~-22 ~6 ~7 ~-14 ~6 ~13 minecraft:deepslate_tile_slab
fill ~-22 ~4 ~10 ~-14 ~4 ~10 minecraft:dark_oak_log[axis=x]
setblock ~-18 ~3 ~10 minecraft:lantern[hanging=true]
fill ~-21 ~1 ~8 ~-17 ~1 ~8 minecraft:polished_deepslate
setblock ~-17 ~2 ~8 minecraft:redstone_lamp
fill ~-21 ~2 ~8 ~-18 ~2 ~8 minecraft:redstone_wire
setblock ~-21 ~1 ~9 minecraft:lever[face=wall,facing=south]
setblock ~-19 ~1 ~9 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["BENCH TEST","Lamp circuit","only",""]}}
fill ~-21 ~1 ~12 ~-17 ~1 ~12 minecraft:cartography_table
setblock ~-21 ~2 ~12 minecraft:flower_pot
setblock ~-20 ~2 ~12 minecraft:flower_pot
setblock ~-19 ~2 ~12 minecraft:flower_pot
setblock ~-18 ~2 ~12 minecraft:flower_pot
setblock ~-16 ~1 ~12 minecraft:barrel[facing=up]
item replace block ~-16 ~1 ~12 container.13 with minecraft:written_book[written_book_content={title:"West Relay Sheet",author:"Mara Bell",generation:0,pages:["One lamp on the bench. Four down the cut. Touch the lever if you like. The lamp takes its current from this room alone.","I had Rook take the return wire out altogether. He gave it to me in a coil. We stood here with a metre of it between our hands and listened to the reply.","The quarry key is in the floor below the striped steps. Take the ladder down and follow the yellow edge west."]}] 1
setblock ~-13 ~2 ~8 minecraft:dark_oak_wall_sign[facing=east]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["WEST RELAY","Test bench","& shift file",""]}}
# Two-wide stone inlay makes the relay threshold visibly continuous with the lower stair landing.
fill ~-13 ~1 ~9 ~-3 ~3 ~10 minecraft:air
fill ~-13 ~0 ~9 ~-3 ~0 ~10 minecraft:polished_deepslate
setblock ~-13 ~0 ~9 minecraft:yellow_terracotta
setblock ~-13 ~0 ~10 minecraft:yellow_terracotta
