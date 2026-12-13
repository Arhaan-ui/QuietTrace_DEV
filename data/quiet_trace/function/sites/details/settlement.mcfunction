# Quiet Trace architectural detail pass — settlement
# Finished village lane: distinct roof silhouettes, chimneys, garden beds, fences, lamps and furnishings.
fill ~-19 ~0 ~-14 ~19 ~0 ~14 minecraft:coarse_dirt
fill ~-5 ~0 ~-2 ~5 ~0 ~2 minecraft:gravel
fill ~-18 ~0 ~-12 ~-7 ~0 ~-12 minecraft:stone_bricks
fill ~5 ~0 ~-12 ~16 ~0 ~-12 minecraft:stone_bricks
fill ~-6 ~5 ~-12 ~-6 ~6 ~-12 minecraft:bricks
setblock ~-18 ~4 ~-7 minecraft:spruce_log[axis=y]
setblock ~-18 ~4 ~-6 minecraft:spruce_log[axis=y]
setblock ~-6 ~4 ~-7 minecraft:spruce_log[axis=y]
setblock ~-6 ~4 ~-6 minecraft:spruce_log[axis=y]
fill ~-18 ~5 ~-7 ~-6 ~5 ~-7 minecraft:spruce_stairs[facing=north,half=bottom,shape=straight,waterlogged=false]
fill ~-18 ~5 ~-6 ~-6 ~5 ~-6 minecraft:spruce_stairs[facing=south,half=bottom,shape=straight,waterlogged=false]
fill ~5 ~5 ~-12 ~15 ~5 ~-12 minecraft:birch_stairs[facing=north,half=bottom,shape=straight,waterlogged=false]
fill ~5 ~5 ~-4 ~15 ~5 ~-4 minecraft:birch_stairs[facing=south,half=bottom,shape=straight,waterlogged=false]
fill ~-7 ~5 ~5 ~5 ~5 ~5 minecraft:stone_brick_stairs[facing=north,half=bottom,shape=straight,waterlogged=false]
fill ~-7 ~5 ~13 ~5 ~5 ~13 minecraft:stone_brick_stairs[facing=south,half=bottom,shape=straight,waterlogged=false]
fill ~-15 ~1 ~-11 ~-15 ~4 ~-11 minecraft:stripped_oak_log[axis=y]
fill ~-9 ~1 ~-11 ~-9 ~4 ~-11 minecraft:stripped_oak_log[axis=y]
fill ~7 ~1 ~-11 ~7 ~4 ~-11 minecraft:stripped_birch_log[axis=y]
fill ~13 ~1 ~-11 ~13 ~4 ~-11 minecraft:stripped_birch_log[axis=y]
setblock ~-15 ~2 ~-11 minecraft:glass_pane
setblock ~-9 ~2 ~-11 minecraft:glass_pane
setblock ~7 ~2 ~-11 minecraft:glass_pane
setblock ~13 ~2 ~-11 minecraft:glass_pane
fill ~-16 ~6 ~-9 ~-16 ~8 ~-9 minecraft:bricks
fill ~14 ~6 ~-9 ~14 ~8 ~-9 minecraft:stone_bricks
setblock ~-16 ~9 ~-9 minecraft:campfire[lit=true,signal_fire=false,waterlogged=false]
setblock ~14 ~9 ~-9 minecraft:campfire[lit=true,signal_fire=false,waterlogged=false]
fill ~-19 ~0 ~-2 ~-19 ~1 ~5 minecraft:oak_fence
fill ~-19 ~0 ~5 ~-12 ~1 ~5 minecraft:oak_fence
fill ~-16 ~0 ~6 ~-16 ~0 ~12 minecraft:farmland[moisture=7]
fill ~-14 ~0 ~6 ~-14 ~0 ~12 minecraft:farmland[moisture=7]
setblock ~-16 ~1 ~7 minecraft:wheat[age=7]
setblock ~-14 ~1 ~8 minecraft:carrots[age=7]
setblock ~-16 ~1 ~10 minecraft:potatoes[age=7]
setblock ~-14 ~1 ~11 minecraft:beetroots[age=3]
setblock ~-11 ~1 ~7 minecraft:composter
setblock ~-10 ~1 ~7 minecraft:barrel[facing=up]
setblock ~-9 ~1 ~7 minecraft:lantern[hanging=false]
setblock ~8 ~1 ~-8 minecraft:crafting_table
setblock ~9 ~1 ~-8 minecraft:loom[facing=west]
setblock ~11 ~1 ~-8 minecraft:barrel[facing=up]
setblock ~12 ~1 ~-8 minecraft:potted_poppy
fill ~-4 ~0 ~-1 ~4 ~0 ~-1 minecraft:stone_bricks
fill ~-4 ~0 ~1 ~4 ~0 ~1 minecraft:stone_bricks
setblock ~-4 ~1 ~-1 minecraft:lantern[hanging=false]
setblock ~4 ~1 ~1 minecraft:lantern[hanging=false]

# Below the well: a carefully kept duplicate-room observation chamber.
# The dark glazed window suggests a second space beyond the wall without revealing a creature.
fill ~-3 ~-9 ~-5 ~3 ~-9 ~-5 minecraft:dark_oak_planks
fill ~-2 ~-8 ~-5 ~2 ~-7 ~-5 minecraft:black_stained_glass
fill ~-3 ~-8 ~-5 ~-3 ~-7 ~-5 minecraft:polished_blackstone_bricks
fill ~3 ~-8 ~-5 ~3 ~-7 ~-5 minecraft:polished_blackstone_bricks
fill ~-2 ~-10 ~-3 ~2 ~-10 ~-3 minecraft:dark_oak_fence
fill ~-2 ~-9 ~-3 ~2 ~-9 ~-3 minecraft:dark_oak_slab[type=top]
setblock ~-3 ~-10 ~-3 minecraft:lectern[facing=east,has_book=false]
setblock ~3 ~-10 ~-3 minecraft:lectern[facing=west,has_book=false]
setblock ~-4 ~-10 ~0 minecraft:lantern[hanging=false]
setblock ~4 ~-10 ~0 minecraft:lantern[hanging=false]
setblock ~-3 ~-10 ~3 minecraft:cartography_table
setblock ~-2 ~-10 ~3 minecraft:composter
setblock ~2 ~-10 ~3 minecraft:barrel[facing=up]
setblock ~3 ~-10 ~3 minecraft:potted_dead_bush
fill ~-4 ~-10 ~-1 ~-4 ~-8 ~-1 minecraft:cut_copper
fill ~4 ~-10 ~-1 ~4 ~-8 ~-1 minecraft:cut_copper
setblock ~-4 ~-7 ~-1 minecraft:lightning_rod[facing=up,waterlogged=false]
setblock ~4 ~-7 ~-1 minecraft:lightning_rod[facing=up,waterlogged=false]
# Keep the well hatch and ladder clear after laying the surrounding path slabs.
fill ~2 ~-10 ~1 ~2 ~1 ~1 minecraft:polished_deepslate
fill ~1 ~-10 ~1 ~1 ~0 ~1 minecraft:ladder[facing=west]
# A sealed duplicate room sits behind the dark observation window.
fill ~-3 ~-10 ~-8 ~3 ~-6 ~-6 minecraft:polished_blackstone_bricks hollow
fill ~-2 ~-9 ~-7 ~2 ~-7 ~-6 minecraft:air
fill ~-2 ~-10 ~-7 ~2 ~-10 ~-7 minecraft:dark_oak_planks
fill ~-1 ~-9 ~-7 ~1 ~-9 ~-7 minecraft:dark_oak_fence
fill ~-1 ~-8 ~-7 ~1 ~-8 ~-7 minecraft:dark_oak_slab[type=top]
setblock ~-1 ~-7 ~-7 minecraft:flower_pot
setblock ~1 ~-7 ~-7 minecraft:potted_dead_bush
setblock ~-2 ~-9 ~-7 minecraft:dark_oak_stairs[facing=east,half=bottom,shape=straight,waterlogged=false]
setblock ~2 ~-9 ~-7 minecraft:dark_oak_stairs[facing=west,half=bottom,shape=straight,waterlogged=false]
setblock ~2 ~-9 ~-8 minecraft:soul_lantern[hanging=false]
# Keep the well hatch and ladder clear after laying the surrounding path slabs.
fill ~2 ~-10 ~1 ~2 ~1 ~1 minecraft:polished_deepslate
fill ~1 ~-10 ~1 ~1 ~0 ~1 minecraft:ladder[facing=west]
