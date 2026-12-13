# Quiet Trace architectural detail pass — cairn
# A deliberate four-point survey marker rather than a bare pillar.
fill ~-5 ~-1 ~-5 ~5 ~-1 ~5 minecraft:coarse_dirt
fill ~-4 ~0 ~-4 ~4 ~0 ~4 minecraft:gravel
fill ~-3 ~0 ~-3 ~3 ~0 ~3 minecraft:moss_block
setblock ~-4 ~1 ~0 minecraft:stone_brick_wall
setblock ~4 ~1 ~0 minecraft:stone_brick_wall
setblock ~0 ~1 ~-4 minecraft:stone_brick_wall
setblock ~0 ~1 ~4 minecraft:stone_brick_wall
setblock ~-4 ~2 ~0 minecraft:chiseled_stone_bricks
setblock ~4 ~2 ~0 minecraft:chiseled_stone_bricks
setblock ~0 ~2 ~-4 minecraft:chiseled_stone_bricks
setblock ~0 ~2 ~4 minecraft:chiseled_stone_bricks
setblock ~-2 ~1 ~-2 minecraft:mossy_stone_brick_stairs[facing=south,half=bottom,shape=straight,waterlogged=false]
setblock ~2 ~1 ~-2 minecraft:mossy_stone_brick_stairs[facing=west,half=bottom,shape=straight,waterlogged=false]
setblock ~-2 ~1 ~2 minecraft:mossy_stone_brick_stairs[facing=east,half=bottom,shape=straight,waterlogged=false]
setblock ~2 ~1 ~2 minecraft:mossy_stone_brick_stairs[facing=north,half=bottom,shape=straight,waterlogged=false]
setblock ~-3 ~1 ~-3 minecraft:dead_bush
setblock ~3 ~1 ~3 minecraft:dead_bush
setblock ~-3 ~1 ~3 minecraft:fern
setblock ~3 ~1 ~-3 minecraft:fern
setblock ~0 ~1 ~-2 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~0 ~1 ~2 minecraft:stone_button[face=floor,facing=south,powered=false]

# The existing north/south keys are completed by matching east/west keys.
setblock ~-2 ~1 ~0 minecraft:stone_button[face=floor,facing=west,powered=false]
setblock ~2 ~1 ~0 minecraft:stone_button[face=floor,facing=east,powered=false]
