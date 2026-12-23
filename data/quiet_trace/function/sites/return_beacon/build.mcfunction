# SURFACE STRUCTURE FOUNDATION — six-block-deep full-block platform fills natural 1–2 block terrain changes without floating sections.
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_return_beacon"]}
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

# Tower foundation and raised plinth stand beside the rail, not over its clearance.
fill ~-13 ~-2 ~4 ~13 ~-1 ~25 minecraft:polished_blackstone_bricks
fill ~-12 ~0 ~5 ~12 ~0 ~24 minecraft:cut_copper
# Four full piers and a closed masonry core support the high beacon lantern.
fill ~-10 ~1 ~6 ~-10 ~20 ~6 minecraft:polished_blackstone_bricks
fill ~10 ~1 ~6 ~10 ~20 ~6 minecraft:polished_blackstone_bricks
fill ~-10 ~1 ~23 ~-10 ~20 ~23 minecraft:polished_blackstone_bricks
fill ~10 ~1 ~23 ~10 ~20 ~23 minecraft:polished_blackstone_bricks
fill ~-9 ~1 ~7 ~9 ~18 ~22 minecraft:deepslate_bricks hollow
fill ~-9 ~18 ~7 ~9 ~18 ~22 minecraft:deepslate_tiles
fill ~-10 ~20 ~6 ~10 ~20 ~6 minecraft:dark_oak_log[axis=x]
fill ~-10 ~20 ~23 ~10 ~20 ~23 minecraft:dark_oak_log[axis=x]
fill ~-10 ~20 ~7 ~-10 ~20 ~22 minecraft:spruce_log[axis=z]
fill ~10 ~20 ~7 ~10 ~20 ~22 minecraft:spruce_log[axis=z]
# Lens chamber is a full-height glass lantern box with four supported copper fins.
fill ~-6 ~8 ~10 ~6 ~15 ~20 minecraft:tinted_glass hollow
fill ~-6 ~15 ~10 ~6 ~15 ~20 minecraft:cut_copper
fill ~-7 ~8 ~14 ~-7 ~17 ~16 minecraft:cut_copper
fill ~7 ~8 ~14 ~7 ~17 ~16 minecraft:cut_copper
fill ~-2 ~8 ~9 ~2 ~17 ~9 minecraft:oxidized_copper
fill ~-2 ~8 ~21 ~2 ~17 ~21 minecraft:weathered_copper
setblock ~0 ~19 ~15 minecraft:lightning_rod[facing=up,waterlogged=false]
# Four lens levers on stable plinths; each controls one directional reflector.
fill ~-19 ~0 ~-15 ~-15 ~0 ~-11 minecraft:cut_copper
fill ~15 ~0 ~-15 ~19 ~0 ~-11 minecraft:cut_copper
fill ~-19 ~0 ~11 ~-15 ~0 ~15 minecraft:cut_copper
fill ~15 ~0 ~11 ~19 ~0 ~15 minecraft:cut_copper
setblock ~-17 ~1 ~-13 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~17 ~1 ~-13 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~-17 ~1 ~13 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~17 ~1 ~13 minecraft:lever[face=floor,facing=north,powered=false]
fill ~-2 ~0 ~18 ~2 ~0 ~22 minecraft:polished_blackstone_bricks
setblock ~0 ~1 ~20 minecraft:stone_button[face=floor,facing=north,powered=false]
# Journal is in the centre inventory slot; the four bearings are described as a practical alignment, not a riddle.
setblock ~-24 ~1 ~-18 minecraft:barrel[facing=up]
item replace block ~-24 ~1 ~-18 container.13 with minecraft:written_book[written_book_content={"title":"Return Beacon Maintenance","author":"Ada Dyer","generation":0,"pages":["Raise the four levers. Press the recorder key. Follow the line east to the hamlet.","I thought I would feel better in daylight. I can see the farmhouse from here. I can even see the loose step. It is too far away for that."]}] 1
# Masonry apron, stairs and small service posts are all grounded in the terrace.
fill ~-28 ~0 ~-20 ~-24 ~0 ~-16 minecraft:polished_andesite
setblock ~-26 ~1 ~-18 minecraft:lantern[hanging=false]
fill ~-12 ~0 ~26 ~12 ~0 ~27 minecraft:polished_blackstone_bricks

# Beacon indicator plinths are separate from the four adjustment levers and support the copper bulbs.
setblock ~-17 ~1 ~-18 minecraft:polished_blackstone_bricks
setblock ~17 ~1 ~-18 minecraft:polished_blackstone_bricks
setblock ~-17 ~1 ~18 minecraft:polished_blackstone_bricks
setblock ~17 ~1 ~18 minecraft:polished_blackstone_bricks

function quiet_trace:sites/return_beacon/approach
function quiet_trace:sites/return_beacon/service_apron
function quiet_trace:sites/return_beacon/wayfinding
