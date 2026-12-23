# TRAIL CAIRN - QT_TRAIL_2
summon minecraft:marker ~ ~ ~ {Tags:["qt_trail","qt_trail_2"]}
# snow-visible survey pylon: high-contrast survey pylon, rooted into a 3x3 stone footing for snow and ridge visibility.
fill ~-1 ~-1 ~-1 ~1 ~-1 ~1 minecraft:cobbled_deepslate
fill ~-1 ~0 ~-1 ~1 ~0 ~1 minecraft:mossy_stone_bricks
fill ~0 ~1 ~0 ~0 ~11 ~0 minecraft:deepslate_bricks
setblock ~0 ~10 ~0 minecraft:weathered_copper
setblock ~0 ~11 ~0 minecraft:chiseled_deepslate
setblock ~0 ~12 ~0 minecraft:lightning_rod[facing=up,waterlogged=false]
setblock ~1 ~8 ~0 minecraft:spruce_log[axis=x]
setblock ~1 ~7 ~0 minecraft:iron_chain[axis=y]
setblock ~1 ~6 ~0 minecraft:lantern[hanging=true]
setblock ~-1 ~6 ~0 minecraft:cracked_deepslate_bricks
setblock ~0 ~-1 ~0 minecraft:stone_bricks
setblock ~0 ~0 ~0 minecraft:mossy_cobblestone
setblock ~0 ~1 ~0 minecraft:stone_brick_wall
fill ~-1 ~0 ~-1 ~1 ~0 ~1 minecraft:polished_andesite
setblock ~0 ~2 ~0 minecraft:chiseled_stone_bricks
setblock ~0 ~3 ~0 minecraft:lantern[hanging=false]
setblock ~-2 ~-1 ~0 minecraft:stone_bricks
setblock ~2 ~-1 ~0 minecraft:stone_bricks
setblock ~-2 ~0 ~0 minecraft:stone_brick_stairs[facing=east,half=bottom,shape=straight,waterlogged=false]
setblock ~2 ~0 ~0 minecraft:stone_brick_stairs[facing=west,half=bottom,shape=straight,waterlogged=false]

# The survey key is a pressure plate on the cairn shoulder. The three keys must be pressed in order.
setblock ~1 ~1 ~0 minecraft:stone_pressure_plate[powered=false]
setblock ~2 ~0 ~0 minecraft:polished_andesite
setblock ~2 ~1 ~0 minecraft:spruce_sign[rotation=4,waterlogged=false]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["SECOND MARK","STEP ON PLATE","ONE MARK LEFT","KEEP THIS LINE"]},back_text:{has_glowing_text:1b,color:"yellow",messages:["SECOND MARK","STEP ON PLATE","ONE MARK LEFT","KEEP THIS LINE"]}}

# FUNCTIONAL WAYFINDING BEACON: a complete 3x3 iron base and a real beacon block.
fill ~3 ~-1 ~-1 ~5 ~-1 ~1 minecraft:iron_block
setblock ~4 ~0 ~0 minecraft:beacon
fill ~4 ~1 ~0 ~4 ~24 ~0 minecraft:air
