# Short yellow guidance keeps the layered Records House legible without resolving its mystery.
setblock ~3 ~1 ~0 minecraft:dark_oak_wall_sign[facing=east]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["LOWER INDEX","Take ladder","Read both files","Compare marks"]}}
setblock ~3 ~-10 ~0 minecraft:dark_oak_wall_sign[facing=east]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["TWO FILES","Read both","Check the dates","Then use key"]}}
# A three-wide, three-high throat leads to the existing lower door; keep its supported floor and controls.
fill ~-1 ~-12 ~9 ~1 ~-12 ~16 minecraft:polished_deepslate
fill ~-1 ~-11 ~9 ~1 ~-9 ~15 minecraft:air
# Keep the Copy Bay sign pier and sign beside the aisle, clear of the floor button and doorway.
fill ~3 ~-13 ~14 ~3 ~-9 ~14 minecraft:tuff_bricks
setblock ~2 ~-10 ~14 minecraft:dark_oak_wall_sign[facing=west]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["COPY BAY","Black floor key","Opens door ahead","Press once"]}}
