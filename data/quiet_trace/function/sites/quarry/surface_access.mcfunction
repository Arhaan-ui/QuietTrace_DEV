# A short, unmistakable surface portal joins the survey trail to the top stair.
# Keep this pass after the weighhouse and all excavation so later writes cannot
# close the stair throat. Feet remain at the existing surface datum (Y -1).
fill ~-1 ~0 ~-40 ~1 ~3 ~-34 minecraft:air
fill ~-1 ~-1 ~-39 ~1 ~-1 ~-34 minecraft:polished_deepslate
fill ~-2 ~-1 ~-39 ~-2 ~2 ~-34 minecraft:deepslate_bricks
fill ~2 ~-1 ~-39 ~2 ~2 ~-34 minecraft:deepslate_bricks
# Turn east from the upper stair onto the existing weighhouse entry deck.
# The single stair absorbs its one-block rise without requiring a jump.
fill ~2 ~0 ~-34 ~7 ~2 ~-34 minecraft:air
fill ~8 ~1 ~-34 ~11 ~3 ~-34 minecraft:air
fill ~2 ~-1 ~-34 ~6 ~-1 ~-34 minecraft:polished_deepslate
setblock ~2 ~-1 ~-34 minecraft:yellow_terracotta
setblock ~7 ~-1 ~-34 minecraft:polished_deepslate_stairs[facing=east]
fill ~-2 ~3 ~-39 ~2 ~3 ~-39 minecraft:dark_oak_log[axis=x]
fill ~-2 ~3 ~-34 ~2 ~3 ~-34 minecraft:dark_oak_log[axis=x]
setblock ~-2 ~2 ~-38 minecraft:lantern
setblock ~2 ~2 ~-38 minecraft:lantern
setblock ~-2 ~2 ~-35 minecraft:lantern
setblock ~2 ~2 ~-35 minecraft:lantern
setblock ~0 ~-1 ~-39 minecraft:yellow_terracotta
setblock ~-3 ~1 ~-38 minecraft:dark_oak_log[axis=y]
setblock ~-2 ~1 ~-38 minecraft:dark_oak_wall_sign[facing=east]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["MORROW CUT","STAIRS ↓","Line Zero","Rail below"]}}
