# underground up 1-block transition; solid deepslate embankment, powered rail and framed clearance.
fill ~0 ~-2 ~-3 ~0 ~-1 ~3 minecraft:deepslate_bricks
fill ~0 ~-1 ~-3 ~0 ~-1 ~3 minecraft:polished_deepslate
setblock ~0 ~-1 ~0 minecraft:redstone_block
setblock ~0 ~1 ~0 minecraft:air
fill ~0 ~1 ~-2 ~0 ~4 ~2 minecraft:air
fill ~0 ~0 ~-3 ~0 ~3 ~-3 minecraft:deepslate_bricks
fill ~0 ~0 ~3 ~0 ~3 ~3 minecraft:deepslate_bricks
fill ~0 ~4 ~-3 ~0 ~4 ~3 minecraft:deepslate_tiles
setblock ~0 ~0 ~0 minecraft:powered_rail[shape=ascending_east,powered=true]
