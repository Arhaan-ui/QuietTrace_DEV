# surface down 2-block transition; solid deepslate embankment, powered rail and framed clearance.
fill ~0 ~-1 ~-3 ~0 ~-1 ~3 minecraft:deepslate_bricks
fill ~0 ~0 ~-3 ~0 ~0 ~3 minecraft:polished_deepslate
setblock ~0 ~0 ~0 minecraft:redstone_block
fill ~0 ~2 ~-2 ~0 ~3 ~2 minecraft:air
fill ~0 ~1 ~-3 ~0 ~3 ~-3 minecraft:deepslate_bricks
fill ~0 ~1 ~3 ~0 ~3 ~3 minecraft:deepslate_bricks
fill ~0 ~4 ~-3 ~0 ~4 ~3 minecraft:deepslate_tiles
setblock ~0 ~1 ~0 minecraft:powered_rail[shape=ascending_west,powered=true]
fill ~1 ~-1 ~-3 ~1 ~-1 ~3 minecraft:polished_deepslate
setblock ~1 ~-1 ~0 minecraft:redstone_block
fill ~1 ~1 ~-2 ~1 ~2 ~2 minecraft:air
fill ~1 ~0 ~-3 ~1 ~2 ~-3 minecraft:deepslate_bricks
fill ~1 ~0 ~3 ~1 ~2 ~3 minecraft:deepslate_bricks
fill ~1 ~3 ~-3 ~1 ~3 ~3 minecraft:deepslate_tiles
setblock ~1 ~0 ~0 minecraft:powered_rail[shape=ascending_west,powered=true]
