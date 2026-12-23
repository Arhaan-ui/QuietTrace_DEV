# SITE 11 — THE CROSSROADS JUNCTION. Approach arrives from the north (z-negative).
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_crossroads"]}
# Full foundation and level floor, with weathered patches placed on the foundation only.
fill ~-19 ~-2 ~-15 ~19 ~-1 ~15 minecraft:cobbled_deepslate
fill ~-18 ~0 ~-14 ~18 ~0 ~14 minecraft:polished_deepslate
fill ~-18 ~1 ~-14 ~18 ~7 ~14 minecraft:deepslate_bricks hollow
# The shell's bottom layer is at Y+1. Clear the hall above its Y+0 floor
# before installing the controls, branch paths and furnishings.
fill ~-17 ~1 ~-13 ~17 ~3 ~13 minecraft:air
fill ~-17 ~7 ~-13 ~17 ~7 ~13 minecraft:deepslate_tiles
# Aged wall repairs: irregular patches in the shell, not a repeated checkerboard.
fill ~-18 ~1 ~-11 ~-18 ~2 ~-8 minecraft:mossy_stone_bricks
fill ~18 ~1 ~7 ~18 ~3 ~10 minecraft:cracked_deepslate_bricks
fill ~-9 ~1 ~-14 ~-6 ~2 ~-14 minecraft:cracked_deepslate_bricks
fill ~8 ~1 ~14 ~11 ~2 ~14 minecraft:mossy_stone_bricks
# Four timber ribs support the roof beams.
fill ~-15 ~1 ~-11 ~-15 ~6 ~-11 minecraft:dark_oak_log[axis=y]
fill ~15 ~1 ~-11 ~15 ~6 ~-11 minecraft:dark_oak_log[axis=y]
fill ~-15 ~1 ~11 ~-15 ~6 ~11 minecraft:dark_oak_log[axis=y]
fill ~15 ~1 ~11 ~15 ~6 ~11 minecraft:dark_oak_log[axis=y]
fill ~-15 ~6 ~-11 ~15 ~6 ~-11 minecraft:spruce_log[axis=x]
fill ~-15 ~6 ~11 ~15 ~6 ~11 minecraft:spruce_log[axis=x]
fill ~-15 ~6 ~-10 ~-15 ~6 ~10 minecraft:spruce_log[axis=z]
fill ~15 ~6 ~-10 ~15 ~6 ~10 minecraft:spruce_log[axis=z]
# Entrance ramp from the descending stair: eight solid-backed steps into the hall.
fill ~-2 ~1 ~-14 ~-2 ~8 ~-7 minecraft:deepslate_bricks
fill ~2 ~1 ~-14 ~2 ~8 ~-7 minecraft:deepslate_bricks
setblock ~0 ~7 ~-14 minecraft:polished_deepslate
setblock ~0 ~8 ~-14 minecraft:polished_deepslate_stairs[facing=south,half=bottom,shape=straight,waterlogged=false]
setblock ~0 ~6 ~-13 minecraft:polished_deepslate
setblock ~0 ~7 ~-13 minecraft:polished_deepslate_stairs[facing=south,half=bottom,shape=straight,waterlogged=false]
setblock ~0 ~5 ~-12 minecraft:polished_deepslate
setblock ~0 ~6 ~-12 minecraft:polished_deepslate_stairs[facing=south,half=bottom,shape=straight,waterlogged=false]
setblock ~0 ~4 ~-11 minecraft:polished_deepslate
setblock ~0 ~5 ~-11 minecraft:polished_deepslate_stairs[facing=south,half=bottom,shape=straight,waterlogged=false]
setblock ~0 ~3 ~-10 minecraft:polished_deepslate
setblock ~0 ~4 ~-10 minecraft:polished_deepslate_stairs[facing=south,half=bottom,shape=straight,waterlogged=false]
setblock ~0 ~2 ~-9 minecraft:polished_deepslate
setblock ~0 ~3 ~-9 minecraft:polished_deepslate_stairs[facing=south,half=bottom,shape=straight,waterlogged=false]
setblock ~0 ~1 ~-8 minecraft:polished_deepslate
setblock ~0 ~2 ~-8 minecraft:polished_deepslate_stairs[facing=south,half=bottom,shape=straight,waterlogged=false]
setblock ~0 ~0 ~-7 minecraft:polished_deepslate
setblock ~0 ~1 ~-7 minecraft:polished_deepslate_stairs[facing=south,half=bottom,shape=straight,waterlogged=false]
# The north entrance feeds the junction; the east/left rail is the only continuing rail.
fill ~-2 ~0 ~-3 ~2 ~0 ~-1 minecraft:gravel
fill ~-3 ~0 ~-6 ~16 ~0 ~-6 minecraft:gravel
fill ~40 ~0 ~0 ~48 ~0 ~0 minecraft:polished_deepslate
fill ~-3 ~1 ~-6 ~16 ~1 ~-6 minecraft:rail[shape=east_west]
fill ~-2 ~0 ~-13 ~2 ~0 ~-7 minecraft:polished_andesite
fill ~-2 ~1 ~-13 ~2 ~1 ~-7 minecraft:polished_andesite
# LEFT branch (east, viewed while entering from the north) is the continuing route.
fill ~4 ~1 ~-9 ~16 ~1 ~-3 minecraft:polished_andesite
fill ~4 ~1 ~-9 ~4 ~4 ~-3 minecraft:deepslate_bricks
fill ~16 ~1 ~-9 ~16 ~4 ~-3 minecraft:deepslate_bricks
fill ~4 ~4 ~-9 ~16 ~4 ~-9 minecraft:dark_oak_log[axis=x]
setblock ~4 ~2 ~-4 minecraft:stone_pressure_plate[powered=false]
setblock ~17 ~1 ~-6 minecraft:iron_door[facing=east,half=lower,hinge=left,open=false,powered=false]
setblock ~17 ~2 ~-6 minecraft:iron_door[facing=east,half=upper,hinge=left,open=false,powered=false]
setblock ~15 ~4 ~-6 minecraft:polished_blackstone_bricks
setblock ~15 ~5 ~-6 minecraft:lantern[hanging=false]
setblock ~5 ~4 ~-6 minecraft:polished_blackstone_bricks
setblock ~5 ~5 ~-6 minecraft:lantern[hanging=false]
# A short sealed tunnel stub beyond the left door points toward the next rail section.
fill ~18 ~0 ~-8 ~28 ~0 ~-4 minecraft:gravel
fill ~18 ~1 ~-8 ~28 ~4 ~-8 minecraft:deepslate_bricks
fill ~18 ~1 ~-4 ~28 ~4 ~-4 minecraft:deepslate_bricks
fill ~18 ~4 ~-8 ~28 ~4 ~-4 minecraft:deepslate_tiles
fill ~28 ~1 ~-8 ~28 ~3 ~-4 minecraft:deepslate_bricks
# RIGHT branch (west) is the false continuation; its hall doorway leads into a covered return loop.
fill ~-16 ~1 ~-9 ~-4 ~1 ~-3 minecraft:polished_andesite
fill ~-16 ~1 ~-9 ~-16 ~4 ~-3 minecraft:deepslate_bricks
fill ~-4 ~1 ~-9 ~-4 ~4 ~-3 minecraft:deepslate_bricks
fill ~-16 ~4 ~-9 ~-4 ~4 ~-9 minecraft:spruce_log[axis=x]
fill ~-17 ~1 ~-8 ~-17 ~3 ~-7 minecraft:iron_bars
fill ~-17 ~1 ~-5 ~-17 ~3 ~-4 minecraft:iron_bars
setblock ~-12 ~1 ~-8 minecraft:barrel[facing=up]
item replace block ~-12 ~1 ~-8 container.13 with minecraft:written_book[written_book_content={title:'The Safe Branch',author:'Ilyan Rook',generation:0,pages:['I took the right-hand line because the note at the Records House said not to turn left. The track ended at an inspection screen. Behind it was the same platform, with the same lantern still swinging.','I walked back. The sound of my own steps came from the corridor before I reached it. The right-hand path brings you back. It goes no farther.','Only the left-hand passage leads away from this room. Every route sheet has the same warning. I cannot tell who wrote it first.']}] 1
# The shared switch table and a route ledger sit on supported plinths.
fill ~-2 ~0 ~-1 ~2 ~0 ~1 minecraft:cut_copper
setblock ~0 ~1 ~0 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~-2 ~1 ~-2 minecraft:barrel[facing=up]
item replace block ~-2 ~1 ~-2 container.13 with minecraft:written_book[written_book_content={title:'Junction Ledger',author:'Mara Bell',generation:0,pages:['The numbers on the route sheet point to a place. No survey map shows it. The railway points toward it, but every map calls that square empty.','The first map has ten marks. The second has ten more, all below ground. A third page appeared in the case this morning. It lists places we have not built yet.','Whatever you do at the crossroads, DONT turn left. I copied the words from the receiver. The ink was dry before I opened the book.']}] 1
setblock ~-7 ~4 ~-2 minecraft:polished_blackstone_bricks
setblock ~-7 ~5 ~-2 minecraft:lantern[hanging=false]
setblock ~7 ~4 ~2 minecraft:polished_blackstone_bricks
setblock ~7 ~5 ~2 minecraft:lantern[hanging=false]

# The east continuation remains blocked at the left gate until the deliberately misleading instruction is defied.
fill ~17 ~0 ~-9 ~48 ~0 ~-3 minecraft:polished_deepslate
fill ~18 ~1 ~-9 ~48 ~4 ~-9 minecraft:deepslate_bricks
fill ~18 ~1 ~-3 ~48 ~4 ~-3 minecraft:deepslate_bricks
fill ~18 ~4 ~-9 ~48 ~4 ~-3 minecraft:deepslate_tiles
fill ~18 ~1 ~-6 ~35 ~1 ~-6 minecraft:rail[shape=east_west]
fill ~37 ~1 ~0 ~48 ~1 ~0 minecraft:rail[shape=east_west]
fill ~33 ~0 ~-9 ~39 ~0 ~3 minecraft:polished_deepslate
fill ~33 ~1 ~-9 ~33 ~4 ~3 minecraft:deepslate_bricks
fill ~39 ~1 ~-9 ~39 ~4 ~3 minecraft:deepslate_bricks
fill ~33 ~4 ~-9 ~39 ~4 ~3 minecraft:deepslate_tiles
fill ~36 ~1 ~-5 ~36 ~1 ~-1 minecraft:rail[shape=north_south]
setblock ~36 ~1 ~-6 minecraft:rail[shape=south_west]
setblock ~36 ~1 ~0 minecraft:rail[shape=north_east]
# RAIL PORTAL APERTURES — keep the east continuation unobstructed by screen masonry.
fill ~33 ~2 ~-6 ~33 ~3 ~-6 minecraft:air
setblock ~33 ~1 ~-6 minecraft:rail[shape=east_west]
fill ~39 ~2 ~0 ~39 ~3 ~0 minecraft:air
setblock ~39 ~1 ~0 minecraft:rail[shape=east_west]
# FINAL CONTINUOUS EAST/LEFT RAIL — lay track after the station floors and side paths.
fill ~-3 ~1 ~-6 ~16 ~1 ~-6 minecraft:rail[shape=east_west]
# Rail throat has full side piers and an uninterrupted roof at both portal ends.
fill ~17 ~1 ~-9 ~17 ~4 ~-9 minecraft:polished_blackstone_bricks
fill ~17 ~1 ~-3 ~17 ~4 ~-3 minecraft:polished_blackstone_bricks
fill ~17 ~4 ~-9 ~17 ~4 ~-3 minecraft:deepslate_tiles

# WEST/RIGHT RETURN LOOP — a covered service passage leaves the branch, wraps around the
# west and south foundations, and re-enters the same hall. It is a walking route with no trigger.
# The local footprint extends only to x=-23 and z=19; the north entrance and east rail stay clear.
fill ~-21 ~-2 ~-8 ~-17 ~-1 ~-4 minecraft:cobbled_deepslate
fill ~-23 ~-2 ~-6 ~-19 ~-1 ~18 minecraft:cobbled_deepslate
fill ~-21 ~-2 ~15 ~-6 ~-1 ~19 minecraft:cobbled_deepslate
fill ~-8 ~-2 ~15 ~-4 ~-1 ~17 minecraft:cobbled_deepslate

# Continuous polished floors through the west, south, and inner return legs.
fill ~-21 ~0 ~-7 ~-16 ~0 ~-5 minecraft:polished_deepslate
fill ~-22 ~0 ~-6 ~-20 ~0 ~18 minecraft:polished_deepslate
fill ~-21 ~0 ~16 ~-6 ~0 ~18 minecraft:polished_deepslate
fill ~-7 ~0 ~6 ~-5 ~0 ~17 minecraft:polished_deepslate

# Three-block-high deepslate tunnel walls with tiled roofs.
fill ~-21 ~1 ~-8 ~-16 ~3 ~-8 minecraft:deepslate_bricks
fill ~-21 ~1 ~-4 ~-16 ~3 ~-4 minecraft:deepslate_bricks
fill ~-23 ~1 ~-6 ~-23 ~3 ~18 minecraft:deepslate_bricks
fill ~-19 ~1 ~-6 ~-19 ~3 ~18 minecraft:deepslate_bricks
fill ~-21 ~1 ~15 ~-6 ~3 ~15 minecraft:deepslate_bricks
fill ~-21 ~1 ~19 ~-6 ~3 ~19 minecraft:deepslate_bricks
fill ~-8 ~1 ~6 ~-8 ~3 ~17 minecraft:deepslate_bricks
fill ~-4 ~1 ~6 ~-4 ~3 ~17 minecraft:deepslate_bricks
fill ~-21 ~4 ~-8 ~-16 ~4 ~-4 minecraft:deepslate_tiles
fill ~-23 ~4 ~-6 ~-19 ~4 ~18 minecraft:deepslate_tiles
fill ~-21 ~4 ~15 ~-6 ~4 ~19 minecraft:deepslate_tiles
fill ~-8 ~4 ~6 ~-4 ~4 ~17 minecraft:deepslate_tiles

# Clear the connected walking envelope, including the hall entrance and return openings.
fill ~-4 ~2 ~-7 ~-4 ~3 ~-5 minecraft:air
fill ~-21 ~1 ~-7 ~-16 ~3 ~-5 minecraft:air
fill ~-22 ~1 ~-6 ~-20 ~3 ~18 minecraft:air
fill ~-21 ~1 ~16 ~-6 ~3 ~18 minecraft:air
fill ~-7 ~1 ~6 ~-5 ~3 ~17 minecraft:air

# Timber frames and lanterns make the exterior service route read as maintained railway infrastructure.
fill ~-20 ~1 ~-8 ~-20 ~3 ~-8 minecraft:dark_oak_log[axis=y]
fill ~-20 ~1 ~-4 ~-20 ~3 ~-4 minecraft:dark_oak_log[axis=y]
fill ~-20 ~4 ~-8 ~-20 ~4 ~-4 minecraft:spruce_log[axis=z]
fill ~-23 ~1 ~0 ~-23 ~3 ~0 minecraft:dark_oak_log[axis=y]
fill ~-19 ~1 ~0 ~-19 ~3 ~0 minecraft:dark_oak_log[axis=y]
fill ~-23 ~4 ~0 ~-19 ~4 ~0 minecraft:spruce_log[axis=x]
fill ~-23 ~1 ~8 ~-23 ~3 ~8 minecraft:dark_oak_log[axis=y]
fill ~-19 ~1 ~8 ~-19 ~3 ~8 minecraft:dark_oak_log[axis=y]
fill ~-23 ~4 ~8 ~-19 ~4 ~8 minecraft:spruce_log[axis=x]
fill ~-8 ~1 ~8 ~-8 ~3 ~8 minecraft:dark_oak_log[axis=y]
fill ~-4 ~1 ~8 ~-4 ~3 ~8 minecraft:dark_oak_log[axis=y]
fill ~-8 ~4 ~8 ~-4 ~4 ~8 minecraft:spruce_log[axis=x]
setblock ~-19 ~2 ~-2 minecraft:lantern[hanging=false]
setblock ~-19 ~2 ~6 minecraft:lantern[hanging=false]
setblock ~-8 ~2 ~12 minecraft:lantern[hanging=false]

# Recognizable return threshold in the south wall; the copper floor stripe marks re-entry into the hall.
fill ~-8 ~1 ~14 ~-8 ~3 ~14 minecraft:polished_blackstone_bricks
fill ~-4 ~1 ~14 ~-4 ~3 ~14 minecraft:polished_blackstone_bricks
fill ~-8 ~4 ~14 ~-4 ~4 ~14 minecraft:spruce_log[axis=x]
setblock ~-8 ~1 ~14 minecraft:lantern[hanging=false]
setblock ~-4 ~1 ~14 minecraft:lantern[hanging=false]
fill ~-7 ~0 ~13 ~-5 ~0 ~13 minecraft:cut_copper

# A matching arch and copper threshold identify the point where the loop opens back into the hall.
fill ~-8 ~1 ~6 ~-8 ~3 ~6 minecraft:polished_blackstone_bricks
fill ~-4 ~1 ~6 ~-4 ~3 ~6 minecraft:polished_blackstone_bricks
fill ~-8 ~4 ~6 ~-4 ~4 ~6 minecraft:spruce_log[axis=x]
setblock ~-8 ~1 ~6 minecraft:lantern[hanging=false]
setblock ~-4 ~1 ~6 minecraft:lantern[hanging=false]
fill ~-7 ~0 ~6 ~-5 ~0 ~6 minecraft:cut_copper
function quiet_trace:sites/crossroads/signal_gallery
function quiet_trace:sites/crossroads/return_gallery
function quiet_trace:sites/crossroads/seal_return
function quiet_trace:sites/crossroads/left_exit
function quiet_trace:sites/crossroads/wayfinding
function quiet_trace:sites/crossroads/rail_clearance
