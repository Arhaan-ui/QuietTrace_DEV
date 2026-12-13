# SITE 04 - THE SIGNAL TOWER
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_tower"]}
fill ~-4 ~-1 ~-4 ~4 ~-1 ~4 minecraft:cobbled_deepslate
fill ~-4 ~0 ~-4 ~4 ~0 ~4 minecraft:spruce_planks
fill ~-2 ~0 ~-2 ~2 ~0 ~2 minecraft:stone_bricks
fill ~-2 ~1 ~-2 ~-2 ~15 ~-2 minecraft:stripped_spruce_log
fill ~-2 ~1 ~2 ~-2 ~15 ~2 minecraft:stripped_spruce_log
fill ~2 ~1 ~-2 ~2 ~15 ~-2 minecraft:stripped_spruce_log
fill ~2 ~1 ~2 ~2 ~15 ~2 minecraft:stripped_spruce_log
fill ~-2 ~4 ~-2 ~2 ~4 ~2 minecraft:spruce_planks
setblock ~-2 ~4 ~-2 minecraft:stripped_spruce_log[axis=y]
setblock ~-2 ~4 ~2 minecraft:stripped_spruce_log[axis=y]
setblock ~2 ~4 ~-2 minecraft:stripped_spruce_log[axis=y]
setblock ~2 ~4 ~2 minecraft:stripped_spruce_log[axis=y]
fill ~-1 ~5 ~-2 ~-1 ~5 ~-2 minecraft:spruce_fence
fill ~1 ~5 ~-2 ~1 ~5 ~-2 minecraft:spruce_fence
fill ~-1 ~5 ~2 ~1 ~5 ~2 minecraft:spruce_fence
fill ~-2 ~5 ~-1 ~-2 ~5 ~1 minecraft:spruce_fence
fill ~2 ~5 ~-1 ~2 ~5 ~1 minecraft:spruce_fence
fill ~-2 ~8 ~-2 ~2 ~8 ~2 minecraft:spruce_planks
setblock ~-2 ~8 ~-2 minecraft:stripped_spruce_log[axis=y]
setblock ~-2 ~8 ~2 minecraft:stripped_spruce_log[axis=y]
setblock ~2 ~8 ~-2 minecraft:stripped_spruce_log[axis=y]
setblock ~2 ~8 ~2 minecraft:stripped_spruce_log[axis=y]
fill ~-1 ~9 ~-2 ~-1 ~9 ~-2 minecraft:spruce_fence
fill ~1 ~9 ~-2 ~1 ~9 ~-2 minecraft:spruce_fence
fill ~-1 ~9 ~2 ~1 ~9 ~2 minecraft:spruce_fence
fill ~-2 ~9 ~-1 ~-2 ~9 ~1 minecraft:spruce_fence
fill ~2 ~9 ~-1 ~2 ~9 ~1 minecraft:spruce_fence
fill ~-2 ~12 ~-2 ~2 ~12 ~2 minecraft:spruce_planks
setblock ~-2 ~12 ~-2 minecraft:stripped_spruce_log[axis=y]
setblock ~-2 ~12 ~2 minecraft:stripped_spruce_log[axis=y]
setblock ~2 ~12 ~-2 minecraft:stripped_spruce_log[axis=y]
setblock ~2 ~12 ~2 minecraft:stripped_spruce_log[axis=y]
fill ~-1 ~13 ~-2 ~-1 ~13 ~-2 minecraft:spruce_fence
fill ~1 ~13 ~-2 ~1 ~13 ~-2 minecraft:spruce_fence
fill ~-1 ~13 ~2 ~1 ~13 ~2 minecraft:spruce_fence
fill ~-2 ~13 ~-1 ~-2 ~13 ~1 minecraft:spruce_fence
fill ~2 ~13 ~-1 ~2 ~13 ~1 minecraft:spruce_fence
fill ~-3 ~16 ~-3 ~3 ~16 ~3 minecraft:dark_oak_slab[type=top]
fill ~-2 ~17 ~-2 ~2 ~17 ~2 minecraft:dark_oak_slab[type=top]
fill ~0 ~1 ~-3 ~0 ~16 ~-3 minecraft:stripped_spruce_log
setblock ~0 ~1 ~-2 minecraft:ladder[facing=south]
setblock ~0 ~2 ~-2 minecraft:ladder[facing=south]
setblock ~0 ~3 ~-2 minecraft:ladder[facing=south]
setblock ~0 ~4 ~-2 minecraft:ladder[facing=south]
setblock ~0 ~5 ~-2 minecraft:ladder[facing=south]
setblock ~0 ~6 ~-2 minecraft:ladder[facing=south]
setblock ~0 ~7 ~-2 minecraft:ladder[facing=south]
setblock ~0 ~8 ~-2 minecraft:ladder[facing=south]
setblock ~0 ~9 ~-2 minecraft:ladder[facing=south]
setblock ~0 ~10 ~-2 minecraft:ladder[facing=south]
setblock ~0 ~11 ~-2 minecraft:ladder[facing=south]
setblock ~0 ~12 ~-2 minecraft:ladder[facing=south]
setblock ~0 ~13 ~-2 minecraft:ladder[facing=south]
setblock ~0 ~14 ~-2 minecraft:ladder[facing=south]
setblock ~0 ~15 ~-2 minecraft:ladder[facing=south]
setblock ~0 ~16 ~-2 minecraft:ladder[facing=south]
fill ~-2 ~17 ~-2 ~2 ~17 ~2 minecraft:air
fill ~-3 ~17 ~-3 ~3 ~17 ~-3 minecraft:spruce_fence
fill ~-3 ~17 ~3 ~3 ~17 ~3 minecraft:spruce_fence
fill ~-3 ~17 ~-2 ~-3 ~17 ~2 minecraft:spruce_fence
fill ~3 ~17 ~-2 ~3 ~17 ~2 minecraft:spruce_fence
setblock ~0 ~17 ~-3 minecraft:air
setblock ~0 ~17 ~0 minecraft:lightning_rod[facing=up,waterlogged=false]
setblock ~0 ~13 ~0 minecraft:bell[attachment=floor,facing=north,powered=false]
# Add architectural details before creating the journal containers.
function quiet_trace:sites/details/tower
function quiet_trace:sites/details/refine_tower
function quiet_trace:sites/details/patina_tower
function quiet_trace:sites/details/extra_tower
setblock ~3 ~1 ~0 minecraft:barrel[facing=up]
function quiet_trace:sites/details/ultra_tower
function quiet_trace:sites/details/interaction_tower
item replace block ~3 ~1 ~0 container.13 with minecraft:written_book[written_book_content={title:'Tower Watch',author:'Ilyan Rook',generation:0,pages:['I can see the station from the top. Its light moves between windows, but no one carries it. The light flashes four times, stops, then flashes once more from below the tower.','The fifth flash comes from a place with no lamp. The bell at the station follows the same pattern. I marked the direction on the map. At the summit, press the small relay key beside the aerial. The two lights should answer together, but the fifth direction must remain dark.']}] 1
setblock ~-3 ~1 ~0 minecraft:barrel[facing=up]
item replace block ~-3 ~1 ~0 container.13 with minecraft:written_book[written_book_content={title:'Weather Notes',author:'Mara Bell',generation:0,pages:['There was no storm. The light still flashed below the tower floor. The bell moved, but made no sound. The signal can travel without a machine.','Morrow Cut Quarry lies east and south beyond the ridge. The old lift goes below the rock. Listen there for the fifth sound.']}] 1

# Professionally finished architectural detailing.
