# SITE 13 — THE RELAY EXCHANGE. Copper signal table, insulators and a maintenance trolley spur.
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_relay_exchange"]}
fill ~-16 ~-2 ~-12 ~16 ~-1 ~12 minecraft:cobbled_deepslate
fill ~-15 ~0 ~-11 ~15 ~0 ~11 minecraft:polished_deepslate
fill ~-15 ~1 ~-11 ~15 ~6 ~11 minecraft:deepslate_bricks hollow
fill ~-14 ~6 ~-10 ~14 ~6 ~10 minecraft:deepslate_tiles
# Copper busbar supports and timber roof ties.
fill ~-12 ~1 ~-8 ~-12 ~5 ~8 minecraft:chiseled_deepslate
fill ~12 ~1 ~-8 ~12 ~5 ~8 minecraft:chiseled_deepslate
fill ~-12 ~5 ~-8 ~12 ~5 ~-8 minecraft:dark_oak_log[axis=x]
fill ~-12 ~5 ~8 ~12 ~5 ~8 minecraft:dark_oak_log[axis=x]
# Central copper relay table has a full support plinth.
fill ~-5 ~0 ~7 ~5 ~0 ~11 minecraft:cut_copper
fill ~-4 ~1 ~8 ~4 ~1 ~10 minecraft:oxidized_copper
setblock ~0 ~2 ~9 minecraft:lightning_rod[facing=up,waterlogged=false]
setblock ~-3 ~2 ~8 minecraft:lightning_rod[facing=up,waterlogged=false]
setblock ~3 ~2 ~10 minecraft:lightning_rod[facing=up,waterlogged=false]
# Four grounded indicator plinths: the relay responds as a single pattern, not four simultaneous sounds.
fill ~-10 ~0 ~-9 ~-8 ~0 ~-7 minecraft:polished_blackstone_bricks
fill ~8 ~0 ~-9 ~10 ~0 ~-7 minecraft:polished_blackstone_bricks
fill ~-10 ~0 ~7 ~-8 ~0 ~9 minecraft:polished_blackstone_bricks
fill ~8 ~0 ~7 ~10 ~0 ~9 minecraft:polished_blackstone_bricks
setblock ~-9 ~1 ~-8 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~9 ~1 ~-8 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~-9 ~1 ~8 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~9 ~1 ~8 minecraft:oxidized_copper_bulb[lit=false,powered=false]
# Trolley spur rests on gravel ballast with a short powered section.
fill ~-14 ~0 ~0 ~-6 ~0 ~0 minecraft:gravel
fill ~-14 ~1 ~0 ~-6 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~-13 ~1 ~0 minecraft:powered_rail[shape=east_west,powered=false,waterlogged=false]
setblock ~-8 ~1 ~0 minecraft:detector_rail[shape=east_west,powered=false,waterlogged=false]
# Simple recording key and supported ceiling lights.
setblock ~0 ~1 ~5 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~-6 ~4 ~-4 minecraft:polished_blackstone_bricks
setblock ~-6 ~5 ~-4 minecraft:lantern[hanging=false]
setblock ~6 ~4 ~4 minecraft:polished_blackstone_bricks
setblock ~6 ~5 ~4 minecraft:lantern[hanging=false]
setblock ~-13 ~1 ~-9 minecraft:barrel[facing=up]
item replace block ~-13 ~1 ~-9 container.13 with minecraft:written_book[written_book_content={"title":"Relay Exchange Log","author":"Mara Bell","generation":0,"pages":["Press the key once. Watch the four lamps. When the last lamp stops, look below the key.","I timed a pulse in the stone. Rook cut the wire. Same time. I crossed out the time in the log. The next pulse was as long as the stroke of my pen."]}] 1

# RELAY EXCHANGE THROUGH-LINE — the maintenance trolley spur becomes the main supported line.
fill ~-48 ~1 ~-2 ~48 ~3 ~2 minecraft:air
fill ~-48 ~0 ~-3 ~48 ~0 ~3 minecraft:polished_deepslate
fill ~-48 ~1 ~-3 ~-16 ~4 ~-3 minecraft:deepslate_bricks
fill ~-48 ~1 ~3 ~-16 ~4 ~3 minecraft:deepslate_bricks
fill ~16 ~1 ~-3 ~48 ~4 ~-3 minecraft:deepslate_bricks
fill ~16 ~1 ~3 ~48 ~4 ~3 minecraft:deepslate_bricks
fill ~-48 ~4 ~-3 ~-16 ~4 ~3 minecraft:deepslate_tiles
fill ~16 ~4 ~-3 ~48 ~4 ~3 minecraft:deepslate_tiles
fill ~-48 ~1 ~0 ~17 ~1 ~0 minecraft:rail[shape=east_west]
fill ~19 ~1 ~0 ~48 ~1 ~0 minecraft:rail[shape=east_west]
# Restore the short maintenance-test pieces as part of the continuous main line.
setblock ~-13 ~1 ~0 minecraft:powered_rail[shape=east_west,powered=false,waterlogged=false]
setblock ~-8 ~1 ~0 minecraft:detector_rail[shape=east_west,powered=false,waterlogged=false]
# Route gate is anchored to the floor and portal walls.
fill ~18 ~1 ~-2 ~18 ~3 ~2 minecraft:iron_bars
fill ~18 ~1 ~-3 ~18 ~4 ~-3 minecraft:polished_blackstone_bricks
fill ~18 ~1 ~3 ~18 ~4 ~3 minecraft:polished_blackstone_bricks
fill ~18 ~4 ~-3 ~18 ~4 ~3 minecraft:deepslate_tiles
function quiet_trace:sites/relay_exchange/roof
function quiet_trace:sites/relay_exchange/bus_wall
function quiet_trace:sites/relay_exchange/wayfinding
