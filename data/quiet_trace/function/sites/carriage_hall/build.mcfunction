# SITE 17 — CARRIAGE HALL
# A long underground passenger hall where a timetable records a journey that never occurred.
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_carriage_hall"]}

# Deep, double-course footing and uninterrupted hall floor.
fill ~-26 ~-2 ~-18 ~26 ~-1 ~18 minecraft:cobbled_deepslate
fill ~-25 ~0 ~-17 ~25 ~0 ~17 minecraft:polished_deepslate

# Monumental masonry shell, hollow interior and complete full-block roof.
function quiet_trace:sites/carriage_hall/shell_0
function quiet_trace:sites/carriage_hall/shell_1
function quiet_trace:sites/carriage_hall/shell_2
function quiet_trace:sites/carriage_hall/shell_3
function quiet_trace:sites/carriage_hall/shell_4
function quiet_trace:sites/carriage_hall/shell_seams
fill ~-24 ~11 ~-16 ~24 ~11 ~16 minecraft:deepslate_tiles

# Four large timber portal frames tie into the floor and roof.
fill ~-22 ~1 ~-14 ~-22 ~10 ~-14 minecraft:dark_oak_log[axis=y]
fill ~22 ~1 ~-14 ~22 ~10 ~-14 minecraft:dark_oak_log[axis=y]
fill ~-22 ~1 ~14 ~-22 ~10 ~14 minecraft:dark_oak_log[axis=y]
fill ~22 ~1 ~14 ~22 ~10 ~14 minecraft:dark_oak_log[axis=y]
fill ~-22 ~10 ~-14 ~22 ~10 ~-14 minecraft:spruce_log[axis=x]
fill ~-22 ~10 ~14 ~22 ~10 ~14 minecraft:spruce_log[axis=x]
fill ~-22 ~10 ~-13 ~-22 ~10 ~13 minecraft:spruce_log[axis=z]
fill ~22 ~10 ~-13 ~22 ~10 ~13 minecraft:spruce_log[axis=z]

# Interior roof trusses stand on the floor and join the roof beams.
fill ~-16 ~1 ~-14 ~-16 ~10 ~-14 minecraft:dark_oak_log[axis=y]
fill ~0 ~1 ~-14 ~0 ~10 ~-14 minecraft:dark_oak_log[axis=y]
fill ~16 ~1 ~-14 ~16 ~10 ~-14 minecraft:dark_oak_log[axis=y]
fill ~-16 ~10 ~-14 ~-16 ~10 ~14 minecraft:spruce_log[axis=z]
fill ~0 ~10 ~-14 ~0 ~10 ~14 minecraft:spruce_log[axis=z]
fill ~16 ~10 ~-14 ~16 ~10 ~14 minecraft:spruce_log[axis=z]

# Irregular repairs are embedded in the wall surface, never floating as isolated accents.
fill ~-25 ~1 ~-12 ~-25 ~3 ~-9 minecraft:mossy_stone_bricks
fill ~25 ~2 ~9 ~25 ~4 ~12 minecraft:cracked_deepslate_bricks
fill ~-8 ~1 ~-17 ~-5 ~2 ~-17 minecraft:cracked_deepslate_bricks
fill ~10 ~1 ~17 ~13 ~2 ~17 minecraft:mossy_stone_bricks

# Rail tube: continuous ballast, full side walls, complete roof, and four blocks of headroom.
fill ~-48 ~0 ~-3 ~48 ~0 ~3 minecraft:polished_deepslate
fill ~-48 ~1 ~-2 ~48 ~3 ~2 minecraft:air
fill ~-48 ~1 ~-3 ~-19 ~4 ~-3 minecraft:deepslate_bricks
fill ~-48 ~1 ~3 ~-19 ~4 ~3 minecraft:deepslate_bricks
fill ~19 ~1 ~-3 ~48 ~4 ~-3 minecraft:deepslate_bricks
fill ~19 ~1 ~3 ~48 ~4 ~3 minecraft:deepslate_bricks
fill ~-48 ~4 ~-3 ~-19 ~4 ~3 minecraft:deepslate_tiles
fill ~19 ~4 ~-3 ~48 ~4 ~3 minecraft:deepslate_tiles
fill ~-48 ~1 ~0 ~-16 ~1 ~0 minecraft:rail[shape=east_west]
fill ~-14 ~1 ~0 ~17 ~1 ~0 minecraft:rail[shape=east_west]
fill ~19 ~1 ~0 ~48 ~1 ~0 minecraft:rail[shape=east_west]

# Three detector rails make the carriage inspection a simple west-to-east ride.
setblock ~-15 ~1 ~0 minecraft:detector_rail[shape=east_west,powered=false,waterlogged=false]
setblock ~0 ~1 ~0 minecraft:detector_rail[shape=east_west,powered=false,waterlogged=false]
setblock ~15 ~1 ~0 minecraft:detector_rail[shape=east_west,powered=false,waterlogged=false]

# Powered launch rail at the western end; each powered rail sits on its own redstone support.
setblock ~-40 ~0 ~0 minecraft:redstone_block
setblock ~-40 ~1 ~0 minecraft:powered_rail[shape=east_west,powered=true,waterlogged=false]
setblock ~-32 ~0 ~0 minecraft:redstone_block
setblock ~-32 ~1 ~0 minecraft:powered_rail[shape=east_west,powered=true,waterlogged=false]

# A full-height gate blocks the rail itself until the inspection is recorded.
fill ~18 ~1 ~-2 ~18 ~3 ~2 minecraft:iron_bars
setblock ~18 ~1 ~0 minecraft:iron_bars

# Passenger platforms, benches, luggage racks and lamp plinths.
fill ~-20 ~0 ~-10 ~20 ~0 ~-6 minecraft:polished_andesite
fill ~-20 ~0 ~6 ~20 ~0 ~10 minecraft:polished_andesite
fill ~-20 ~1 ~-10 ~20 ~1 ~-10 minecraft:dark_oak_slab[type=bottom]
fill ~-20 ~1 ~10 ~20 ~1 ~10 minecraft:dark_oak_slab[type=bottom]
fill ~-18 ~1 ~-13 ~-12 ~1 ~-13 minecraft:spruce_planks
fill ~12 ~1 ~13 ~18 ~1 ~13 minecraft:spruce_planks
fill ~-18 ~1 ~-13 ~-18 ~3 ~-13 minecraft:spruce_fence
fill ~-15 ~1 ~-13 ~-15 ~3 ~-13 minecraft:spruce_fence
fill ~-12 ~1 ~-13 ~-12 ~3 ~-13 minecraft:spruce_fence
fill ~12 ~1 ~13 ~12 ~3 ~13 minecraft:spruce_fence
fill ~15 ~1 ~13 ~15 ~3 ~13 minecraft:spruce_fence
fill ~18 ~1 ~13 ~18 ~3 ~13 minecraft:spruce_fence
fill ~-18 ~3 ~-13 ~-12 ~3 ~-13 minecraft:dark_oak_slab[type=bottom]
fill ~12 ~3 ~13 ~18 ~3 ~13 minecraft:dark_oak_slab[type=bottom]
setblock ~-19 ~2 ~-8 minecraft:polished_blackstone_bricks
setblock ~-19 ~3 ~-8 minecraft:lantern[hanging=false]
setblock ~19 ~2 ~8 minecraft:polished_blackstone_bricks
setblock ~19 ~3 ~8 minecraft:lantern[hanging=false]

# Abandoned passenger coach on a separate, fully supported service bay.
fill ~-10 ~0 ~12 ~10 ~0 ~16 minecraft:polished_deepslate
fill ~-8 ~1 ~12 ~8 ~1 ~16 minecraft:spruce_planks
fill ~-8 ~2 ~12 ~8 ~4 ~12 minecraft:dark_oak_planks
fill ~-8 ~2 ~16 ~8 ~4 ~16 minecraft:dark_oak_planks
fill ~-8 ~2 ~13 ~-8 ~4 ~15 minecraft:stripped_spruce_log[axis=y]
fill ~8 ~2 ~13 ~8 ~4 ~15 minecraft:stripped_spruce_log[axis=y]
fill ~-6 ~2 ~12 ~-4 ~3 ~12 minecraft:glass_pane
fill ~-1 ~2 ~12 ~1 ~3 ~12 minecraft:glass_pane
fill ~4 ~2 ~12 ~6 ~3 ~12 minecraft:glass_pane
fill ~-6 ~2 ~16 ~-4 ~3 ~16 minecraft:glass_pane
fill ~-1 ~2 ~16 ~1 ~3 ~16 minecraft:glass_pane
fill ~4 ~2 ~16 ~6 ~3 ~16 minecraft:glass_pane
fill ~-9 ~5 ~11 ~9 ~5 ~17 minecraft:dark_oak_planks
setblock ~-5 ~1 ~14 minecraft:iron_block
setblock ~5 ~1 ~14 minecraft:iron_block

# Confirmation key sits on a dedicated full-block plinth beside the east platform.
fill ~-2 ~0 ~12 ~2 ~0 ~14 minecraft:cut_copper
setblock ~0 ~1 ~13 minecraft:stone_button[face=floor,facing=north,powered=false]

# Journal locker: the written book occupies the central inventory slot; the minecart is beside it.
setblock ~-21 ~1 ~-14 minecraft:barrel[facing=up]
item replace block ~-21 ~1 ~-14 container.12 with minecraft:minecart 1
item replace block ~-21 ~1 ~-14 container.13 with minecraft:written_book[written_book_content={"title":"Carriage Hall Timetable","author":"Ilyan Rook","generation":0,"pages":["Ride from west to east over all three plates. Press the key at the south desk. The east gate opens there.","Four tickets to HOME. The punches are mine. I made this punch so a man could ride back even if he lost his ticket. Now I wish I had left it broken."]}] 1
setblock ~20 ~1 ~-13 minecraft:barrel[facing=up]
item replace block ~20 ~1 ~-13 container.13 with minecraft:written_book[written_book_content={title:'Passenger Receipt',author:'Mara Bell',generation:0,pages:['The counter on the receipt shows four passengers. The paper is warm where the fifth ticket should be punched. There is no fifth ticket in the drawer.','The book recorded the return before the train left. The train left this hall with four passengers and returned with four passengers, but the ledger lists a fifth arrival time.','The route onward leads to the Freight Lift. Its brake register is stamped with tomorrow’s date.']}] 1
function quiet_trace:sites/carriage_hall/roof
function quiet_trace:sites/carriage_hall/timetable_wall
function quiet_trace:sites/carriage_hall/wayfinding
