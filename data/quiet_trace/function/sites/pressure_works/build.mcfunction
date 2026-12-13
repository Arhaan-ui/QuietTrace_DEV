# SITE 14 — PRESSURE WORKS. The plant is dry; pressure is carried as a vibration, not water.
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_pressure_works"]}
# Continuous foundation and floor; shell and roof stay inside the footing.
fill ~-19 ~-2 ~-15 ~19 ~-1 ~15 minecraft:cobbled_deepslate
fill ~-18 ~0 ~-14 ~18 ~0 ~14 minecraft:polished_deepslate
fill ~-18 ~1 ~-14 ~18 ~7 ~14 minecraft:deepslate_bricks hollow
fill ~-17 ~7 ~-13 ~17 ~7 ~13 minecraft:deepslate_tiles
# Heavy buttresses and timber ties carry the ceiling.
fill ~-16 ~1 ~-12 ~-16 ~6 ~-12 minecraft:polished_blackstone_bricks
fill ~16 ~1 ~-12 ~16 ~6 ~-12 minecraft:polished_blackstone_bricks
fill ~-16 ~1 ~12 ~-16 ~6 ~12 minecraft:polished_blackstone_bricks
fill ~16 ~1 ~12 ~16 ~6 ~12 minecraft:polished_blackstone_bricks
fill ~-16 ~6 ~-12 ~16 ~6 ~-12 minecraft:dark_oak_log[axis=x]
fill ~-16 ~6 ~12 ~16 ~6 ~12 minecraft:dark_oak_log[axis=x]
fill ~-16 ~6 ~-11 ~-16 ~6 ~11 minecraft:spruce_log[axis=z]
fill ~16 ~6 ~-11 ~16 ~6 ~11 minecraft:spruce_log[axis=z]
# Weathered maintenance scars are irregular and limited to the wall shell.
fill ~-18 ~1 ~-10 ~-18 ~2 ~-7 minecraft:mossy_stone_bricks
fill ~18 ~2 ~7 ~18 ~4 ~10 minecraft:cracked_deepslate_bricks
fill ~-5 ~1 ~-14 ~-2 ~2 ~-14 minecraft:cracked_deepslate_bricks
fill ~8 ~1 ~14 ~11 ~2 ~14 minecraft:mossy_stone_bricks
# Dry inspection channels and copper pipes are fully supported by the floor and piers.
fill ~-12 ~0 ~-8 ~12 ~0 ~-6 minecraft:cut_copper
fill ~-12 ~0 ~6 ~12 ~0 ~8 minecraft:cut_copper
fill ~-12 ~1 ~-8 ~12 ~1 ~-8 minecraft:copper_block
fill ~-12 ~1 ~8 ~12 ~1 ~8 minecraft:weathered_copper
fill ~-10 ~2 ~-8 ~10 ~2 ~-8 minecraft:iron_bars
fill ~-10 ~2 ~8 ~10 ~2 ~8 minecraft:iron_bars
# Main pressure drum on a three-course stone plinth.
fill ~-4 ~0 ~-11 ~4 ~0 ~-5 minecraft:polished_blackstone_bricks
fill ~-3 ~1 ~-10 ~3 ~3 ~-6 minecraft:copper_block hollow
fill ~-2 ~2 ~-9 ~2 ~2 ~-7 minecraft:oxidized_copper
setblock ~0 ~4 ~-8 minecraft:lightning_rod[facing=up,waterlogged=false]
setblock ~-5 ~1 ~-8 minecraft:cauldron
setblock ~5 ~1 ~-8 minecraft:cauldron
# The centre line remains clear through the machinery hall.
fill ~-18 ~1 ~0 ~18 ~1 ~0 minecraft:rail[shape=east_west]
fill ~-18 ~0 ~0 ~18 ~0 ~0 minecraft:polished_deepslate
# Four valve stations: the floor levers sit on solid copper pedestals.
fill ~-10 ~1 ~-7 ~-8 ~2 ~-5 minecraft:cut_copper
fill ~8 ~1 ~-7 ~10 ~2 ~-5 minecraft:cut_copper
fill ~-10 ~1 ~5 ~-8 ~2 ~7 minecraft:cut_copper
fill ~8 ~1 ~5 ~10 ~2 ~7 minecraft:cut_copper
setblock ~-9 ~3 ~-6 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~9 ~3 ~-6 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~-9 ~3 ~6 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~9 ~3 ~6 minecraft:lever[face=floor,facing=north,powered=false]
# Four lamps are directly supported on the wall ledges.
setblock ~-14 ~1 ~-11 minecraft:polished_blackstone_bricks
setblock ~14 ~1 ~-11 minecraft:polished_blackstone_bricks
setblock ~-14 ~1 ~11 minecraft:polished_blackstone_bricks
setblock ~14 ~1 ~11 minecraft:polished_blackstone_bricks
setblock ~-14 ~2 ~-11 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~14 ~2 ~-11 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~-14 ~2 ~11 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~14 ~2 ~11 minecraft:oxidized_copper_bulb[lit=false,powered=false]
# Recorder key and journal cabinet.
setblock ~0 ~1 ~4 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~-14 ~1 ~-10 minecraft:barrel[facing=up]
item replace block ~-14 ~1 ~-10 container.13 with minecraft:written_book[written_book_content={title:'Pressure Works Log',author:'E. Vale',generation:0,pages:['The pipework is dry. The pressure gauge rises anyway, always to the fifth mark. The first four needles settle when their valves are opened. The fifth has no valve.','The old map says the Hollow is east of the cut, beyond the place where the survey grid stops. We walked that bearing for two days and found only the same ridge. The receiver still records an arrival from there.','Open the four valves, then press the recorder key. Do not try to open the fifth gauge. It has no glass, but something taps from behind it. The Copy Vault holds the duplicate charts.']}] 1
# East-west service rail exits. Each track has continuous ballast, side walls and a roof.
# Carve the rail passage interior before laying its floor, lining and roof.
fill ~-48 ~1 ~-2 ~-19 ~3 ~2 minecraft:air
fill ~19 ~1 ~-2 ~48 ~3 ~2 minecraft:air
fill ~-48 ~0 ~-3 ~-19 ~0 ~3 minecraft:polished_deepslate
fill ~19 ~0 ~-3 ~48 ~0 ~3 minecraft:polished_deepslate
fill ~-48 ~1 ~0 ~-19 ~1 ~0 minecraft:rail[shape=east_west]
fill ~19 ~1 ~0 ~48 ~1 ~0 minecraft:rail[shape=east_west]
fill ~-48 ~1 ~-3 ~-19 ~4 ~-3 minecraft:deepslate_bricks
fill ~-48 ~1 ~3 ~-19 ~4 ~3 minecraft:deepslate_bricks
fill ~19 ~1 ~-3 ~48 ~4 ~-3 minecraft:deepslate_bricks
fill ~19 ~1 ~3 ~48 ~4 ~3 minecraft:deepslate_bricks
fill ~-48 ~4 ~-3 ~-19 ~4 ~3 minecraft:deepslate_tiles
fill ~19 ~4 ~-3 ~48 ~4 ~3 minecraft:deepslate_tiles
# Open the wall mouths into the two service passages.
fill ~-18 ~1 ~-2 ~-18 ~4 ~2 minecraft:air
fill ~18 ~1 ~-2 ~18 ~4 ~2 minecraft:air
# Stone lintels close the top of both portal openings and meet the tunnel roofs.
fill ~-18 ~4 ~-3 ~-18 ~4 ~3 minecraft:deepslate_tiles
fill ~18 ~4 ~-3 ~18 ~4 ~3 minecraft:deepslate_tiles
setblock ~-18 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~18 ~1 ~0 minecraft:rail[shape=east_west]
# Pressure-locked exit gate spans the rail headroom and is anchored between the tunnel walls.
fill ~18 ~1 ~-2 ~18 ~3 ~2 minecraft:iron_bars[north=true,east=false,south=true,west=false,waterlogged=false]
# Two hanging work lights have chain runs up to the ceiling beam.
setblock ~-6 ~6 ~-10 minecraft:iron_chain[axis=y]
setblock ~-6 ~5 ~-10 minecraft:lantern[hanging=true]
setblock ~6 ~6 ~10 minecraft:iron_chain[axis=y]
setblock ~6 ~5 ~10 minecraft:lantern[hanging=true]
