# SITE 09 - THE RECORDS HOUSE AND SUBLEVEL ARCHIVE
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_archive"]}
fill ~-7 ~-1 ~-6 ~7 ~-1 ~6 minecraft:stone_bricks
fill ~-6 ~0 ~-5 ~6 ~3 ~5 minecraft:stone_bricks hollow
fill ~-6 ~0 ~-5 ~6 ~0 ~5 minecraft:polished_deepslate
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
fill ~-2 ~-12 ~-2 ~2 ~-12 ~2 minecraft:dark_oak_planks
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
function quiet_trace:sites/details/interaction_archive
item replace block ~-3 ~1 ~-3 container.13 with minecraft:written_book[written_book_content={title:'Arrival Book',author:'Ada Dyer',generation:0,pages:['These records are not in date order. Some mention buildings before they were built. One map has a fifth mark, but no fifth worker on the crew list.','The four names appear in every copy. A fifth mark appears beside them, but the line for its name is blank. The same blank space appears on the map.','The older records call the second copy the Hollow. They do not say whether it is a place, a memory, or only a mistake. The outside plate releases the iron entrance; the ladder inside descends to the archive.']}] 1
setblock ~4 ~-12 ~-6 minecraft:barrel[facing=up]
item replace block ~4 ~-12 ~-6 container.13 with minecraft:written_book[written_book_content={title:'List of Missing Things',author:'E. Vale',generation:0,pages:['Box 1 holds the rail map. Box 2 holds the same map with one extra stop. Box 3 holds a book by Mara Bell. It is dated before the survey began.','Box 4 is marked EMPTY, but it is heavy. Inside is a copy of this list. Its last line is dated tomorrow. The writing matches mine.','The same fifth mark appears in every copy. It does not point to another site on this land. It shows where the copies touch.']}] 1
setblock ~4 ~-12 ~6 minecraft:barrel[facing=up]
item replace block ~4 ~-12 ~6 container.13 with minecraft:written_book[written_book_content={title:'The Second Map',author:'Ada Dyer',generation:0,pages:['I copied the two maps into this book because the originals would not stay the same. Both show the first ten survey sites. The ink copy puts a pond in the empty square; the pencil copy shows bare ground there.','The blank square shifts one grid space between copies. The ten site marks stay in place. Both maps are signed E. Vale. The pencil copy is dated before the survey began. At the crossroads, whatever you do, DON\'T turn left. The warning is written in a hand I do not recognise.','Both copies lead to the Listening Place, farther east and south from this house. The blank square moves; the sites do not. Beyond the recorder, the new line continues underground.']}] 1
setblock ~0 ~-12 ~-2 minecraft:barrel[facing=north]
item replace block ~0 ~-12 ~-2 container.13 with minecraft:written_book[written_book_content={title:'The Sealed Packet',author:'Mara Bell',generation:0,pages:['I sealed this packet after the first visit. The wax is fresh, but the seal is broken from the inside. I hear a recorder in the empty room.','The Listening Place is farther east and south from the Records House. The entrance is above ground. The recorder is below it.','The black floor key in the lower corridor releases the sealed iron door at the far end. The Copy Bay is behind it. Take the notes there and compare the sound with the bell and the tower light. Do not arrive alone.']}] 1

# Professionally finished architectural detailing.
