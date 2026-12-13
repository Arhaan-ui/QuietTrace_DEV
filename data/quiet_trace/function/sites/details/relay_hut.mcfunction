# WEST RELAY HUT — a small rail-maintenance outbuilding above Line Zero's west end.
# The footprint is outside the old quarry pit and the underground track, with a clear two-block doorway.
fill ~-22 ~-1 ~6 ~-14 ~-1 ~14 minecraft:polished_deepslate
fill ~-22 ~0 ~6 ~-14 ~3 ~14 minecraft:deepslate_bricks hollow
fill ~-21 ~0 ~7 ~-15 ~0 ~13 minecraft:spruce_planks
# Reinforced corners and a patched, overhanging roof.
fill ~-21 ~0 ~7 ~-21 ~3 ~7 minecraft:stripped_spruce_log[axis=y]
fill ~-15 ~0 ~7 ~-15 ~3 ~7 minecraft:stripped_spruce_log[axis=y]
fill ~-21 ~0 ~13 ~-21 ~3 ~13 minecraft:stripped_spruce_log[axis=y]
fill ~-15 ~0 ~13 ~-15 ~3 ~13 minecraft:stripped_spruce_log[axis=y]
fill ~-23 ~4 ~5 ~-13 ~4 ~15 minecraft:deepslate_tiles
fill ~-21 ~5 ~7 ~-15 ~5 ~13 minecraft:dark_oak_slab[type=bottom]
# A copper repair patch, exposed rafters and a small gutter make the hut visibly older.
fill ~-20 ~4 ~6 ~-16 ~4 ~6 minecraft:weathered_copper
fill ~-22 ~4 ~8 ~-22 ~4 ~12 minecraft:dark_oak_slab[type=bottom]
fill ~-14 ~4 ~8 ~-14 ~4 ~12 minecraft:dark_oak_slab[type=bottom]
fill ~-22 ~0 ~8 ~-22 ~3 ~8 minecraft:mossy_stone_bricks
fill ~-14 ~0 ~12 ~-14 ~3 ~12 minecraft:cracked_deepslate_bricks
# Narrow barred windows on both long walls.
fill ~-22 ~2 ~9 ~-22 ~2 ~11 minecraft:iron_bars
fill ~-14 ~2 ~9 ~-14 ~2 ~11 minecraft:iron_bars
# Cut the doorway through the south wall and fit a real door.
fill ~-18 ~1 ~14 ~-18 ~2 ~14 minecraft:air
setblock ~-18 ~1 ~14 minecraft:spruce_door[facing=south,half=lower,hinge=left,open=false,powered=false]
setblock ~-18 ~2 ~14 minecraft:spruce_door[facing=south,half=upper,hinge=left,open=false,powered=false]
# Workbench, shelves and storage. The record barrel faces the clear aisle.
setblock ~-20 ~1 ~8 minecraft:cartography_table
setblock ~-16 ~1 ~8 minecraft:smithing_table
setblock ~-20 ~1 ~12 minecraft:barrel[facing=south]
item replace block ~-20 ~1 ~12 container.13 with minecraft:written_book[written_book_content={title:'West Relay Sheet',author:'Mara Bell',generation:0,pages:['The small hut stands above the west end of Line Zero. The iron hatch is inside the quarry cut. The ladder reaches a side aisle beside the track. The minecart is kept in the west locker.','The lever on this panel only tests the relay lamp. The separate handle at the west end-stop releases the cart after the rider boards. The four detector plates below make the notes when a cart passes. The last stretch has no plate. Do not add one.']}] 1
setblock ~-16 ~1 ~12 minecraft:composter
setblock ~-18 ~1 ~11 minecraft:loom[facing=north]
setblock ~-18 ~1 ~10 minecraft:lantern[hanging=false]
setblock ~-20 ~1 ~10 minecraft:lantern[hanging=false]
# A genuine, self-contained test circuit: wall lever -> supported dust line -> one lamp.
fill ~-18 ~1 ~8 ~-15 ~1 ~8 minecraft:polished_blackstone_bricks
setblock ~-18 ~1 ~9 minecraft:lever[face=wall,facing=south,powered=false]
fill ~-18 ~2 ~8 ~-16 ~2 ~8 minecraft:redstone_wire
setblock ~-15 ~2 ~8 minecraft:redstone_lamp
# A gravel apron joins the door to the quarry floor without covering the hatch.
fill ~-21 ~-1 ~15 ~-15 ~-1 ~17 minecraft:coarse_dirt
fill ~-20 ~0 ~15 ~-16 ~0 ~17 minecraft:gravel
setblock ~-21 ~0 ~14 minecraft:mossy_stone_bricks
setblock ~-15 ~0 ~14 minecraft:cracked_stone_bricks
