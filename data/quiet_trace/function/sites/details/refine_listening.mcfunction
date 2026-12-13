# FINAL DETAIL PASS — THE LISTENING PLACE
# Four recording alcoves, acoustic baffles, cable runs, an observation slit and the one canonical receiver.
# The copper bulbs are the four recorded notes. Their order is animated by the final sequence.
setblock ~-6 ~-15 ~-6 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~6 ~-15 ~-6 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~-6 ~-15 ~6 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~6 ~-15 ~6 minecraft:oxidized_copper_bulb[lit=false,powered=false]
fill ~-8 ~-14 ~-8 ~-7 ~-14 ~-6 minecraft:polished_blackstone_bricks
fill ~7 ~-14 ~-8 ~8 ~-14 ~-6 minecraft:polished_blackstone_bricks
fill ~-8 ~-14 ~6 ~-7 ~-14 ~8 minecraft:polished_blackstone_bricks
fill ~7 ~-14 ~6 ~8 ~-14 ~8 minecraft:polished_blackstone_bricks
fill ~-5 ~-15 ~-9 ~5 ~-15 ~-9 minecraft:polished_blackstone_bricks
fill ~-5 ~-14 ~-9 ~5 ~-13 ~-9 minecraft:gray_stained_glass
setblock ~-4 ~-10 ~-9 minecraft:iron_chain[axis=y]
setblock ~4 ~-10 ~-9 minecraft:iron_chain[axis=y]
setblock ~-4 ~-11 ~-9 minecraft:soul_lantern[hanging=true]
setblock ~4 ~-11 ~-9 minecraft:soul_lantern[hanging=true]
fill ~-8 ~-15 ~-5 ~-8 ~-12 ~-5 minecraft:polished_blackstone_bricks
fill ~8 ~-15 ~5 ~8 ~-12 ~5 minecraft:polished_blackstone_bricks
setblock ~-8 ~-12 ~-5 minecraft:lantern[hanging=false]
setblock ~8 ~-12 ~5 minecraft:lantern[hanging=false]
fill ~-5 ~-15 ~4 ~-3 ~-15 ~4 minecraft:oxidized_cut_copper
fill ~3 ~-15 ~-4 ~5 ~-15 ~-4 minecraft:oxidized_cut_copper
setblock ~-4 ~-14 ~4 minecraft:lightning_rod[facing=up,waterlogged=false]
setblock ~4 ~-14 ~-4 minecraft:lightning_rod[facing=up,waterlogged=false]
setblock ~-2 ~-15 ~5 minecraft:note_block[instrument=harp,note=4,powered=false]
setblock ~2 ~-15 ~-5 minecraft:note_block[instrument=harp,note=7,powered=false]
# Receiver pedestal and single physical action. It is not a vote: every playthrough has the same solution.
setblock ~0 ~-16 ~4 minecraft:polished_blackstone_bricks
setblock ~0 ~-15 ~4 minecraft:polished_blackstone_bricks
setblock ~0 ~-14 ~4 minecraft:polished_blackstone_bricks
setblock ~0 ~-14 ~3 minecraft:stone_button[face=wall,facing=north,powered=false]
# Clear a two-block standing space in front of the button; the central amethyst column otherwise blocks it.
fill ~0 ~-15 ~2 ~0 ~-14 ~2 minecraft:air
setblock ~-1 ~-15 ~4 minecraft:chiseled_polished_blackstone
setblock ~1 ~-15 ~4 minecraft:chiseled_polished_blackstone
setblock ~0 ~-15 ~5 minecraft:amethyst_block
setblock ~0 ~-14 ~5 minecraft:lightning_rod[facing=up,waterlogged=false]
setblock ~-2 ~-16 ~5 minecraft:polished_deepslate_stairs[facing=east,half=bottom,shape=straight,waterlogged=false]
setblock ~2 ~-16 ~5 minecraft:polished_deepslate_stairs[facing=west,half=bottom,shape=straight,waterlogged=false]
