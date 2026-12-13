# Monumental underground hall: broad stepped foundation, continuous floor, masonry shell, ribs and a protected rail spine.
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_last_underground_terminus"]}
fill ~-30 ~-3 ~-22 ~30 ~-1 ~22 minecraft:cobbled_deepslate
fill ~-29 ~0 ~-21 ~29 ~0 ~21 minecraft:polished_deepslate
fill ~-28 ~1 ~-20 ~28 ~11 ~20 minecraft:deepslate_bricks hollow
fill ~-28 ~11 ~-20 ~28 ~11 ~20 minecraft:deepslate_tiles
# Full-height piers and roof ties carry the long ceiling; no slab spans are used as roof structure.
fill ~-24 ~1 ~-16 ~-24 ~10 ~-16 minecraft:dark_oak_log[axis=y]
fill ~24 ~1 ~-16 ~24 ~10 ~-16 minecraft:dark_oak_log[axis=y]
fill ~-24 ~1 ~16 ~-24 ~10 ~16 minecraft:dark_oak_log[axis=y]
fill ~24 ~1 ~16 ~24 ~10 ~16 minecraft:dark_oak_log[axis=y]
fill ~-24 ~10 ~-16 ~24 ~10 ~-16 minecraft:spruce_log[axis=x]
fill ~-24 ~10 ~16 ~24 ~10 ~16 minecraft:spruce_log[axis=x]
fill ~-24 ~10 ~-15 ~-24 ~10 ~15 minecraft:spruce_log[axis=z]
fill ~24 ~10 ~-15 ~24 ~10 ~15 minecraft:spruce_log[axis=z]
# Intermediate structural ribs rest directly on the foundation and meet the roof beams.
fill ~-12 ~1 ~-16 ~-12 ~10 ~-16 minecraft:polished_blackstone_bricks
fill ~12 ~1 ~-16 ~12 ~10 ~-16 minecraft:polished_blackstone_bricks
fill ~-12 ~1 ~16 ~-12 ~10 ~16 minecraft:polished_blackstone_bricks
fill ~12 ~1 ~16 ~12 ~10 ~16 minecraft:polished_blackstone_bricks
fill ~-12 ~10 ~-16 ~12 ~10 ~-16 minecraft:dark_oak_log[axis=x]
fill ~-12 ~10 ~16 ~12 ~10 ~16 minecraft:dark_oak_log[axis=x]
# Irregular repaired wall sections are inset into the shell rather than pasted over open floor.
fill ~-28 ~1 ~-13 ~-28 ~3 ~-10 minecraft:cracked_deepslate_bricks
fill ~28 ~2 ~9 ~28 ~4 ~12 minecraft:mossy_stone_bricks
fill ~-8 ~1 ~-20 ~-5 ~2 ~-20 minecraft:cracked_deepslate_bricks
fill ~8 ~1 ~20 ~11 ~2 ~20 minecraft:mossy_stone_bricks
# The central rail tube has full ballast, supported track, clear headroom and closed roof/wall courses.
fill ~-48 ~1 ~-2 ~48 ~3 ~2 minecraft:air
fill ~-48 ~0 ~-3 ~48 ~0 ~3 minecraft:polished_deepslate
fill ~-48 ~1 ~-3 ~-29 ~4 ~-3 minecraft:deepslate_bricks
fill ~-48 ~1 ~3 ~-29 ~4 ~3 minecraft:deepslate_bricks
fill ~29 ~1 ~-3 ~48 ~4 ~-3 minecraft:deepslate_bricks
fill ~29 ~1 ~3 ~48 ~4 ~3 minecraft:deepslate_bricks
fill ~-48 ~4 ~-3 ~-29 ~4 ~3 minecraft:deepslate_tiles
fill ~29 ~4 ~-3 ~48 ~4 ~3 minecraft:deepslate_tiles
fill ~-48 ~1 ~0 ~48 ~1 ~0 minecraft:rail[shape=east_west]
# The east exit gate replaces the rail itself and is later removed by the site's physical interaction.
fill ~18 ~1 ~-2 ~18 ~3 ~2 minecraft:iron_bars
# Anchored east route gate: side piers and lintel support the iron bars; the floor supports the bottom course.
fill ~18 ~1 ~-3 ~18 ~4 ~-3 minecraft:polished_blackstone_bricks
fill ~18 ~1 ~3 ~18 ~4 ~3 minecraft:polished_blackstone_bricks
fill ~18 ~4 ~-3 ~18 ~4 ~3 minecraft:deepslate_tiles
# Powered blocks are installed only under the designated rail boosters.
setblock ~-8 ~0 ~0 minecraft:redstone_block
setblock ~-8 ~1 ~0 minecraft:powered_rail[shape=east_west,powered=true]
setblock ~8 ~0 ~0 minecraft:redstone_block
setblock ~8 ~1 ~0 minecraft:powered_rail[shape=east_west,powered=true]
# Roof-mounted lamps are supported by the continuous roof cap; they sit outside the cart envelope.
setblock ~-20 ~10 ~-14 minecraft:lantern[hanging=true]
setblock ~20 ~10 ~14 minecraft:lantern[hanging=true]

# A monumental departure hall rises beneath the access shaft. The four piers correspond to the four names.
fill ~-22 ~1 ~-15 ~-22 ~10 ~-15 minecraft:dark_oak_log[axis=y]
fill ~22 ~1 ~-15 ~22 ~10 ~-15 minecraft:dark_oak_log[axis=y]
fill ~-22 ~1 ~15 ~-22 ~10 ~15 minecraft:dark_oak_log[axis=y]
fill ~22 ~1 ~15 ~22 ~10 ~15 minecraft:dark_oak_log[axis=y]
fill ~-22 ~10 ~-15 ~22 ~10 ~-15 minecraft:spruce_log[axis=x]
fill ~-22 ~10 ~15 ~22 ~10 ~15 minecraft:spruce_log[axis=x]
fill ~-22 ~10 ~-14 ~-22 ~10 ~14 minecraft:spruce_log[axis=z]
fill ~22 ~10 ~-14 ~22 ~10 ~14 minecraft:spruce_log[axis=z]
# Departure consoles and their brass indicator plinths.
fill ~-15 ~1 ~-11 ~-12 ~1 ~-8 minecraft:cut_copper
fill ~12 ~1 ~-11 ~15 ~1 ~-8 minecraft:cut_copper
fill ~-15 ~1 ~8 ~-12 ~1 ~11 minecraft:cut_copper
fill ~12 ~1 ~8 ~15 ~1 ~11 minecraft:cut_copper
setblock ~-13 ~2 ~-9 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~13 ~2 ~-9 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~-13 ~2 ~9 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~13 ~2 ~9 minecraft:lever[face=floor,facing=north,powered=false]
fill ~-2 ~1 ~13 ~2 ~1 ~15 minecraft:polished_blackstone_bricks
setblock ~0 ~2 ~14 minecraft:stone_button[face=floor,facing=north,powered=false]
# Vertical return shaft: a full-block lined 5x5 passage with a continuous backed ladder.
fill ~9 ~1 ~-21 ~15 ~30 ~-15 minecraft:air
fill ~8 ~1 ~-22 ~8 ~30 ~-14 minecraft:deepslate_bricks
fill ~16 ~1 ~-22 ~16 ~30 ~-14 minecraft:deepslate_bricks
fill ~9 ~1 ~-22 ~15 ~30 ~-22 minecraft:deepslate_bricks
fill ~9 ~1 ~-14 ~15 ~30 ~-14 minecraft:deepslate_bricks
fill ~11 ~1 ~-19 ~11 ~29 ~-19 minecraft:deepslate_bricks
fill ~11 ~1 ~-18 ~11 ~28 ~-18 minecraft:ladder[facing=south]
fill ~11 ~29 ~-19 ~13 ~29 ~-17 minecraft:polished_deepslate
setblock ~12 ~30 ~-18 minecraft:iron_trapdoor[facing=north,half=bottom,open=false,powered=false,waterlogged=false]
# Above-ground return marker: a tall deepslate mast rises from the north shaft wall, leaving the hatch unobstructed.
fill ~12 ~31 ~-14 ~12 ~38 ~-14 minecraft:deepslate_bricks
setblock ~12 ~34 ~-14 minecraft:oxidized_copper
setblock ~12 ~38 ~-14 minecraft:polished_blackstone_bricks
setblock ~12 ~39 ~-14 minecraft:lightning_rod[facing=up,waterlogged=false]
# The shaft's lower guard rail and hatch rim are full blocks; no loose trapdoor is suspended in air.
fill ~8 ~1 ~-14 ~16 ~1 ~-14 minecraft:polished_blackstone_bricks
fill ~8 ~1 ~-22 ~16 ~1 ~-22 minecraft:polished_blackstone_bricks
# Journal explains why the last underground record points upward.
setblock ~-23 ~1 ~-16 minecraft:barrel[facing=up]
item replace block ~-23 ~1 ~-16 container.13 with minecraft:written_book[written_book_content={title:'Last Underground Timetable',author:'Ilyan Rook',generation:0,pages:['The underground register ends here. The timetable does not. Its final station has no name and no surface coordinate, but the return shaft has been built to a mark the compass refuses to show.','Four departure levers correspond to the four surveyors. The empty fifth line is not a fifth passenger. It is an address: a place that appears only when the four marks are aligned.','Set all four departure positions, then press the departure key. The upper hatch is already unlocked. The marker above it is not a destination; it is a direction.']}] 1
setblock ~-12 ~10 ~-14 minecraft:lantern[hanging=true]
setblock ~12 ~10 ~14 minecraft:lantern[hanging=true]
