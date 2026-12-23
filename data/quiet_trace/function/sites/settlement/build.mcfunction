# SITE 07 - LARKFIELD SETTLEMENT
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_settlement"]}
fill ~-18 ~0 ~-13 ~18 ~0 ~13 minecraft:coarse_dirt
fill ~-5 ~0 ~-3 ~5 ~0 ~3 minecraft:stone_bricks
# A stone-lined well with four inner stops to keep the source water contained.
fill ~-2 ~1 ~-2 ~2 ~1 ~2 minecraft:stone_brick_wall hollow
setblock ~0 ~1 ~0 minecraft:water
setblock ~1 ~1 ~0 minecraft:stone_bricks
setblock ~-1 ~1 ~0 minecraft:stone_bricks
setblock ~0 ~1 ~1 minecraft:stone_bricks
setblock ~0 ~1 ~-1 minecraft:stone_bricks
# An iron inspection hatch beside the well descends into the room below.
setblock ~1 ~1 ~1 minecraft:iron_trapdoor[facing=north,half=top,open=false,powered=false,waterlogged=false]
setblock ~2 ~1 ~1 minecraft:stone_bricks
fill ~1 ~-10 ~1 ~1 ~0 ~1 minecraft:air
fill ~2 ~-10 ~1 ~2 ~0 ~1 minecraft:polished_deepslate
fill ~1 ~-10 ~1 ~1 ~0 ~1 minecraft:ladder[facing=west]
# A concealed 11-by-11 record room, with a clear floor and headroom.
fill ~-5 ~-11 ~-5 ~5 ~-6 ~5 minecraft:mud_bricks hollow
fill ~-4 ~-11 ~-4 ~4 ~-11 ~4 minecraft:polished_deepslate
fill ~-4 ~-10 ~-4 ~4 ~-7 ~4 minecraft:air
# Restore the full ladder backing and the complete climb after clearing the chamber interior.
fill ~2 ~-10 ~1 ~2 ~1 ~1 minecraft:polished_deepslate
fill ~1 ~-10 ~1 ~1 ~0 ~1 minecraft:ladder[facing=west]
fill ~-3 ~1 ~-3 ~-3 ~3 ~-3 minecraft:oak_log[axis=y]
fill ~3 ~1 ~-3 ~3 ~3 ~-3 minecraft:oak_log[axis=y]
fill ~-3 ~1 ~3 ~-3 ~3 ~3 minecraft:oak_log[axis=y]
fill ~3 ~1 ~3 ~3 ~3 ~3 minecraft:oak_log[axis=y]
fill ~-3 ~3 ~-3 ~3 ~3 ~-3 minecraft:oak_log[axis=x]
fill ~-3 ~3 ~3 ~3 ~3 ~3 minecraft:oak_log[axis=x]
fill ~-3 ~3 ~-3 ~-3 ~3 ~3 minecraft:oak_log[axis=z]
fill ~3 ~3 ~-3 ~3 ~3 ~3 minecraft:oak_log[axis=z]
fill ~-3 ~4 ~-3 ~3 ~4 ~3 minecraft:oak_slab[type=bottom]
setblock ~0 ~2 ~-2 minecraft:iron_chain[axis=y]
setblock ~0 ~3 ~-2 minecraft:lantern[hanging=true]
fill ~-17 ~1 ~-11 ~-7 ~4 ~-3 minecraft:oak_planks hollow
fill ~-16 ~1 ~-10 ~-8 ~1 ~-4 minecraft:air
fill ~-17 ~0 ~-11 ~-7 ~0 ~-3 minecraft:spruce_planks
fill ~-17 ~1 ~-11 ~-17 ~4 ~-11 minecraft:oak_log
fill ~-17 ~1 ~-3 ~-17 ~4 ~-3 minecraft:oak_log
fill ~-7 ~1 ~-11 ~-7 ~4 ~-11 minecraft:oak_log
fill ~-7 ~1 ~-3 ~-7 ~4 ~-3 minecraft:oak_log
fill ~-18 ~5 ~-12 ~-6 ~5 ~-2 minecraft:spruce_planks
fill ~-17 ~6 ~-11 ~-7 ~6 ~-3 minecraft:spruce_slab[type=bottom]
fill ~5 ~1 ~-11 ~15 ~4 ~-3 minecraft:birch_planks hollow
fill ~6 ~1 ~-10 ~14 ~1 ~-4 minecraft:air
fill ~5 ~0 ~-11 ~15 ~0 ~-3 minecraft:spruce_planks
fill ~5 ~1 ~-11 ~5 ~4 ~-11 minecraft:oak_log
fill ~5 ~1 ~-3 ~5 ~4 ~-3 minecraft:oak_log
fill ~15 ~1 ~-11 ~15 ~4 ~-11 minecraft:oak_log
fill ~15 ~1 ~-3 ~15 ~4 ~-3 minecraft:oak_log
fill ~4 ~5 ~-12 ~16 ~5 ~-2 minecraft:dark_oak_planks
fill ~5 ~6 ~-11 ~15 ~6 ~-3 minecraft:dark_oak_slab[type=bottom]
fill ~-7 ~1 ~5 ~5 ~4 ~13 minecraft:mud_bricks hollow
fill ~-6 ~1 ~6 ~4 ~1 ~12 minecraft:air
fill ~-7 ~0 ~5 ~5 ~0 ~13 minecraft:spruce_planks
fill ~-7 ~1 ~5 ~-7 ~4 ~5 minecraft:oak_log
fill ~-7 ~1 ~13 ~-7 ~4 ~13 minecraft:oak_log
fill ~5 ~1 ~5 ~5 ~4 ~5 minecraft:oak_log
fill ~5 ~1 ~13 ~5 ~4 ~13 minecraft:oak_log
fill ~-8 ~5 ~4 ~6 ~5 ~14 minecraft:stone_bricks
fill ~-7 ~6 ~5 ~5 ~6 ~13 minecraft:stone_brick_slab[type=bottom]
setblock ~-12 ~1 ~-3 minecraft:oak_door[facing=south,half=lower,hinge=left,open=false,powered=false]
setblock ~-12 ~2 ~-3 minecraft:oak_door[facing=south,half=upper,hinge=left,open=false,powered=false]
setblock ~-16 ~2 ~-7 minecraft:glass_pane
setblock ~-8 ~2 ~-7 minecraft:glass_pane
setblock ~10 ~1 ~-3 minecraft:birch_door[facing=south,half=lower,hinge=right,open=false,powered=false]
setblock ~10 ~2 ~-3 minecraft:birch_door[facing=south,half=upper,hinge=right,open=false,powered=false]
setblock ~14 ~2 ~-7 minecraft:glass_pane
setblock ~-1 ~1 ~13 minecraft:dark_oak_door[facing=north,half=lower,hinge=left,open=false,powered=false]
setblock ~-1 ~2 ~13 minecraft:dark_oak_door[facing=north,half=upper,hinge=left,open=false,powered=false]
fill ~15 ~1 ~4 ~15 ~6 ~4 minecraft:oak_fence
setblock ~15 ~6 ~4 minecraft:stone_bricks
setblock ~15 ~7 ~4 minecraft:bell[attachment=floor,facing=north,powered=false]
fill ~-17 ~0 ~9 ~-13 ~0 ~13 minecraft:farmland[moisture=7]
setblock ~-16 ~1 ~11 minecraft:carrots[age=7]
setblock ~-14 ~1 ~11 minecraft:carrots[age=7]
# Add architectural details before creating the journal containers.
function quiet_trace:sites/details/settlement
function quiet_trace:sites/details/refine_settlement
function quiet_trace:sites/details/patina_settlement
function quiet_trace:sites/details/extra_settlement
# Re-open the well shaft after the lane/path passes and restore its continuous ladder.
fill ~2 ~-10 ~1 ~2 ~0 ~1 minecraft:polished_deepslate
fill ~1 ~-10 ~1 ~1 ~0 ~1 minecraft:ladder[facing=west]
setblock ~-16 ~1 ~-10 minecraft:barrel[facing=up]
function quiet_trace:sites/details/ultra_settlement
function quiet_trace:sites/details/interaction_settlement
item replace block ~-16 ~1 ~-10 container.13 with minecraft:written_book[written_book_content={title:'Household Diary',author:'Ada Dyer',generation:0,pages:['Two houses stand along the lane. The plan shows two. The plan leaves out a low brick room beside the well. It has a door, but no one agrees what it is for.','I left one bowl on the table and found two when I returned. Both were warm. Each person says they ate alone. The second bowl was not on the plan.','There may be another village below the well. The lower light showed the same lane, but the houses were not in the same places. In the well room, press the low key by the dark window. The glass will open into the room behind it.']}] 1
setblock ~14 ~1 ~-10 minecraft:barrel[facing=up]
item replace block ~14 ~1 ~-10 container.13 with minecraft:written_book[written_book_content={title:'Meeting Notes',author:'E. Vale',generation:0,pages:['The meeting list has four names: Mara Bell, Ilyan Rook, Ada Dyer and E. Vale. There are five chairs. One chair was warm when we arrived.','A note said: LEAVE THE FIFTH CHAIR EMPTY. The note had a date from before the meeting. We all remember seeing it, but no one knows who wrote it.','Upper Survey Camp stands east and north of the settlement. From its high platform, compare the map with the ground.']}] 1
setblock ~0 ~-10 ~-4 minecraft:barrel[facing=up]
item replace block ~0 ~-10 ~-4 container.13 with minecraft:written_book[written_book_content={title:'Well Scrap',author:'Mara Bell',generation:0,pages:['At the bottom of the well, I saw a second window. It showed the same table, but the cups were on the other side. When I moved my lantern, the lower light did not move.','Both places looked like Larkfield, but one house stood where the lane ends. The place below may be a copy. It may not be a room under the water.','Four names are written on our plan. A fifth mark appears on the copy. The Records House may hold older versions of the map.']}] 1
function quiet_trace:sites/settlement/wayfinding

# Professionally finished architectural detailing.
