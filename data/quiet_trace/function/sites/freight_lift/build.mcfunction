# SITE 18 — FREIGHT LIFT
# A deep industrial transfer hall with a working counterweight platform and accessible upper service gallery.
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_freight_lift"]}

# Wide, double-course foundation and full-block floor.
fill ~-25 ~-2 ~-18 ~29 ~-1 ~18 minecraft:cobbled_deepslate
fill ~-24 ~0 ~-17 ~28 ~0 ~17 minecraft:polished_deepslate
fill ~-24 ~1 ~-17 ~28 ~10 ~17 minecraft:deepslate_bricks hollow
fill ~-23 ~10 ~-16 ~27 ~10 ~16 minecraft:deepslate_tiles

# Structural columns and crossbeams around the transfer hall.
fill ~-20 ~1 ~-14 ~-20 ~9 ~-14 minecraft:dark_oak_log[axis=y]
fill ~-8 ~1 ~-14 ~-8 ~9 ~-14 minecraft:dark_oak_log[axis=y]
fill ~8 ~1 ~-14 ~8 ~9 ~-14 minecraft:dark_oak_log[axis=y]
fill ~27 ~1 ~-14 ~27 ~9 ~-14 minecraft:dark_oak_log[axis=y]
fill ~-20 ~9 ~-14 ~27 ~9 ~-14 minecraft:spruce_log[axis=x]
fill ~-20 ~9 ~14 ~27 ~9 ~14 minecraft:spruce_log[axis=x]
fill ~-20 ~9 ~-13 ~-20 ~9 ~13 minecraft:spruce_log[axis=z]
fill ~27 ~9 ~-13 ~27 ~9 ~13 minecraft:spruce_log[axis=z]
fill ~-8 ~9 ~-14 ~-8 ~9 ~14 minecraft:spruce_log[axis=z]
fill ~8 ~9 ~-14 ~8 ~9 ~14 minecraft:spruce_log[axis=z]

# Reinforced lift shaft occupies a side bay away from the centre railway line.
fill ~13 ~1 ~-13 ~23 ~22 ~-2 minecraft:deepslate_bricks hollow
fill ~14 ~0 ~-12 ~22 ~0 ~-3 minecraft:polished_deepslate
fill ~14 ~1 ~-12 ~14 ~21 ~-12 minecraft:polished_blackstone_bricks
fill ~22 ~1 ~-12 ~22 ~21 ~-12 minecraft:polished_blackstone_bricks
fill ~14 ~1 ~-3 ~14 ~21 ~-3 minecraft:polished_blackstone_bricks
fill ~22 ~1 ~-3 ~22 ~21 ~-3 minecraft:polished_blackstone_bricks
fill ~13 ~22 ~-13 ~23 ~22 ~-2 minecraft:deepslate_tiles

# Counterweight channel and visible cable runs.
fill ~24 ~1 ~-12 ~24 ~20 ~-12 minecraft:polished_blackstone_bricks
fill ~24 ~1 ~-3 ~24 ~20 ~-3 minecraft:polished_blackstone_bricks
fill ~24 ~20 ~-12 ~24 ~20 ~-3 minecraft:dark_oak_log[axis=z]
fill ~25 ~11 ~-11 ~25 ~18 ~-11 minecraft:iron_chain[axis=y]
fill ~25 ~6 ~-11 ~25 ~10 ~-11 minecraft:weathered_copper
setblock ~25 ~5 ~-11 minecraft:cut_copper
setblock ~25 ~4 ~-11 minecraft:cut_copper
setblock ~25 ~19 ~-11 minecraft:cut_copper

# Lower lift car: full floor and four guardrails. The call and arrival buttons move with the car.
fill ~15 ~1 ~-10 ~21 ~1 ~-5 minecraft:cut_copper
fill ~15 ~2 ~-10 ~15 ~3 ~-10 minecraft:iron_bars
fill ~21 ~2 ~-10 ~21 ~3 ~-10 minecraft:iron_bars
fill ~15 ~2 ~-5 ~15 ~3 ~-5 minecraft:iron_bars
fill ~21 ~2 ~-5 ~21 ~3 ~-5 minecraft:iron_bars
setblock ~18 ~2 ~-5 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~18 ~2 ~-6 minecraft:stone_button[face=floor,facing=north,powered=false]

# Accessible upper gallery and ladder. The ladder is fixed to a continuous full wall.
# Gallery support piers descend to the lower hall floor so the upper service deck is not cantilevered.
fill ~24 ~1 ~-13 ~24 ~14 ~-13 minecraft:dark_oak_log[axis=y]
fill ~24 ~1 ~-8 ~24 ~14 ~-8 minecraft:dark_oak_log[axis=y]
fill ~24 ~1 ~-2 ~24 ~14 ~-2 minecraft:dark_oak_log[axis=y]
fill ~26 ~1 ~-13 ~26 ~14 ~-13 minecraft:dark_oak_log[axis=y]
fill ~26 ~1 ~-2 ~26 ~14 ~-2 minecraft:dark_oak_log[axis=y]
fill ~24 ~15 ~-13 ~28 ~15 ~-2 minecraft:polished_andesite
fill ~28 ~1 ~-13 ~28 ~21 ~-2 minecraft:deepslate_bricks
fill ~27 ~1 ~-12 ~27 ~14 ~-3 minecraft:ladder[facing=west]
# Gallery support piers descend to the lower hall floor so the upper service deck is not cantilevered.
fill ~24 ~1 ~-13 ~24 ~14 ~-13 minecraft:dark_oak_log[axis=y]
fill ~24 ~1 ~-8 ~24 ~14 ~-8 minecraft:dark_oak_log[axis=y]
fill ~24 ~1 ~-2 ~24 ~14 ~-2 minecraft:dark_oak_log[axis=y]
fill ~26 ~1 ~-13 ~26 ~14 ~-13 minecraft:dark_oak_log[axis=y]
fill ~26 ~1 ~-2 ~26 ~14 ~-2 minecraft:dark_oak_log[axis=y]
fill ~24 ~15 ~-13 ~28 ~15 ~-2 minecraft:polished_andesite
fill ~24 ~19 ~-13 ~28 ~19 ~-13 minecraft:dark_oak_log[axis=x]
fill ~24 ~19 ~-2 ~28 ~19 ~-2 minecraft:dark_oak_log[axis=x]
fill ~24 ~19 ~-12 ~24 ~19 ~-3 minecraft:dark_oak_log[axis=z]
fill ~28 ~19 ~-12 ~28 ~19 ~-3 minecraft:dark_oak_log[axis=z]
fill ~24 ~20 ~-13 ~28 ~20 ~-2 minecraft:deepslate_tiles

# Upper landing bridge: after the car reaches the stop, the door opens into the service gallery.
fill ~22 ~15 ~-9 ~23 ~15 ~-7 minecraft:polished_andesite
fill ~22 ~16 ~-9 ~22 ~18 ~-7 minecraft:air
fill ~23 ~16 ~-9 ~23 ~18 ~-7 minecraft:air
setblock ~22 ~16 ~-8 minecraft:iron_door[facing=east,half=lower,hinge=left,open=false,powered=false]
setblock ~22 ~17 ~-8 minecraft:iron_door[facing=east,half=upper,hinge=left,open=false,powered=false]

# Upper brake control and a lit inspection counter; both are mounted above the walking deck.
setblock ~25 ~15 ~-8 minecraft:cut_copper
setblock ~25 ~16 ~-8 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~26 ~15 ~-5 minecraft:polished_blackstone_bricks
setblock ~26 ~16 ~-5 minecraft:lantern[hanging=false]

# Lower brake control and call key use separate full-block plinths.
fill ~-7 ~0 ~7 ~-3 ~0 ~11 minecraft:cut_copper
setblock ~-5 ~1 ~9 minecraft:lever[face=floor,facing=north,powered=false]
fill ~-2 ~0 ~7 ~2 ~0 ~11 minecraft:polished_blackstone_bricks
setblock ~0 ~1 ~9 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~-10 ~9 ~-9 minecraft:lantern[hanging=true]
setblock ~10 ~9 ~9 minecraft:lantern[hanging=true]

# Journal and a second logbook on the upper service gallery.
setblock ~-18 ~1 ~-13 minecraft:barrel[facing=up]
item replace block ~-18 ~1 ~-13 container.13 with minecraft:written_book[written_book_content={title:'Freight Lift Inspection',author:'Mara Bell',generation:0,pages:['The lift has two brake releases. One is on the lower control plinth. The second is on the upper service gallery. Release both before calling the car.','The counterweight moves when the platform is empty. Four cable drums turn. A fifth drum is fixed and has no cable attached. It still turns when the signal arrives from the other side.','Set the upper brake, set the lower brake, then press the call key. The car rises. The arrival key is on the platform. A second key returns the car to the lower hall. The logbook lists a destination that is not on the map.']}] 1
setblock ~26 ~15 ~-10 minecraft:polished_blackstone_bricks
setblock ~26 ~16 ~-10 minecraft:barrel[facing=up]
item replace block ~26 ~16 ~-10 container.13 with minecraft:written_book[written_book_content={title:'Upper Landing Record',author:'E. Vale',generation:0,pages:['The platform arrived with four of us aboard. The counterweight did not move. Its cable remained slack, yet the lift completed the rise.','The arrival record is dated tomorrow. It contains four signatures, but the last line has been scraped away from the paper itself.','We returned to the lower hall without taking the car down. The platform was already waiting below us when the door opened.']}] 1

# Main rail tube: fully supported floor, rails, side walls and continuous roof.
fill ~-48 ~0 ~-3 ~48 ~0 ~3 minecraft:polished_deepslate
fill ~-48 ~1 ~-2 ~48 ~3 ~2 minecraft:air
fill ~-48 ~1 ~-3 ~-19 ~4 ~-3 minecraft:deepslate_bricks
fill ~-48 ~1 ~3 ~-19 ~4 ~3 minecraft:deepslate_bricks
fill ~19 ~1 ~-3 ~48 ~4 ~-3 minecraft:deepslate_bricks
fill ~19 ~1 ~3 ~48 ~4 ~3 minecraft:deepslate_bricks
fill ~-48 ~4 ~-3 ~-19 ~4 ~3 minecraft:deepslate_tiles
fill ~19 ~4 ~-3 ~48 ~4 ~3 minecraft:deepslate_tiles
fill ~-48 ~1 ~0 ~17 ~1 ~0 minecraft:rail[shape=east_west]
fill ~19 ~1 ~0 ~48 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~-40 ~0 ~0 minecraft:redstone_block
setblock ~-40 ~1 ~0 minecraft:powered_rail[shape=east_west,powered=true,waterlogged=false]
setblock ~-32 ~0 ~0 minecraft:redstone_block
setblock ~-32 ~1 ~0 minecraft:powered_rail[shape=east_west,powered=true,waterlogged=false]
fill ~18 ~1 ~-2 ~18 ~3 ~2 minecraft:iron_bars
