# THE COPY BAY — a sealed room beyond the old sublevel door. The corridor floor key releases the latch.
# A simple outside pressure plate releases the Records House entry door; the inner Copy Bay keeps its separate key.
setblock ~1 ~-1 ~6 minecraft:polished_deepslate
setblock ~1 ~0 ~6 minecraft:stone_pressure_plate[powered=false]
setblock ~0 ~-11 ~14 minecraft:polished_blackstone_button[face=floor,facing=north,powered=false]
fill ~-4 ~-13 ~17 ~4 ~-6 ~24 minecraft:deepslate_bricks hollow
fill ~-3 ~-13 ~18 ~3 ~-13 ~23 minecraft:polished_deepslate
fill ~-3 ~-12 ~18 ~3 ~-7 ~23 minecraft:air
# A doorway is deliberately cut through the near end wall so the old iron door leads somewhere.
fill ~0 ~-11 ~17 ~0 ~-10 ~17 minecraft:air
# The shelf arrangement is mirrored relative to the main Records House.
fill ~-2 ~-12 ~19 ~-2 ~-9 ~22 minecraft:bookshelf
fill ~2 ~-12 ~19 ~2 ~-9 ~22 minecraft:chiseled_bookshelf[facing=west,slot_0_occupied=false,slot_1_occupied=false,slot_2_occupied=false,slot_3_occupied=false,slot_4_occupied=false,slot_5_occupied=false]
setblock ~0 ~-12 ~21 minecraft:cartography_table
setblock ~-1 ~-12 ~21 minecraft:lectern[facing=east,has_book=false]
setblock ~1 ~-12 ~21 minecraft:lantern[hanging=false]
setblock ~0 ~-12 ~19 minecraft:barrel[facing=up]
setblock ~-3 ~-12 ~22 minecraft:chiseled_deepslate
setblock ~3 ~-12 ~22 minecraft:chiseled_deepslate
fill ~-3 ~-11 ~18 ~-3 ~-8 ~18 minecraft:polished_blackstone_bricks
fill ~3 ~-11 ~18 ~3 ~-8 ~18 minecraft:polished_blackstone_bricks
setblock ~-3 ~-7 ~18 minecraft:iron_chain[axis=y]
setblock ~3 ~-7 ~18 minecraft:iron_chain[axis=y]
setblock ~-3 ~-8 ~18 minecraft:soul_lantern[hanging=true]
setblock ~3 ~-8 ~18 minecraft:soul_lantern[hanging=true]
item replace block ~0 ~-12 ~19 container.13 with minecraft:written_book[written_book_content={"title":"Copy Bay Index","author":"E. Vale","generation":0,"pages":["Both cards list this room. Neither plan has a door. I asked Bell to mark the door on her copy only.","When she came back, the other card was still warm. It gave the width of the opening to the inch. We had only measured one hinge.","Send the two cards to Listening Place for comparison. Do not label either one first."]}] 1

fill ~-1 ~-12 ~7 ~1 ~-10 ~8 minecraft:air
fill ~-1 ~-13 ~7 ~1 ~-13 ~9 minecraft:polished_deepslate
setblock ~0 ~-12 ~8 minecraft:polished_deepslate_stairs[facing=south]
setblock ~0 ~-12 ~17 minecraft:polished_deepslate_stairs[facing=north]
