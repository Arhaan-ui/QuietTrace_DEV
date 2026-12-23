# SITE 09 - THE RECORDS HOUSE AND SUBLEVEL ARCHIVE
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_archive"]}
fill ~-7 ~-1 ~-6 ~7 ~-1 ~6 minecraft:stone_bricks
fill ~-6 ~0 ~-5 ~6 ~3 ~5 minecraft:spruce_planks hollow
fill ~-6 ~0 ~-5 ~6 ~0 ~5 minecraft:polished_deepslate
# The public room is timber framed above its masonry foot. Continuous corner
# posts and lintels keep the spruce wall field readable around the doorway.
fill ~-6 ~1 ~-5 ~-6 ~3 ~-5 minecraft:stripped_spruce_log[axis=y]
fill ~6 ~1 ~-5 ~6 ~3 ~-5 minecraft:stripped_spruce_log[axis=y]
fill ~-6 ~1 ~5 ~-6 ~3 ~5 minecraft:stripped_spruce_log[axis=y]
fill ~6 ~1 ~5 ~6 ~3 ~5 minecraft:stripped_spruce_log[axis=y]
fill ~-5 ~3 ~-5 ~5 ~3 ~-5 minecraft:stripped_spruce_log[axis=x]
fill ~-5 ~3 ~5 ~5 ~3 ~5 minecraft:stripped_spruce_log[axis=x]
fill ~-7 ~4 ~-6 ~7 ~4 ~6 minecraft:deepslate_bricks
fill ~-5 ~5 ~-4 ~5 ~5 ~4 minecraft:dark_oak_slab[type=bottom]
setblock ~-5 ~2 ~-5 minecraft:iron_bars
setblock ~5 ~2 ~-5 minecraft:iron_bars
setblock ~0 ~1 ~5 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false,powered=false]
setblock ~0 ~2 ~5 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false,powered=false]
setblock ~3 ~1 ~-3 minecraft:lantern[hanging=false]
setblock ~0 ~1 ~0 minecraft:ladder[facing=north]
fill ~-11 ~-13 ~-11 ~11 ~-7 ~11 minecraft:deepslate_bricks hollow
fill ~-10 ~-13 ~-10 ~10 ~-13 ~10 minecraft:polished_deepslate
fill ~-9 ~-12 ~-9 ~9 ~-8 ~9 minecraft:air
fill ~1 ~-12 ~0 ~1 ~0 ~0 minecraft:air
fill ~2 ~-12 ~0 ~2 ~0 ~0 minecraft:deepslate_bricks
setblock ~0 ~1 ~0 minecraft:air
setblock ~1 ~-12 ~0 minecraft:ladder[facing=west]
setblock ~1 ~-11 ~0 minecraft:ladder[facing=west]
setblock ~1 ~-10 ~0 minecraft:ladder[facing=west]
setblock ~1 ~-9 ~0 minecraft:ladder[facing=west]
setblock ~1 ~-8 ~0 minecraft:ladder[facing=west]
setblock ~1 ~-7 ~0 minecraft:ladder[facing=west]
setblock ~1 ~-6 ~0 minecraft:ladder[facing=west]
setblock ~1 ~-5 ~0 minecraft:ladder[facing=west]
setblock ~1 ~-4 ~0 minecraft:ladder[facing=west]
setblock ~1 ~-3 ~0 minecraft:ladder[facing=west]
setblock ~1 ~-2 ~0 minecraft:ladder[facing=west]
setblock ~1 ~-1 ~0 minecraft:ladder[facing=west]
setblock ~1 ~0 ~0 minecraft:ladder[facing=west]
fill ~-8 ~-12 ~-7 ~-8 ~-9 ~7 minecraft:bookshelf
fill ~-7 ~-12 ~-7 ~-7 ~-9 ~7 minecraft:bookshelf
fill ~-6 ~-12 ~-7 ~-6 ~-9 ~7 minecraft:bookshelf
fill ~6 ~-12 ~-7 ~6 ~-9 ~7 minecraft:bookshelf
fill ~7 ~-12 ~-7 ~7 ~-9 ~7 minecraft:bookshelf
fill ~8 ~-12 ~-7 ~8 ~-9 ~7 minecraft:bookshelf
fill ~-5 ~-12 ~-8 ~5 ~-9 ~-8 minecraft:chiseled_bookshelf[facing=north,slot_0_occupied=false,slot_1_occupied=false,slot_2_occupied=false,slot_3_occupied=false,slot_4_occupied=false,slot_5_occupied=false]
fill ~-5 ~-12 ~8 ~5 ~-9 ~8 minecraft:chiseled_bookshelf[facing=north,slot_0_occupied=false,slot_1_occupied=false,slot_2_occupied=false,slot_3_occupied=false,slot_4_occupied=false,slot_5_occupied=false]
fill ~-4 ~-12 ~-4 ~-4 ~-8 ~-4 minecraft:polished_blackstone_bricks
setblock ~-4 ~-8 ~-4 minecraft:lantern[hanging=false]
fill ~-4 ~-12 ~4 ~-4 ~-8 ~4 minecraft:polished_blackstone_bricks
setblock ~-4 ~-8 ~4 minecraft:lantern[hanging=false]
fill ~4 ~-12 ~-4 ~4 ~-8 ~-4 minecraft:polished_blackstone_bricks
setblock ~4 ~-8 ~-4 minecraft:lantern[hanging=false]
fill ~4 ~-12 ~4 ~4 ~-8 ~4 minecraft:polished_blackstone_bricks
setblock ~4 ~-8 ~4 minecraft:lantern[hanging=false]
fill ~-2 ~-12 ~-1 ~2 ~-12 ~1 minecraft:dark_oak_planks
setblock ~0 ~-11 ~0 minecraft:lectern[facing=north,has_book=false]
fill ~-1 ~-12 ~9 ~1 ~-9 ~16 minecraft:deepslate_bricks
fill ~0 ~-11 ~9 ~0 ~-10 ~16 minecraft:air
setblock ~0 ~-11 ~16 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false,powered=false]
setblock ~0 ~-10 ~16 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false,powered=false]
# Add architectural details before creating the journal containers.
function quiet_trace:sites/details/archive
function quiet_trace:sites/details/refine_archive
function quiet_trace:sites/details/patina_archive
function quiet_trace:sites/details/extra_archive
# The archive floor hatch and sublevel ladder share one clear, supported shaft.
setblock ~0 ~1 ~0 minecraft:air
fill ~2 ~-12 ~0 ~2 ~1 ~0 minecraft:deepslate_bricks
fill ~1 ~-12 ~0 ~1 ~1 ~0 minecraft:ladder[facing=west]
setblock ~-3 ~1 ~-3 minecraft:barrel[facing=up]
function quiet_trace:sites/details/ultra_archive
function quiet_trace:sites/archive/wayfinding
function quiet_trace:sites/details/interaction_archive
item replace block ~-3 ~1 ~-3 container.13 with minecraft:written_book[written_book_content={"title":"Arrival Book","author":"Ada Dyer","generation":0,"pages":["Someone has mended the corner of each book with the same blue thread. Even the one I brought to mend on the train.","Use the ladder in the reading room. There are two files below, one on each side of the desk. Try to find which arrived first."]}] 1
setblock ~4 ~-12 ~-6 minecraft:barrel[facing=up]
item replace block ~4 ~-12 ~-6 container.13 with minecraft:written_book[written_book_content={"title":"List of Missing Things","author":"E. Vale","generation":0,"pages":["Box A. Received from B, with receipt. Box B. Received from A, with receipt. Both receipts bear my seal.","I struck out ORIGINAL on both cards. In the morning the cuts were on the shelf labels too. I have stopped the index."]}] 1
setblock ~4 ~-12 ~6 minecraft:barrel[facing=up]
item replace block ~4 ~-12 ~6 container.13 with minecraft:written_book[written_book_content={"title":"The Second Map","author":"Ada Dyer","generation":0,"pages":["I folded the map along the lane. The pond moved one square. The ten pins stayed put.","Both sheets lead southeast to Listening Place. The margin reads DONT turn left. Even the pinholes go through the words."]}] 1
setblock ~0 ~-12 ~-2 minecraft:barrel[facing=north]
item replace block ~0 ~-12 ~-2 container.13 with minecraft:written_book[written_book_content={"title":"The Sealed Packet","author":"Mara Bell","generation":0,"pages":["The wax seal broke from inside the packet. The older paper has the newer watermark. I cannot put these in date order.","Go south from the ladder. Press the black floor key at the end of the lower aisle. Compare the index inside with the one by the desk."]}] 1

# Professionally finished architectural detailing.

function quiet_trace:sites/archive/dispatch_hall
function quiet_trace:sites/archive/processing_wing
function quiet_trace:sites/archive/sorting_gallery
function quiet_trace:sites/archive/file_transfer
function quiet_trace:sites/archive/index_tower
# Public threshold: supported plates open the iron door from either side.
fill ~-2 ~0 ~6 ~2 ~0 ~8 minecraft:polished_deepslate
fill ~-1 ~1 ~6 ~1 ~3 ~8 minecraft:air
setblock ~0 ~0 ~4 minecraft:polished_deepslate
setblock ~0 ~1 ~4 minecraft:stone_pressure_plate[powered=false]
setblock ~0 ~1 ~6 minecraft:stone_pressure_plate[powered=false]
fill ~-1 ~-1 ~9 ~1 ~-1 ~9 minecraft:stone_bricks
fill ~-2 ~1 ~5 ~-2 ~3 ~5 minecraft:deepslate_bricks
fill ~2 ~1 ~5 ~2 ~3 ~5 minecraft:deepslate_bricks
setblock ~-2 ~1 ~6 minecraft:stone_bricks
setblock ~2 ~1 ~6 minecraft:stone_bricks
setblock ~-2 ~2 ~6 minecraft:lantern[hanging=false]
setblock ~2 ~2 ~6 minecraft:lantern[hanging=false]
function quiet_trace:sites/archive/conservation_room
function quiet_trace:exhibit/archive_build
function quiet_trace:sites/archive/finish_interiors
execute as @e[type=minecraft:marker,tag=qt_archive,distance=..2,limit=1] run tag @s add qt_exhibit_archive
execute as @e[type=minecraft:marker,tag=qt_archive,distance=..2,limit=1] run tag @s add qt_exhibit
function quiet_trace:sites/archive/window_joinery
function quiet_trace:sites/archive/interior_joinery
