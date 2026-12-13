# Monumental underground hall: broad stepped foundation, continuous floor, masonry shell, ribs and a protected rail spine.
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_flood_gauge_hall"]}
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

# Monumental dry gauge basins flank the rail: lined channels contain no water at any stage.
fill ~-24 ~0 ~-12 ~-5 ~0 ~-8 minecraft:dark_prismarine
fill ~5 ~0 ~8 ~24 ~0 ~12 minecraft:dark_prismarine
fill ~-24 ~1 ~-12 ~-5 ~2 ~-12 minecraft:iron_bars
fill ~-24 ~1 ~-8 ~-5 ~2 ~-8 minecraft:iron_bars
fill ~5 ~1 ~8 ~24 ~2 ~8 minecraft:iron_bars
fill ~5 ~1 ~12 ~24 ~2 ~12 minecraft:iron_bars
# Graduated markers rise to different levels; each is built against a wall pier.
fill ~-25 ~1 ~-16 ~-25 ~7 ~-16 minecraft:tuff_bricks
setblock ~-25 ~8 ~-16 minecraft:calcite
fill ~25 ~1 ~-16 ~25 ~5 ~-16 minecraft:tuff_bricks
setblock ~25 ~6 ~-16 minecraft:cut_copper
fill ~-25 ~1 ~16 ~-25 ~4 ~16 minecraft:polished_blackstone_bricks
setblock ~-25 ~5 ~16 minecraft:oxidized_copper
fill ~25 ~1 ~16 ~25 ~7 ~16 minecraft:deepslate_bricks
setblock ~25 ~8 ~16 minecraft:lightning_rod[facing=up,waterlogged=false]
# Four valve plinths and levers: the pipes remain visibly dry and terminate in sealed copper caps.
fill ~-14 ~1 ~-10 ~-11 ~1 ~-7 minecraft:cut_copper
fill ~11 ~1 ~-10 ~14 ~1 ~-7 minecraft:cut_copper
fill ~-14 ~1 ~7 ~-11 ~1 ~10 minecraft:cut_copper
fill ~11 ~1 ~7 ~14 ~1 ~10 minecraft:cut_copper
setblock ~-12 ~2 ~-8 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~12 ~2 ~-8 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~-12 ~2 ~8 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~12 ~2 ~8 minecraft:lever[face=floor,facing=north,powered=false]
fill ~-2 ~1 ~13 ~2 ~1 ~15 minecraft:polished_blackstone_bricks
setblock ~0 ~2 ~14 minecraft:stone_button[face=floor,facing=north,powered=false]
# Visible pressure columns are vertical copper pipes grounded in the foundation.
fill ~-19 ~1 ~-6 ~-19 ~6 ~-6 minecraft:copper_block
fill ~19 ~1 ~6 ~19 ~6 ~6 minecraft:weathered_copper
setblock ~-19 ~7 ~-6 minecraft:lightning_rod[facing=up,waterlogged=false]
setblock ~19 ~7 ~6 minecraft:lightning_rod[facing=up,waterlogged=false]
# The gauge reader cabinet holds the water ledger and the four-valve maintenance order.
setblock ~-23 ~1 ~-16 minecraft:barrel[facing=up]
item replace block ~-23 ~1 ~-16 container.13 with minecraft:written_book[written_book_content={title:'Gauge Hall Log',author:'E. Vale',generation:0,pages:['The flood marks climb every night. The channels are dry; every lower valve has been sealed since closure. There is no source for the waterline.','The upper mark appeared first on the east wall, then on the west wall, then in my notebook. It is not a tide. It is a measurement being copied from a place that contains no water.','Open all four dry valves to equalise the old gauges, then use the recorder key. The reading will be zero. The sound below the floor will not stop.']}] 1
# Side lamps stand on full-block plinths; ceiling lights hang from full roof blocks.
setblock ~-20 ~0 ~14 minecraft:polished_deepslate
setblock ~-20 ~1 ~14 minecraft:soul_lantern[hanging=false]
setblock ~20 ~0 ~-14 minecraft:polished_deepslate
setblock ~20 ~1 ~-14 minecraft:soul_lantern[hanging=false]
setblock ~-12 ~10 ~-14 minecraft:lantern[hanging=true]
setblock ~12 ~10 ~14 minecraft:lantern[hanging=true]
