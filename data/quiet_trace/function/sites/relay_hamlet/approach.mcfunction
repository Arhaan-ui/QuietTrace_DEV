# Keep the line intact after the platform and gardens have been dressed.
fill ~-36 ~-1 ~-2 ~36 ~-1 ~2 minecraft:polished_deepslate
fill ~-36 ~0 ~0 ~17 ~2 ~0 minecraft:air
fill ~19 ~0 ~0 ~36 ~2 ~0 minecraft:air
fill ~-36 ~0 ~0 ~17 ~0 ~0 minecraft:rail[shape=east_west]
fill ~19 ~0 ~0 ~36 ~0 ~0 minecraft:rail[shape=east_west]
fill ~18 ~0 ~-2 ~18 ~2 ~2 minecraft:iron_bars
# A single perpendicular pedestrian crossing keeps the time inside the rail
# corridor short. Both side-wall openings align at the east edge of the village.
fill ~6 ~0 ~-4 ~8 ~3 ~-2 minecraft:air
fill ~6 ~0 ~2 ~8 ~3 ~4 minecraft:air
# Fit half-block shelves along both sides of the rail corridor. They smooth the
# one-block track trench without occupying the central three-wide cart sweep.
fill ~6 ~0 ~-3 ~8 ~0 ~-2 minecraft:polished_deepslate_slab[type=bottom]
fill ~6 ~0 ~2 ~8 ~0 ~3 minecraft:polished_deepslate_slab[type=bottom]
fill ~6 ~0 ~-4 ~8 ~0 ~-4 minecraft:yellow_terracotta
fill ~6 ~0 ~4 ~8 ~0 ~4 minecraft:yellow_terracotta
# Short diegetic warnings face each approach without narrowing the three-wide path.
setblock ~5 ~2 ~-4 minecraft:dark_oak_wall_sign[facing=north]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["RAIL CROSSING","Watch for carts","Cross straight","Keep track clear"]}}
setblock ~9 ~2 ~4 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["RAIL CROSSING","Watch for carts","Follow gravel","Keep track clear"]}}
fill ~6 ~-1 ~2 ~8 ~-1 ~4 minecraft:polished_deepslate
fill ~-30 ~5 ~-20 ~-10 ~5 ~-18 minecraft:dark_oak_stairs[facing=south]
fill ~-30 ~6 ~-17 ~-10 ~6 ~-16 minecraft:dark_oak_planks
fill ~-29 ~7 ~-15 ~-11 ~7 ~-12 minecraft:dark_oak_planks
fill ~-30 ~6 ~-11 ~-10 ~6 ~-10 minecraft:dark_oak_planks
fill ~-30 ~5 ~-9 ~-10 ~5 ~-7 minecraft:dark_oak_stairs[facing=north]
fill ~11 ~6 ~-19 ~29 ~6 ~-8 minecraft:deepslate_tiles
fill ~13 ~7 ~-17 ~27 ~7 ~-10 minecraft:polished_deepslate
fill ~15 ~8 ~-16 ~25 ~8 ~-11 minecraft:dark_oak_planks
fill ~-8 ~6 ~10 ~8 ~6 ~19 minecraft:stone_brick_slab[type=top]
fill ~-7 ~7 ~11 ~7 ~7 ~18 minecraft:stone_bricks
fill ~-2 ~2 ~14 ~2 ~2 ~14 minecraft:spruce_fence
setblock ~-4 ~1 ~15 minecraft:spruce_stairs[facing=west,half=bottom]
setblock ~4 ~1 ~15 minecraft:spruce_stairs[facing=east,half=bottom]
setblock ~-4 ~1 ~3 minecraft:stone_bricks
setblock ~-4 ~2 ~3 minecraft:lantern

# Carve inhabited rooms out of the lower course and keep all three doorways clear.
fill ~-28 ~1 ~-18 ~-11 ~1 ~-8 minecraft:air replace minecraft:spruce_planks
fill ~11 ~1 ~-18 ~28 ~1 ~-8 minecraft:air replace minecraft:spruce_planks
fill ~-12 ~1 ~10 ~12 ~1 ~19 minecraft:air replace minecraft:spruce_planks
fill ~-21 ~0 ~-22 ~21 ~0 ~-21 minecraft:gravel
fill ~-21 ~1 ~-22 ~21 ~2 ~-21 minecraft:air
fill ~-22 ~0 ~-20 ~-19 ~0 ~-20 minecraft:gravel
fill ~-22 ~1 ~-20 ~-19 ~2 ~-20 minecraft:air
fill ~19 ~0 ~-20 ~21 ~0 ~-20 minecraft:gravel
fill ~19 ~1 ~-20 ~21 ~2 ~-20 minecraft:air
fill ~-33 ~0 ~-22 ~-32 ~0 ~-5 minecraft:gravel
fill ~-33 ~1 ~-22 ~-32 ~2 ~-5 minecraft:air
fill ~-32 ~0 ~-6 ~-6 ~0 ~-5 minecraft:gravel
fill ~-32 ~1 ~-6 ~-6 ~2 ~-5 minecraft:air
fill ~-7 ~1 ~-5 ~-6 ~2 ~-4 minecraft:air
fill ~6 ~0 ~5 ~7 ~0 ~7 minecraft:gravel
fill ~0 ~0 ~7 ~7 ~0 ~8 minecraft:gravel
fill ~6 ~1 ~5 ~7 ~2 ~8 minecraft:air
fill ~0 ~1 ~7 ~6 ~2 ~8 minecraft:air
fill ~0 ~1 ~10 ~1 ~2 ~16 minecraft:air
setblock ~1 ~1 ~16 minecraft:lantern
