# SITE 11 — THE CROSSROADS JUNCTION. Approach arrives from the north (z-negative).
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_crossroads"]}
# Full foundation and level floor, with weathered patches placed on the foundation only.
fill ~-19 ~-2 ~-15 ~19 ~-1 ~15 minecraft:cobbled_deepslate
fill ~-18 ~0 ~-14 ~18 ~0 ~14 minecraft:polished_deepslate
fill ~-18 ~1 ~-14 ~18 ~7 ~14 minecraft:deepslate_bricks hollow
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
# A central west-to-east rail bed and paired branch spurs. All rails have full-block ballast.
fill ~-2 ~0 ~-3 ~2 ~0 ~-1 minecraft:gravel
fill ~-16 ~0 ~-6 ~16 ~0 ~-6 minecraft:gravel
fill ~-24 ~0 ~-6 ~-19 ~0 ~-4 minecraft:polished_deepslate
fill ~40 ~0 ~0 ~48 ~0 ~0 minecraft:polished_deepslate
fill ~-16 ~1 ~-6 ~16 ~1 ~-6 minecraft:rail[shape=east_west]
fill ~-2 ~0 ~-13 ~2 ~0 ~-7 minecraft:polished_andesite
fill ~-2 ~1 ~-13 ~2 ~1 ~-7 minecraft:polished_andesite
# LEFT branch (east, viewed while entering from the north) is the continuing route.
fill ~4 ~1 ~-9 ~16 ~1 ~-3 minecraft:polished_andesite
fill ~4 ~1 ~-9 ~4 ~4 ~-3 minecraft:deepslate_bricks
fill ~16 ~1 ~-9 ~16 ~4 ~-3 minecraft:deepslate_bricks
fill ~4 ~4 ~-9 ~16 ~4 ~-9 minecraft:dark_oak_log[axis=x]
setblock ~4 ~1 ~-4 minecraft:stone_pressure_plate[powered=false]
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
# RIGHT branch (west) is the plausible but false continuation; it ends at an old inspection screen.
fill ~-16 ~1 ~-9 ~-4 ~1 ~-3 minecraft:polished_andesite
fill ~-16 ~1 ~-9 ~-16 ~4 ~-3 minecraft:deepslate_bricks
fill ~-4 ~1 ~-9 ~-4 ~4 ~-3 minecraft:deepslate_bricks
fill ~-16 ~4 ~-9 ~-4 ~4 ~-9 minecraft:spruce_log[axis=x]
fill ~-17 ~1 ~-8 ~-17 ~3 ~-7 minecraft:iron_bars
fill ~-17 ~1 ~-5 ~-17 ~3 ~-4 minecraft:iron_bars
setblock ~-12 ~1 ~-8 minecraft:barrel[facing=up]
item replace block ~-12 ~1 ~-8 container.13 with minecraft:written_book[written_book_content={title:'The Safe Branch',author:'Ilyan Rook',generation:0,pages:['I took the right-hand line because the note at the Records House said not to turn left. The track ended at an inspection screen. Behind it was the same platform, with the same lantern still swinging.','I walked back. The sound of my own steps came from the corridor before I reached it. The right-hand route is a return, not a continuation.','The left-hand passage is the only line that does not return to this room. The warning was copied into every version of the route sheet. I cannot tell who wrote it first.']}] 1
# The shared switch table and a route ledger sit on supported plinths.
fill ~-2 ~0 ~-1 ~2 ~0 ~1 minecraft:cut_copper
setblock ~0 ~1 ~0 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~-2 ~1 ~-2 minecraft:barrel[facing=up]
item replace block ~-2 ~1 ~-2 container.13 with minecraft:written_book[written_book_content={title:'Junction Ledger',author:'Mara Bell',generation:0,pages:['The coordinates on the route sheet describe a place that is not present in any survey grid. The railway points toward it, but every map calls that square empty.','The first map has ten marks. The second has ten more, all below ground. A third page appeared in the case this morning. It lists places we have not built yet.','Whatever you do at the crossroads, DONT turn left. I have written it exactly as it appeared in the receiver. The ink was dry before I opened the book.']}] 1
setblock ~-7 ~4 ~-2 minecraft:polished_blackstone_bricks
setblock ~-7 ~5 ~-2 minecraft:lantern[hanging=false]
setblock ~7 ~4 ~2 minecraft:polished_blackstone_bricks
setblock ~7 ~5 ~2 minecraft:lantern[hanging=false]

# WESTBOUND RAIL ARRIVAL — a supported track enters from the west, turns through the junction,
# then follows the left-hand continuation. The false/right path remains a dead-return walkway.
fill ~-48 ~1 ~-2 ~-19 ~3 ~2 minecraft:air
fill ~-48 ~0 ~-3 ~-19 ~0 ~3 minecraft:polished_deepslate
fill ~-48 ~1 ~-3 ~-19 ~4 ~-3 minecraft:deepslate_bricks
fill ~-48 ~1 ~3 ~-19 ~4 ~3 minecraft:deepslate_bricks
fill ~-48 ~4 ~-3 ~-19 ~4 ~3 minecraft:deepslate_tiles
fill ~-48 ~1 ~0 ~-25 ~1 ~0 minecraft:rail[shape=east_west]
fill ~-27 ~0 ~-3 ~-21 ~0 ~3 minecraft:polished_deepslate
fill ~-27 ~1 ~-3 ~-27 ~4 ~3 minecraft:deepslate_bricks
fill ~-21 ~1 ~-3 ~-21 ~4 ~3 minecraft:deepslate_bricks
fill ~-27 ~4 ~-3 ~-21 ~4 ~3 minecraft:deepslate_tiles
fill ~-24 ~1 ~-5 ~-24 ~1 ~-1 minecraft:rail[shape=north_south]
setblock ~-24 ~1 ~0 minecraft:rail[shape=north_west]
setblock ~-24 ~1 ~-6 minecraft:rail[shape=south_east]
fill ~-23 ~1 ~-6 ~-17 ~1 ~-6 minecraft:rail[shape=east_west]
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
# RAIL PORTAL APERTURES — keep track at portal center unobstructed by screen masonry.
fill ~-27 ~2 ~0 ~-27 ~3 ~0 minecraft:air
setblock ~-27 ~1 ~0 minecraft:rail[shape=east_west]
fill ~33 ~2 ~-6 ~33 ~3 ~-6 minecraft:air
setblock ~33 ~1 ~-6 minecraft:rail[shape=east_west]
fill ~39 ~2 ~0 ~39 ~3 ~0 minecraft:air
setblock ~39 ~1 ~0 minecraft:rail[shape=east_west]
# FINAL CONTINUOUS THROUGH-RAIL — lay track after the station floors and side paths.
fill ~-16 ~1 ~-6 ~16 ~1 ~-6 minecraft:rail[shape=east_west]
# Rail throat has full side piers and an uninterrupted roof at both portal ends.
fill ~17 ~1 ~-9 ~17 ~4 ~-9 minecraft:polished_blackstone_bricks
fill ~17 ~1 ~-3 ~17 ~4 ~-3 minecraft:polished_blackstone_bricks
fill ~17 ~4 ~-9 ~17 ~4 ~-3 minecraft:deepslate_tiles
