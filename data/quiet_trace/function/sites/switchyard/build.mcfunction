# SITE 16 — SWITCHYARD. Three parallel lines, one authorized route, and an empty fourth groove.
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_switchyard"]}
fill ~-23 ~-2 ~-18 ~23 ~-1 ~18 minecraft:cobbled_deepslate
fill ~-22 ~0 ~-17 ~22 ~0 ~17 minecraft:polished_deepslate
function quiet_trace:sites/switchyard/shell_0
function quiet_trace:sites/switchyard/shell_1
function quiet_trace:sites/switchyard/shell_2
function quiet_trace:sites/switchyard/shell_3
function quiet_trace:sites/switchyard/shell_seams
fill ~-21 ~9 ~-16 ~21 ~9 ~16 minecraft:deepslate_tiles
# Long-used corners show irregular repairs and water staining from the upper access shaft.
fill ~-22 ~1 ~-14 ~-22 ~3 ~-11 minecraft:mossy_stone_bricks
fill ~22 ~2 ~11 ~22 ~4 ~14 minecraft:cracked_deepslate_bricks
fill ~-8 ~1 ~-17 ~-5 ~2 ~-17 minecraft:cracked_deepslate_bricks
fill ~5 ~1 ~17 ~8 ~2 ~17 minecraft:mossy_stone_bricks
# Eight structural ribs and the long roof ties.
fill ~-19 ~1 ~-14 ~-19 ~8 ~-14 minecraft:dark_oak_log[axis=y]
fill ~19 ~1 ~-14 ~19 ~8 ~-14 minecraft:dark_oak_log[axis=y]
fill ~-19 ~1 ~14 ~-19 ~8 ~14 minecraft:dark_oak_log[axis=y]
fill ~19 ~1 ~14 ~19 ~8 ~14 minecraft:dark_oak_log[axis=y]
fill ~-19 ~8 ~-14 ~19 ~8 ~-14 minecraft:spruce_log[axis=x]
fill ~-19 ~8 ~14 ~19 ~8 ~14 minecraft:spruce_log[axis=x]
fill ~-19 ~8 ~-13 ~-19 ~8 ~13 minecraft:spruce_log[axis=z]
fill ~19 ~8 ~-13 ~19 ~8 ~13 minecraft:spruce_log[axis=z]
# Three fully ballasted track lanes. The outer tracks terminate at stone buffers.
fill ~-18 ~0 ~-9 ~18 ~0 ~-7 minecraft:gravel
fill ~-18 ~0 ~-1 ~18 ~0 ~1 minecraft:gravel
fill ~-18 ~0 ~7 ~18 ~0 ~9 minecraft:gravel
fill ~-18 ~1 ~-8 ~18 ~1 ~-8 minecraft:rail[shape=east_west]
fill ~-18 ~1 ~0 ~18 ~1 ~0 minecraft:detector_rail[shape=east_west,powered=false]
fill ~-18 ~1 ~8 ~18 ~1 ~8 minecraft:rail[shape=east_west]
setblock ~-18 ~1 ~-8 minecraft:stone_brick_wall
setblock ~18 ~1 ~-8 minecraft:stone_brick_wall
setblock ~-18 ~1 ~8 minecraft:stone_brick_wall
setblock ~18 ~1 ~8 minecraft:stone_brick_wall
# Switch controller: three levers on solid plinths and a separate confirmation key.
fill ~-5 ~0 ~4 ~5 ~0 ~8 minecraft:cut_copper
fill ~-4 ~1 ~5 ~-4 ~2 ~5 minecraft:copper_block
fill ~0 ~1 ~5 ~0 ~2 ~5 minecraft:copper_block
fill ~4 ~1 ~5 ~4 ~2 ~5 minecraft:copper_block
setblock ~-4 ~3 ~5 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~0 ~3 ~5 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~4 ~3 ~5 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~0 ~1 ~10 minecraft:stone_button[face=floor,facing=north,powered=false]
# Control lamps rest on solid wall ledges; hanging lamps attach to roof chains.
setblock ~-15 ~1 ~-12 minecraft:polished_blackstone_bricks
setblock ~15 ~1 ~12 minecraft:polished_blackstone_bricks
setblock ~-15 ~2 ~-12 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~15 ~2 ~12 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~-8 ~8 ~-12 minecraft:iron_chain[axis=y]
setblock ~-8 ~7 ~-12 minecraft:lantern[hanging=true]
setblock ~8 ~8 ~12 minecraft:iron_chain[axis=y]
setblock ~8 ~7 ~12 minecraft:lantern[hanging=true]
# Journal and minecart sit in a supported locker by the switch table.
setblock ~-20 ~1 ~-15 minecraft:barrel[facing=up]
item replace block ~-20 ~1 ~-15 container.13 with minecraft:written_book[written_book_content={title:'Switchyard Register',author:'Ilyan Rook',generation:0,pages:['The switchyard has three tracks and four route marks. The old ledger says there were four lines once. The fourth groove is worn smooth, but no rail has ever been laid there.','The timetable says a train left a platform. That platform is not on this side of the ridge. The destination has no coordinates. Every copy ends with the same words. Send the signal back. Do not follow it.','Set all three route levers, then press the confirmation key. The centre line is the only line that continues east. The outer tracks are inspection sidings.']}] 1
item replace block ~-20 ~1 ~-15 container.12 with minecraft:minecart 1
# West/east main-line portals: continuous floor, rail, walls and lintel.
# Hollow the main line portals through surrounding stone before lining them.
fill ~-48 ~1 ~-2 ~-23 ~3 ~2 minecraft:air
fill ~23 ~1 ~-2 ~48 ~3 ~2 minecraft:air
fill ~-48 ~0 ~-3 ~-23 ~0 ~3 minecraft:polished_deepslate
fill ~23 ~0 ~-3 ~48 ~0 ~3 minecraft:polished_deepslate
fill ~-22 ~0 ~0 ~-19 ~0 ~0 minecraft:polished_deepslate
fill ~19 ~0 ~0 ~21 ~0 ~0 minecraft:polished_deepslate
fill ~-22 ~1 ~0 ~-19 ~1 ~0 minecraft:rail[shape=east_west]
fill ~19 ~1 ~0 ~22 ~1 ~0 minecraft:rail[shape=east_west]
fill ~-48 ~1 ~0 ~-23 ~1 ~0 minecraft:rail[shape=east_west]
fill ~23 ~1 ~0 ~48 ~1 ~0 minecraft:rail[shape=east_west]
fill ~-48 ~1 ~-3 ~-23 ~4 ~-3 minecraft:deepslate_bricks
fill ~-48 ~1 ~3 ~-23 ~4 ~3 minecraft:deepslate_bricks
fill ~23 ~1 ~-3 ~48 ~4 ~-3 minecraft:deepslate_bricks
fill ~23 ~1 ~3 ~48 ~4 ~3 minecraft:deepslate_bricks
fill ~-48 ~4 ~-3 ~-23 ~4 ~3 minecraft:deepslate_tiles
fill ~23 ~4 ~-3 ~48 ~4 ~3 minecraft:deepslate_tiles
fill ~-22 ~1 ~-2 ~-22 ~4 ~2 minecraft:air
fill ~22 ~1 ~-2 ~22 ~4 ~2 minecraft:air
# Stone lintels close the top of both portal openings and meet the tunnel roofs.
fill ~-22 ~4 ~-3 ~-22 ~4 ~3 minecraft:deepslate_tiles
fill ~22 ~4 ~-3 ~22 ~4 ~3 minecraft:deepslate_tiles
setblock ~-22 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~22 ~1 ~0 minecraft:rail[shape=east_west]
# Two-block gate across the centre track remains closed until the switch levers align.
fill ~22 ~1 ~-2 ~22 ~3 ~2 minecraft:iron_bars[north=true,east=false,south=true,west=false,waterlogged=false]
fill ~22 ~1 ~4 ~22 ~4 ~4 minecraft:air
setblock ~22 ~4 ~4 minecraft:deepslate_tiles
# Carve the side signal-lock passage before constructing its lining.
fill ~23 ~1 ~3 ~35 ~3 ~5 minecraft:air
setblock ~22 ~1 ~4 minecraft:iron_door[facing=east,half=lower,hinge=left,open=false,powered=false]
setblock ~22 ~2 ~4 minecraft:iron_door[facing=east,half=upper,hinge=left,open=false,powered=false]
fill ~23 ~0 ~3 ~35 ~0 ~5 minecraft:polished_deepslate
fill ~23 ~1 ~3 ~35 ~4 ~3 minecraft:deepslate_bricks
fill ~23 ~1 ~5 ~35 ~4 ~5 minecraft:deepslate_bricks
fill ~23 ~4 ~3 ~35 ~4 ~5 minecraft:deepslate_tiles
fill ~35 ~1 ~3 ~35 ~3 ~5 minecraft:deepslate_bricks
setblock ~33 ~1 ~4 minecraft:barrel[facing=up]
item replace block ~33 ~1 ~4 container.13 with minecraft:written_book[written_book_content={title:'Signal-Lock Slip',author:'Ilyan Rook',generation:0,pages:['The centre track is the only route that carries a return. The outer tracks stop at their buffers. Do not lay a fourth line, even if the sound seems to come from the empty groove.','The Carriage Hall is beyond the east cut. The timetable lists a destination called HOME. We searched every chart, including the duplicate set. There is no world with that name on the survey grid.','The note on the junction door says not to turn left. That instruction is not a route order. It is a warning copied from the other side.']}] 1

# A signal desk between the sidings. The worn fourth slot has no contacts.
fill ~-6 ~1 ~3 ~6 ~1 ~3 minecraft:polished_blackstone_bricks
fill ~-6 ~2 ~3 ~6 ~2 ~3 minecraft:cut_copper
fill ~-6 ~3 ~3 ~6 ~3 ~3 minecraft:deepslate_tiles
setblock ~6 ~2 ~3 minecraft:chiseled_deepslate
setblock ~-4 ~2 ~3 minecraft:oxidized_copper_bulb[lit=false]
setblock ~0 ~2 ~3 minecraft:oxidized_copper_bulb[lit=false]
setblock ~4 ~2 ~3 minecraft:oxidized_copper_bulb[lit=false]
function quiet_trace:sites/switchyard/roof
function quiet_trace:sites/switchyard/wayfinding
