# Shallow document slots line the north wall; the central recess stays clear.
fill ~-11 ~1 ~-19 ~11 ~1 ~-18 minecraft:polished_blackstone_bricks replace minecraft:air
fill ~-11 ~4 ~-19 ~11 ~4 ~-18 minecraft:dark_oak_planks replace minecraft:air
fill ~-11 ~2 ~-19 ~-11 ~3 ~-18 minecraft:dark_oak_log[axis=y] replace minecraft:air
fill ~-5 ~2 ~-19 ~-5 ~3 ~-18 minecraft:dark_oak_log[axis=y] replace minecraft:air
fill ~5 ~2 ~-19 ~5 ~3 ~-18 minecraft:dark_oak_log[axis=y] replace minecraft:air
fill ~11 ~2 ~-19 ~11 ~3 ~-18 minecraft:dark_oak_log[axis=y] replace minecraft:air
fill ~-10 ~2 ~-19 ~-6 ~3 ~-19 minecraft:chiseled_bookshelf[facing=south] replace minecraft:air
fill ~6 ~2 ~-19 ~10 ~3 ~-19 minecraft:chiseled_bookshelf[facing=south] replace minecraft:air
# Four equally placed yellow plaques identify the four index keys; the centre stays unmarked.
setblock ~-13 ~1 ~-6 minecraft:dark_oak_sign[rotation=8,waterlogged=false]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["NORTHWEST KEY","Press once","Any order","One of four"]},back_text:{has_glowing_text:1b,color:"yellow",messages:["NORTHWEST KEY","Press once","Any order","One of four"]}}
setblock ~13 ~1 ~-6 minecraft:dark_oak_sign[rotation=8,waterlogged=false]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["NORTHEAST KEY","Press once","Any order","One of four"]},back_text:{has_glowing_text:1b,color:"yellow",messages:["NORTHEAST KEY","Press once","Any order","One of four"]}}
setblock ~-13 ~1 ~6 minecraft:dark_oak_sign[rotation=8,waterlogged=false]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["SOUTHWEST KEY","Press once","Any order","One of four"]},back_text:{has_glowing_text:1b,color:"yellow",messages:["SOUTHWEST KEY","Press once","Any order","One of four"]}}
setblock ~13 ~1 ~6 minecraft:dark_oak_sign[rotation=8,waterlogged=false]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["SOUTHEAST KEY","Press once","Any order","One of four"]},back_text:{has_glowing_text:1b,color:"yellow",messages:["SOUTHEAST KEY","Press once","Any order","One of four"]}}
