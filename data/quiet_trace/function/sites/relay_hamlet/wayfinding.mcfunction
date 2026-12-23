# The three houses have distinct work roles; each yellow instruction sits beside its real key.
fill ~28 ~6 ~-19 ~28 ~9 ~-17 minecraft:bricks
fill ~27 ~10 ~-19 ~29 ~10 ~-17 minecraft:polished_blackstone_bricks
setblock ~20 ~7 ~-13 minecraft:lantern[hanging=true]

setblock ~-25 ~2 ~-9 minecraft:dark_oak_wall_sign[facing=north]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["POST ROOM","Press key once","At each house","Bell is last"]}}
setblock ~25 ~2 ~-9 minecraft:dark_oak_wall_sign[facing=north]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["MAP ROOM","Press key once","At each house","Bell is last"]}}
setblock ~0 ~2 ~19 minecraft:dark_oak_wall_sign[facing=north]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["KEEPER HOUSE","Press key once","At each house","Bell is last"]}}
setblock ~2 ~2 ~4 minecraft:dark_oak_wall_sign[facing=east]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["THREE KEYS","Press bell once","After all three","Then follow the line"]}}
