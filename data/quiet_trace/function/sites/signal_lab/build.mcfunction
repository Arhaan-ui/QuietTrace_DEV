# SITE 19 — SIGNAL LABORATORY
# A deep receiver station where the surveyors discover that the Hollow returns their records before they write them.
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_signal_lab"]}

# Broad double foundation and full-block floor.
fill ~-24 ~-2 ~-18 ~24 ~-1 ~18 minecraft:cobbled_deepslate
fill ~-23 ~0 ~-17 ~23 ~0 ~17 minecraft:polished_deepslate
fill ~-23 ~1 ~-16 ~23 ~10 ~16 minecraft:deepslate_bricks hollow
fill ~-22 ~10 ~-15 ~22 ~10 ~15 minecraft:deepslate_tiles

# Main structural posts and roof ties.
fill ~-20 ~1 ~-13 ~-20 ~9 ~-13 minecraft:dark_oak_log[axis=y]
fill ~20 ~1 ~-13 ~20 ~9 ~-13 minecraft:dark_oak_log[axis=y]
fill ~-20 ~1 ~13 ~-20 ~9 ~13 minecraft:dark_oak_log[axis=y]
fill ~20 ~1 ~13 ~20 ~9 ~13 minecraft:dark_oak_log[axis=y]
fill ~-20 ~9 ~-13 ~20 ~9 ~-13 minecraft:spruce_log[axis=x]
fill ~-20 ~9 ~13 ~20 ~9 ~13 minecraft:spruce_log[axis=x]
fill ~-20 ~9 ~-12 ~-20 ~9 ~12 minecraft:spruce_log[axis=z]
fill ~20 ~9 ~-12 ~20 ~9 ~12 minecraft:spruce_log[axis=z]
fill ~-10 ~1 ~-13 ~-10 ~9 ~-13 minecraft:dark_oak_log[axis=y]
fill ~10 ~1 ~-13 ~10 ~9 ~-13 minecraft:dark_oak_log[axis=y]
fill ~-10 ~9 ~-13 ~10 ~9 ~-13 minecraft:spruce_log[axis=x]

# Signal booth: a glass-fronted recorder room with a physical index desk.
fill ~-20 ~1 ~-12 ~-12 ~6 ~-4 minecraft:deepslate_bricks hollow
fill ~-19 ~6 ~-11 ~-13 ~6 ~-5 minecraft:deepslate_tiles
fill ~-12 ~2 ~-10 ~-12 ~4 ~-6 minecraft:tinted_glass
setblock ~-16 ~1 ~-9 minecraft:cartography_table
setblock ~-15 ~1 ~-9 minecraft:lectern[facing=west,has_book=false]
setblock ~-18 ~1 ~-5 minecraft:barrel[facing=up]
item replace block ~-18 ~1 ~-5 container.13 with minecraft:written_book[written_book_content={title:'Signal Laboratory Record',author:'Ada Dyer',generation:0,pages:['The receiver has no aerial. The cable ends at the west wall, yet it records three pulses from beyond the eastern ridge. The first is short, the second held, the third long.','We searched for the source for eleven days. It is not another country or a second dimension marked on any chart. It arrives from a place with no world coordinates. The receiver calls it the Hollow, but the Hollow does not appear on any map.','Set the three keys in order: short, medium, long. Wait for each lamp to settle before the next key, then confirm the full sequence. The signal answers in the same hand as the original survey register.']}] 1

# Three control plinths and the confirmation pedestal. Every key has solid support below.
fill ~-11 ~0 ~7 ~-5 ~0 ~11 minecraft:polished_blackstone_bricks
fill ~-3 ~0 ~7 ~3 ~0 ~11 minecraft:cut_copper
fill ~5 ~0 ~7 ~11 ~0 ~11 minecraft:polished_blackstone_bricks
setblock ~-8 ~1 ~9 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~0 ~1 ~9 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~8 ~1 ~9 minecraft:stone_button[face=floor,facing=north,powered=false]
fill ~-9 ~2 ~6 ~-7 ~2 ~6 minecraft:polished_andesite
fill ~-1 ~2 ~6 ~1 ~2 ~6 minecraft:polished_andesite
fill ~7 ~2 ~6 ~9 ~2 ~6 minecraft:polished_andesite
setblock ~-8 ~3 ~6 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~0 ~3 ~6 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~8 ~3 ~6 minecraft:oxidized_copper_bulb[lit=false,powered=false]
fill ~-2 ~0 ~12 ~2 ~0 ~14 minecraft:cut_copper
setblock ~0 ~1 ~13 minecraft:stone_button[face=floor,facing=north,powered=false]

# Echo booth: the receiver, amethyst column and sculk instrument sit in a sealed, supported side chamber.
fill ~11 ~1 ~-12 ~20 ~7 ~-4 minecraft:deepslate_bricks hollow
fill ~12 ~7 ~-11 ~19 ~7 ~-5 minecraft:deepslate_tiles
fill ~11 ~2 ~-10 ~11 ~4 ~-6 minecraft:tinted_glass
setblock ~14 ~1 ~-8 minecraft:amethyst_block
setblock ~15 ~1 ~-8 minecraft:sculk_sensor[sculk_sensor_phase=inactive,power=0,waterlogged=false]
setblock ~16 ~1 ~-8 minecraft:amethyst_block
setblock ~17 ~1 ~-8 minecraft:note_block[instrument=basedrum,note=4,powered=false]

# Roof-mounted lanterns are attached directly to a full beam.
setblock ~-17 ~9 ~0 minecraft:lantern[hanging=true]
setblock ~17 ~9 ~0 minecraft:lantern[hanging=true]

# Journal locker and a sealed reference drawer.
setblock ~-18 ~1 ~13 minecraft:barrel[facing=up]
item replace block ~-18 ~1 ~13 container.13 with minecraft:written_book[written_book_content={title:'Receiver Calibration',author:'Mara Bell',generation:0,pages:['The first pulse came from the tower. The second arrived from Line Zero. The third was heard at the empty platform. All three were recorded before we sent them.','The receiver has learned the four names on our survey list. It repeats them in order. After the fourth name there is a pause. The fifth pulse is not a name; it is the sound of the map folding from its far edge.','The signal is not a message from a person. It is a return from a place that the atlas cannot contain. The route beyond this room is still underground.']}] 1

# Main line: supported floor, rail, continuous walls and a complete lintelled roof.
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
