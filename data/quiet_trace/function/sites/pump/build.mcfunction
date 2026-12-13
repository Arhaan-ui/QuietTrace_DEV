# SITE 06 - THE LOW WATER STATION
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_pump"]}
fill ~-10 ~-2 ~-9 ~10 ~-2 ~9 minecraft:stone_bricks
fill ~-9 ~-1 ~-8 ~9 ~-1 ~8 minecraft:water
fill ~-10 ~0 ~-9 ~10 ~0 ~-9 minecraft:mossy_stone_bricks
fill ~-10 ~0 ~9 ~10 ~0 ~9 minecraft:mossy_stone_bricks
fill ~-10 ~0 ~-8 ~-10 ~0 ~8 minecraft:mossy_stone_bricks
fill ~10 ~0 ~-8 ~10 ~0 ~8 minecraft:mossy_stone_bricks
fill ~-6 ~0 ~10 ~6 ~0 ~16 minecraft:spruce_planks
fill ~-5 ~1 ~11 ~5 ~4 ~16 minecraft:spruce_planks hollow
# Remove the hollow shell bottom from the room interior; the continuous y=0 timber floor remains.
fill ~-4 ~1 ~12 ~4 ~1 ~15 minecraft:air
fill ~-5 ~1 ~11 ~-5 ~4 ~11 minecraft:stripped_oak_log
fill ~-5 ~1 ~16 ~-5 ~4 ~16 minecraft:stripped_oak_log
fill ~5 ~1 ~11 ~5 ~4 ~11 minecraft:stripped_oak_log
fill ~5 ~1 ~16 ~5 ~4 ~16 minecraft:stripped_oak_log
fill ~-6 ~5 ~10 ~6 ~5 ~17 minecraft:spruce_planks
fill ~-5 ~6 ~11 ~5 ~6 ~16 minecraft:spruce_slab[type=bottom]
setblock ~0 ~1 ~11 minecraft:oak_door[facing=north,half=lower,hinge=left,open=false,powered=false]
setblock ~0 ~2 ~11 minecraft:oak_door[facing=north,half=upper,hinge=left,open=false,powered=false]
setblock ~-3 ~2 ~11 minecraft:glass_pane
setblock ~3 ~2 ~11 minecraft:glass_pane
fill ~-1 ~1 ~7 ~1 ~5 ~7 minecraft:copper_block
setblock ~0 ~6 ~7 minecraft:lightning_rod[facing=up,waterlogged=false]
setblock ~0 ~1 ~8 minecraft:iron_chain[axis=y]
setblock ~3 ~1 ~14 minecraft:lantern[hanging=false]
setblock ~0 ~1 ~15 minecraft:candle[lit=true,candles=1,waterlogged=false]
# Add architectural details before creating the journal containers.
function quiet_trace:sites/details/pump
function quiet_trace:sites/details/refine_pump
function quiet_trace:sites/details/patina_pump
function quiet_trace:sites/details/extra_pump
setblock ~-3 ~1 ~14 minecraft:barrel[facing=up]
function quiet_trace:sites/details/ultra_pump
function quiet_trace:sites/details/interaction_pump
fill ~-4 ~-1 ~7 ~-4 ~0 ~7 minecraft:mossy_stone_bricks
fill ~4 ~-1 ~7 ~4 ~0 ~7 minecraft:mossy_stone_bricks
item replace block ~-3 ~1 ~14 container.13 with minecraft:written_book[written_book_content={title:'Water Ledger',author:'Mara Bell',generation:0,pages:['The water rose while the wheel was still. I removed the belt, but the wheel turned by itself. The water level fell when I looked into it.','A second light shone below my lantern. It showed another room with the same shape. When I moved my lamp, the lower light did not move.','Larkfield Settlement lies east and south from this station. Look for the house that is not on the land plan. The two iron sluice handles above the north basin must both be switched on; one alone does nothing.']}] 1

# Professionally finished architectural detailing.
