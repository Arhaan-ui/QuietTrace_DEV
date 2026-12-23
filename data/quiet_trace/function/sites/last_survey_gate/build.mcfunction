# SURFACE STRUCTURE FOUNDATION — six-block-deep full-block platform fills natural 1–2 block terrain changes without floating sections.
# Keep one canonical receiver when this builder is retried or invoked again.
kill @e[type=minecraft:marker,tag=qt_final_receiver]
kill @e[type=minecraft:marker,tag=qt_last_survey_gate]
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_last_survey_gate"]}
function quiet_trace:sites/shared/monument_foundation_0
function quiet_trace:sites/shared/monument_foundation_1
function quiet_trace:sites/shared/monument_foundation_2
function quiet_trace:sites/shared/monument_foundation_3
fill ~-35 ~0 ~-23 ~35 ~0 ~23 minecraft:polished_deepslate
# Open, supported surface railway causeway crosses the site; the rail gate replaces the centre rail until solved.
fill ~-48 ~0 ~-2 ~48 ~3 ~2 minecraft:air
fill ~-48 ~-1 ~-3 ~48 ~-1 ~3 minecraft:polished_deepslate
fill ~-48 ~0 ~0 ~48 ~0 ~0 minecraft:rail[shape=east_west]
fill ~-48 ~0 ~-3 ~48 ~3 ~-3 minecraft:deepslate_bricks
fill ~-48 ~0 ~3 ~48 ~3 ~3 minecraft:deepslate_bricks
fill ~-48 ~4 ~-3 ~48 ~4 ~3 minecraft:deepslate_tiles
# Local signal arches are full posts with beams; lamps hang directly beneath the beams.
fill ~-32 ~0 ~-2 ~-32 ~3 ~-2 minecraft:dark_oak_log[axis=y]
fill ~-32 ~0 ~2 ~-32 ~3 ~2 minecraft:dark_oak_log[axis=y]
fill ~-32 ~4 ~-2 ~-32 ~4 ~2 minecraft:spruce_log[axis=z]
setblock ~-32 ~3 ~-2 minecraft:lantern[hanging=true]
fill ~0 ~0 ~-2 ~0 ~3 ~-2 minecraft:dark_oak_log[axis=y]
fill ~0 ~0 ~2 ~0 ~3 ~2 minecraft:dark_oak_log[axis=y]
fill ~0 ~4 ~-2 ~0 ~4 ~2 minecraft:spruce_log[axis=z]
setblock ~0 ~3 ~-2 minecraft:lantern[hanging=true]
fill ~32 ~0 ~-2 ~32 ~3 ~-2 minecraft:dark_oak_log[axis=y]
fill ~32 ~0 ~2 ~32 ~3 ~2 minecraft:dark_oak_log[axis=y]
fill ~32 ~4 ~-2 ~32 ~4 ~2 minecraft:spruce_log[axis=z]
setblock ~32 ~3 ~2 minecraft:lantern[hanging=true]
# Full-height route gate. Side posts and lintel anchor the bars; the foundation supports the lower course.
fill ~18 ~0 ~-2 ~18 ~2 ~2 minecraft:iron_bars
fill ~18 ~0 ~-3 ~18 ~3 ~-3 minecraft:polished_blackstone_bricks
fill ~18 ~0 ~3 ~18 ~3 ~3 minecraft:polished_blackstone_bricks
fill ~18 ~3 ~-3 ~18 ~3 ~3 minecraft:deepslate_tiles

# Monumental outer gate foundations and twin towers flank the through-line without narrowing the rail corridor.
fill ~-36 ~-6 ~5 ~-24 ~-1 ~28 minecraft:polished_blackstone_bricks
fill ~24 ~-6 ~5 ~36 ~-1 ~28 minecraft:polished_blackstone_bricks
fill ~-34 ~0 ~7 ~-26 ~0 ~26 minecraft:polished_deepslate
fill ~26 ~0 ~7 ~34 ~0 ~26 minecraft:polished_deepslate
# Twin towers are complete hollow structures, with full roofs and continuous corner columns.
fill ~-34 ~1 ~8 ~-34 ~24 ~26 minecraft:polished_blackstone_bricks
fill ~-26 ~1 ~8 ~-26 ~24 ~26 minecraft:polished_blackstone_bricks
fill ~-34 ~1 ~8 ~-26 ~24 ~8 minecraft:polished_blackstone_bricks
fill ~-34 ~1 ~26 ~-26 ~24 ~26 minecraft:polished_blackstone_bricks
fill ~-33 ~1 ~9 ~-27 ~22 ~25 minecraft:deepslate_bricks hollow
fill ~-33 ~23 ~9 ~-27 ~23 ~25 minecraft:deepslate_tiles
fill ~-33 ~24 ~9 ~-27 ~24 ~25 minecraft:cut_copper
fill ~26 ~1 ~8 ~26 ~24 ~26 minecraft:polished_blackstone_bricks
fill ~34 ~1 ~8 ~34 ~24 ~26 minecraft:polished_blackstone_bricks
fill ~26 ~1 ~8 ~34 ~24 ~8 minecraft:polished_blackstone_bricks
fill ~26 ~1 ~26 ~34 ~24 ~26 minecraft:polished_blackstone_bricks
fill ~27 ~1 ~9 ~33 ~22 ~25 minecraft:deepslate_bricks hollow
fill ~27 ~23 ~9 ~33 ~23 ~25 minecraft:deepslate_tiles
fill ~27 ~24 ~9 ~33 ~24 ~25 minecraft:cut_copper
# Great arch spans the arrival court with full columns and double cross-beams.
fill ~-23 ~1 ~10 ~-23 ~18 ~24 minecraft:polished_blackstone_bricks
fill ~23 ~1 ~10 ~23 ~18 ~24 minecraft:polished_blackstone_bricks
fill ~-23 ~18 ~10 ~23 ~18 ~10 minecraft:dark_oak_log[axis=x]
fill ~-23 ~18 ~24 ~23 ~18 ~24 minecraft:dark_oak_log[axis=x]
fill ~-23 ~19 ~10 ~23 ~19 ~24 minecraft:deepslate_tiles
fill ~-20 ~20 ~12 ~20 ~20 ~22 minecraft:cut_copper
fill ~-18 ~21 ~14 ~18 ~21 ~20 minecraft:polished_blackstone_bricks
setblock ~0 ~22 ~17 minecraft:lightning_rod[facing=up,waterlogged=false]
# Four signature consoles are placed on isolated plinths beyond the rail clearance.
fill ~-23 ~0 ~-18 ~-19 ~0 ~-14 minecraft:cut_copper
fill ~19 ~0 ~-18 ~23 ~0 ~-14 minecraft:cut_copper
fill ~-23 ~0 ~16 ~-19 ~0 ~20 minecraft:cut_copper
fill ~19 ~0 ~16 ~23 ~0 ~20 minecraft:cut_copper
setblock ~-21 ~1 ~-16 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~21 ~1 ~-16 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~-21 ~1 ~18 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~21 ~1 ~18 minecraft:lever[face=floor,facing=north,powered=false]
fill ~-3 ~0 ~22 ~3 ~0 ~26 minecraft:polished_blackstone_bricks
setblock ~0 ~1 ~24 minecraft:stone_button[face=floor,facing=north,powered=false]
# A sunken receiving chamber is carved below the gate. The shell and stair route are fully lined.
function quiet_trace:sites/last_survey_gate/chamber_clear_0
function quiet_trace:sites/last_survey_gate/chamber_clear_1
function quiet_trace:sites/last_survey_gate/chamber_clear_2
fill ~-20 ~-8 ~-16 ~20 ~-7 ~32 minecraft:cobbled_deepslate
fill ~-17 ~-7 ~-14 ~17 ~-7 ~30 minecraft:polished_deepslate
fill ~-18 ~-6 ~-14 ~-18 ~-2 ~30 minecraft:deepslate_bricks
fill ~18 ~-6 ~-14 ~18 ~-2 ~30 minecraft:deepslate_bricks
fill ~-18 ~-6 ~-14 ~18 ~-2 ~-14 minecraft:deepslate_bricks
fill ~-18 ~-6 ~30 ~18 ~-2 ~30 minecraft:deepslate_bricks
# Observation window and black backing wall; the Watcher has a deliberately clear silhouette position.
fill ~-9 ~-6 ~-13 ~9 ~-3 ~-13 minecraft:tinted_glass
fill ~-10 ~-7 ~-14 ~10 ~-2 ~-14 minecraft:polished_blackstone_bricks
fill ~-8 ~-6 ~-12 ~8 ~-3 ~-12 minecraft:air
# The dedicated finale receiver is three blocks below the surface marker so finale functions align to this room.
summon minecraft:marker ~ ~-3 ~ {Tags:["qt_final_receiver"]}
# Receiver button sits on a raised plinth at the exact coordinate used by the existing finale activation function.
fill ~-2 ~-5 ~1 ~2 ~-5 ~5 minecraft:polished_blackstone_bricks
# A one-block step makes the raised receiver dais reachable from the chamber floor without jumping.
fill ~-2 ~-6 ~6 ~2 ~-6 ~6 minecraft:polished_andesite
setblock ~0 ~-4 ~3 minecraft:stone_button[face=floor,facing=north,powered=false]
# The exit door and final record barrel use the exact positions expected by finale/tick; supports are solid.
setblock ~0 ~-6 ~16 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false,powered=false]
setblock ~0 ~-5 ~16 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false,powered=false]
setblock ~0 ~-6 ~23 minecraft:polished_blackstone_bricks
setblock ~0 ~-5 ~23 minecraft:barrel[facing=up]
# Inner receiver wall; the final door is installed in its exact central opening.
fill ~-17 ~-6 ~16 ~-1 ~-1 ~16 minecraft:deepslate_bricks
fill ~1 ~-6 ~16 ~17 ~-1 ~16 minecraft:deepslate_bricks
fill ~-17 ~-6 ~15 ~17 ~-6 ~15 minecraft:deepslate_bricks
fill ~-17 ~-6 ~17 ~17 ~-6 ~17 minecraft:deepslate_bricks
# The surface-side journal is a separate clue before the players enter the final chamber.
setblock ~-28 ~1 ~-18 minecraft:barrel[facing=up]
item replace block ~-28 ~1 ~-18 container.13 with minecraft:written_book[written_book_content={"title":"The Last Survey","author":"Mara Bell","generation":0,"pages":["Use the four court levers. Press the south desk key. When all 28 records are in, go down the copper stair. Press the receiver once.","We tested the line with the last space open. The four traces ended. Nothing else was assigned. Vale asked me to witness it.","I signed as a witness. I have no test left that proves which of us wrote this."]}] 1
setblock ~-32 ~0 ~-20 minecraft:polished_blackstone_bricks
setblock ~-32 ~1 ~-20 minecraft:lantern[hanging=false]
setblock ~32 ~0 ~20 minecraft:polished_blackstone_bricks
setblock ~32 ~1 ~20 minecraft:lantern[hanging=false]

function quiet_trace:sites/last_survey_gate/circulation
function quiet_trace:sites/last_survey_gate/tower_interiors
function quiet_trace:sites/last_survey_gate/witness_arcade
function quiet_trace:sites/last_survey_gate/service_annex
function quiet_trace:sites/last_survey_gate/arch_supports
