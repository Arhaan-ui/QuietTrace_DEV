# The left door continues through a supported covered passage to an outward
# north-facing trail portal. The west/right return loop remains self-contained.
fill ~28 ~1 ~-7 ~28 ~3 ~-5 minecraft:air
fill ~29 ~-2 ~-8 ~100 ~-1 ~-4 minecraft:cobbled_deepslate
fill ~29 ~0 ~-8 ~100 ~0 ~-4 minecraft:polished_deepslate
fill ~29 ~1 ~-8 ~100 ~3 ~-8 minecraft:deepslate_bricks
fill ~29 ~1 ~-4 ~100 ~3 ~-4 minecraft:deepslate_bricks
fill ~29 ~4 ~-8 ~100 ~4 ~-4 minecraft:deepslate_tiles
fill ~29 ~1 ~-7 ~100 ~3 ~-5 minecraft:air
# Turn north into a framed exit. Keep the portal opening aligned with its saved
# adaptive walking connector.
fill ~97 ~-2 ~-32 ~100 ~-1 ~-8 minecraft:cobbled_deepslate
fill ~97 ~0 ~-32 ~100 ~0 ~-8 minecraft:polished_deepslate
fill ~97 ~1 ~-32 ~97 ~3 ~-8 minecraft:deepslate_bricks
fill ~100 ~1 ~-32 ~100 ~3 ~-8 minecraft:deepslate_bricks
fill ~97 ~4 ~-32 ~100 ~4 ~-8 minecraft:deepslate_tiles
fill ~98 ~1 ~-31 ~99 ~3 ~-8 minecraft:air
fill ~98 ~1 ~-32 ~99 ~3 ~-32 minecraft:air
fill ~98 ~4 ~-34 ~99 ~4 ~-32 minecraft:spruce_log[axis=x]
setblock ~98 ~3 ~-33 minecraft:lantern[hanging=true]
setblock ~99 ~3 ~-33 minecraft:lantern[hanging=true]
setblock ~98 ~2 ~-31 minecraft:dark_oak_wall_sign[facing=east]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["LEFT CONTINUES","Trail beyond","The junction",""]}}

# A supported return-to-daylight ladder at the far end connects the deep branch
# to its surface route. The saved campaign port is the cap at local Y+39.
fill ~97 ~4 ~-35 ~100 ~40 ~-29 minecraft:cobbled_deepslate hollow
fill ~98 ~4 ~-34 ~99 ~40 ~-30 minecraft:air
fill ~98 ~38 ~-34 ~99 ~38 ~-30 minecraft:polished_deepslate
fill ~98 ~38 ~-32 ~99 ~38 ~-32 minecraft:air
fill ~97 ~38 ~-35 ~100 ~38 ~-35 minecraft:deepslate_bricks
fill ~97 ~38 ~-29 ~100 ~38 ~-29 minecraft:deepslate_bricks
fill ~97 ~39 ~-35 ~100 ~42 ~-35 minecraft:deepslate_bricks
fill ~97 ~39 ~-29 ~100 ~42 ~-29 minecraft:deepslate_bricks
fill ~97 ~39 ~-34 ~97 ~42 ~-30 minecraft:deepslate_bricks
fill ~100 ~39 ~-34 ~100 ~42 ~-30 minecraft:deepslate_bricks
fill ~98 ~39 ~-34 ~99 ~42 ~-30 minecraft:air
fill ~99 ~1 ~-31 ~99 ~37 ~-31 minecraft:ladder[facing=west]
setblock ~99 ~38 ~-31 minecraft:polished_deepslate
setblock ~98 ~38 ~-31 minecraft:polished_deepslate
setblock ~99 ~39 ~-31 minecraft:air
setblock ~98 ~39 ~-31 minecraft:air
setblock ~99 ~40 ~-31 minecraft:air
setblock ~98 ~40 ~-31 minecraft:air
setblock ~99 ~41 ~-31 minecraft:air
setblock ~98 ~41 ~-31 minecraft:air
setblock ~99 ~42 ~-31 minecraft:air
setblock ~98 ~42 ~-31 minecraft:air
# Step up from the ladder landing through the north-facing portal. This block
# is the exact surface port saved for the campaign's left-continuation trail.
setblock ~98 ~39 ~-32 minecraft:polished_deepslate
setblock ~99 ~39 ~-32 minecraft:polished_deepslate
