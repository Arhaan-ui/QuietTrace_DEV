# ULTRA DETAIL — NORTH CUT SIGNAL CABIN, a working manual test panel beside the platform.
# The station detector sounds a bell; its note block sits on a gold resonator.
setblock ~0 ~0 ~2 minecraft:gold_block
fill ~-20 ~-1 ~-8 ~-14 ~-1 ~-2 minecraft:polished_deepslate
fill ~-20 ~0 ~-8 ~-14 ~3 ~-2 minecraft:stone_bricks hollow
# The real floor is y=-1; clear the shell's interior bottom to preserve normal room height.
fill ~-19 ~0 ~-7 ~-15 ~0 ~-3 minecraft:air
fill ~-20 ~0 ~-8 ~-20 ~3 ~-8 minecraft:cracked_stone_bricks
fill ~-14 ~0 ~-2 ~-14 ~3 ~-2 minecraft:mossy_stone_bricks
fill ~-19 ~-1 ~-7 ~-15 ~-1 ~-3 minecraft:spruce_planks
fill ~-21 ~4 ~-9 ~-13 ~4 ~-1 minecraft:deepslate_tiles
fill ~-19 ~5 ~-7 ~-15 ~5 ~-3 minecraft:dark_oak_slab[type=bottom]
fill ~-17 ~0 ~-2 ~-17 ~1 ~-2 minecraft:air
setblock ~-17 ~0 ~-2 minecraft:spruce_door[facing=south,half=lower,hinge=left,open=false,powered=false]
setblock ~-17 ~1 ~-2 minecraft:spruce_door[facing=south,half=upper,hinge=left,open=false,powered=false]
fill ~-20 ~2 ~-6 ~-20 ~2 ~-4 minecraft:iron_bars
fill ~-14 ~2 ~-6 ~-14 ~2 ~-4 minecraft:iron_bars
# A floor-mounted lever powers two supported dust tiles and a signal lamp. It is independent of the detector bell circuit.
setblock ~-18 ~0 ~-5 minecraft:polished_blackstone_bricks
setblock ~-18 ~1 ~-5 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~-17 ~0 ~-5 minecraft:polished_blackstone_bricks
setblock ~-16 ~0 ~-5 minecraft:polished_blackstone_bricks
setblock ~-15 ~0 ~-5 minecraft:polished_blackstone_bricks
setblock ~-17 ~1 ~-5 minecraft:redstone_wire
setblock ~-16 ~1 ~-5 minecraft:redstone_wire
setblock ~-15 ~1 ~-5 minecraft:redstone_lamp
setblock ~-15 ~0 ~-5 minecraft:polished_blackstone_bricks
setblock ~-18 ~0 ~-7 minecraft:cartography_table
setblock ~-16 ~0 ~-7 minecraft:barrel[facing=south]
setblock ~-15 ~0 ~-7 minecraft:lantern[hanging=false]
setblock ~-16 ~0 ~-4 minecraft:barrel[facing=south]
item replace block ~-16 ~0 ~-4 container.13 with minecraft:written_book[written_book_content={title:'Signal Cabinet Sheet',author:'Ilyan Rook',generation:0,pages:['The lever in this hut only tests the lamp. The small handle beside the west platform rail is the release. Load the cart and board before pulling it. The station bell is different: a cart crossing the plate makes it ring. The lamp can be switched by hand, but the bell answers movement.','Mara and I tested the lower line. Four plates, four notes, one for each surveyor. The last stretch has no plate. It is not broken. The empty part is part of the circuit.']}] 1
setblock ~-19 ~3 ~-3 minecraft:iron_chain[axis=y]
setblock ~-19 ~2 ~-3 minecraft:lantern[hanging=true]
fill ~-20 ~-1 ~-1 ~-14 ~-1 ~1 minecraft:coarse_dirt
setblock ~-20 ~0 ~0 minecraft:cracked_stone_bricks
setblock ~-14 ~0 ~0 minecraft:mossy_stone_bricks
