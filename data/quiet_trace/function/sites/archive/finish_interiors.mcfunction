# Records House interior joinery. This pass follows the complete shell and the
# exhibit write, and uses only physical furnishings and floor finishes.

# The public room is a small, warm reading lobby between the street, hall and
# lower index. The pressure plates, doorway and ladder shaft remain untouched.
fill ~-2 ~0 ~3 ~2 ~0 ~3 minecraft:dark_oak_planks
fill ~-1 ~0 ~1 ~1 ~0 ~2 minecraft:spruce_planks
fill ~-1 ~1 ~1 ~1 ~1 ~3 minecraft:brown_carpet
fill ~0 ~1 ~1 ~0 ~1 ~3 minecraft:white_carpet
fill ~-4 ~1 ~1 ~-4 ~1 ~2 minecraft:spruce_stairs[facing=east]
fill ~4 ~1 ~1 ~4 ~1 ~2 minecraft:spruce_stairs[facing=west]
fill ~-5 ~1 ~-2 ~-5 ~2 ~-1 minecraft:chiseled_bookshelf[facing=east,slot_0_occupied=false,slot_1_occupied=false,slot_2_occupied=false,slot_3_occupied=false,slot_4_occupied=false,slot_5_occupied=false]
fill ~5 ~1 ~-2 ~5 ~2 ~-1 minecraft:chiseled_bookshelf[facing=west,slot_0_occupied=false,slot_1_occupied=false,slot_2_occupied=false,slot_3_occupied=false,slot_4_occupied=false,slot_5_occupied=false]
fill ~-5 ~3 ~-2 ~-5 ~3 ~-1 minecraft:spruce_slab[type=bottom]
fill ~5 ~3 ~-2 ~5 ~3 ~-1 minecraft:spruce_slab[type=bottom]
setblock ~-3 ~1 ~0 minecraft:barrel[facing=up]
setblock ~-3 ~2 ~0 minecraft:lantern[hanging=false]
setblock ~-3 ~3 ~2 minecraft:lantern[hanging=true]
setblock ~3 ~3 ~2 minecraft:lantern[hanging=true]

# Keep a pair of darker inlaid bands around the original lower index counters.
# The ladder, lecterns, barrels and black floor key remain at their source cells.
fill ~-6 ~-13 ~-5 ~6 ~-13 ~-5 minecraft:dark_oak_planks
fill ~-6 ~-13 ~5 ~6 ~-13 ~5 minecraft:dark_oak_planks

# The Copy Bay's east-facing empty lectern has a clear standing recess and a
# simple visitor stool; the door and floor key remain exactly where authored.
fill ~-2 ~-12 ~21 ~-2 ~-10 ~21 minecraft:air
setblock ~-3 ~-12 ~21 minecraft:dark_oak_stairs[facing=east]
setblock ~-3 ~-12 ~20 minecraft:brown_carpet
setblock ~4 ~-10 ~20 minecraft:cracked_deepslate_bricks
setblock ~-4 ~-11 ~23 minecraft:cracked_deepslate_bricks
