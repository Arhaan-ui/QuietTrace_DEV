# SITE 05 - MORROW CUT QUARRY
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_quarry"]}
fill ~-13 ~-1 ~-13 ~13 ~-1 ~13 minecraft:gravel
fill ~-12 ~-5 ~-12 ~12 ~-1 ~12 minecraft:stone_bricks hollow
fill ~-11 ~-1 ~-11 ~11 ~-1 ~11 minecraft:air
fill ~-11 ~-5 ~-11 ~11 ~-5 ~11 minecraft:deepslate
fill ~-10 ~-3 ~-10 ~10 ~-3 ~10 minecraft:stone_bricks
fill ~-9 ~-4 ~-9 ~9 ~-4 ~9 minecraft:andesite
fill ~-3 ~-4 ~10 ~3 ~-1 ~12 minecraft:deepslate_bricks
fill ~-2 ~-3 ~10 ~2 ~-2 ~13 minecraft:air
fill ~-2 ~-3 ~13 ~2 ~-3 ~20 minecraft:deepslate_bricks hollow
fill ~-1 ~-2 ~14 ~1 ~-1 ~20 minecraft:air
fill ~-7 ~0 ~-2 ~-7 ~9 ~-2 minecraft:stripped_dark_oak_log
fill ~7 ~0 ~-2 ~7 ~9 ~-2 minecraft:stripped_dark_oak_log
fill ~-7 ~8 ~-2 ~-1 ~8 ~-2 minecraft:stripped_dark_oak_log[axis=x]
fill ~1 ~8 ~-2 ~7 ~8 ~-2 minecraft:stripped_dark_oak_log[axis=x]
fill ~-7 ~9 ~-2 ~7 ~9 ~-2 minecraft:dark_oak_fence
fill ~-7 ~10 ~-2 ~7 ~10 ~-2 minecraft:dark_oak_log[axis=x]
setblock ~0 ~9 ~-2 minecraft:iron_chain[axis=y]
setblock ~0 ~8 ~-2 minecraft:lantern[hanging=true]
fill ~4 ~0 ~-11 ~11 ~0 ~-5 minecraft:spruce_planks
fill ~4 ~1 ~-11 ~11 ~3 ~-5 minecraft:oak_planks hollow
# Clear the hollow shell bottom inside the guard cabin; the spruce floor at y=0 remains.
fill ~5 ~1 ~-10 ~10 ~1 ~-6 minecraft:air
fill ~4 ~1 ~-11 ~4 ~3 ~-11 minecraft:oak_log
fill ~4 ~1 ~-5 ~4 ~3 ~-5 minecraft:oak_log
fill ~11 ~1 ~-11 ~11 ~3 ~-11 minecraft:oak_log
fill ~11 ~1 ~-5 ~11 ~3 ~-5 minecraft:oak_log
fill ~3 ~4 ~-12 ~12 ~4 ~-4 minecraft:oak_planks
fill ~4 ~5 ~-11 ~11 ~5 ~-5 minecraft:oak_slab[type=bottom]
setblock ~8 ~1 ~-5 minecraft:oak_door[facing=south,half=lower,hinge=left,open=false,powered=false]
setblock ~8 ~2 ~-5 minecraft:oak_door[facing=south,half=upper,hinge=left,open=false,powered=false]
setblock ~5 ~1 ~-8 minecraft:crafting_table
setblock ~5 ~1 ~-10 minecraft:lantern[hanging=false]
# Add architectural details before creating the journal containers.
function quiet_trace:sites/details/quarry
function quiet_trace:sites/details/refine_quarry
function quiet_trace:sites/details/patina_quarry
function quiet_trace:sites/details/line_zero
function quiet_trace:sites/details/line_zero_finish
function quiet_trace:sites/details/relay_hut
setblock ~10 ~1 ~-8 minecraft:barrel[facing=up]
function quiet_trace:sites/details/ultra_quarry
item replace block ~10 ~1 ~-8 container.13 with minecraft:written_book[written_book_content={title:'Quarry Work Log',author:'E. Vale',generation:0,pages:['All four of us stood at the tunnel mouth and called once. Four voices came back from inside. After a pause, a fifth voice said my name. The tunnel was empty.','The crack in the rock was six blocks wide. After the next shift it was seven, with no fresh tool marks. A fifth mark appeared on the work board beside our four names.','The Low Water Station lies west and south from the lift. Check the water below the pump.']}] 1
setblock ~-1 ~-2 ~18 minecraft:barrel[facing=up]
item replace block ~-1 ~-2 ~18 container.13 with minecraft:written_book[written_book_content={title:'The Lower Mark',author:'Mara Bell',generation:0,pages:['There are 32 steps down. I counted 33 on the way up. I marked each step. The extra step appears only when I climb back.','The four-dot sign is cut into the wall. A fifth dot has been scratched away. The sound below the floor has the same pause as the signal.','The Low Water Station lies west and south from the quarry lift. Press the small floor key beside the iron hatch to release it. The ladder drops to Line Zero. Start the cart at the west end. Four plates sound; the last stretch is empty.']}] 1

# Professionally finished architectural detailing.
