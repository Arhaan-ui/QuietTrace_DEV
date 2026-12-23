# The lower archive is a working room, not a ring of overlapping counters.
# Reclaim the central ladder landing while leaving its original backing intact.
fill ~-2 ~-12 ~-1 ~0 ~-12 ~1 minecraft:polished_deepslate
setblock ~1 ~-12 ~-1 minecraft:polished_deepslate
setblock ~1 ~-12 ~1 minecraft:polished_deepslate
fill ~2 ~-12 ~-1 ~2 ~-12 ~-1 minecraft:polished_deepslate
fill ~2 ~-12 ~1 ~2 ~-12 ~1 minecraft:polished_deepslate
setblock ~0 ~-11 ~0 minecraft:air

# Remove duplicate counter rows and decorative stations from the late detail
# passes. The two original reading desks and the map-copy desk remain in place.
fill ~-5 ~-12 ~-7 ~5 ~-11 ~-7 minecraft:air
fill ~-5 ~-12 ~7 ~5 ~-11 ~7 minecraft:air
fill ~0 ~-12 ~-6 ~2 ~-12 ~-6 minecraft:air
fill ~-7 ~-12 ~-8 ~-6 ~-12 ~-8 minecraft:air
setblock ~-6 ~-11 ~-8 minecraft:air
fill ~-5 ~-12 ~-8 ~-3 ~-9 ~-8 minecraft:chiseled_bookshelf[facing=south,slot_0_occupied=false,slot_1_occupied=false,slot_2_occupied=false,slot_3_occupied=false,slot_4_occupied=false,slot_5_occupied=false]
fill ~6 ~-12 ~8 ~7 ~-12 ~8 minecraft:air
setblock ~6 ~-11 ~8 minecraft:air
fill ~3 ~-12 ~8 ~5 ~-9 ~8 minecraft:chiseled_bookshelf[facing=north,slot_0_occupied=false,slot_1_occupied=false,slot_2_occupied=false,slot_3_occupied=false,slot_4_occupied=false,slot_5_occupied=false]

# A restrained dark-wood inlay marks the southbound file aisle from the ladder
# to the Copy Bay passage. Leave the three-block stair opening at z=8 intact.
fill ~0 ~-12 ~2 ~0 ~-12 ~7 minecraft:dark_oak_planks

# Face the paired lecterns toward clear standing positions off the counter ends.
setblock ~-4 ~-11 ~-2 minecraft:lectern[facing=north,has_book=false]
setblock ~4 ~-11 ~2 minecraft:lectern[facing=south,has_book=false]

# Move the conservation-room lectern one block off the timed wall fitting.
# Its east-facing reading position at x=-34,z=4 has clear headroom; the four
# exhibit lamp coordinates and the gold-tile control remain unchanged.
setblock ~-33 ~2 ~3 minecraft:air
setblock ~-33 ~2 ~4 minecraft:lectern[facing=east,has_book=false]
