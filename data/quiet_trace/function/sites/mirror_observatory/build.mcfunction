# SURFACE STRUCTURE FOUNDATION — six-block-deep full-block platform fills natural 1–2 block terrain changes without floating sections.
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_mirror_observatory"]}
fill ~-36 ~-6 ~-24 ~36 ~-1 ~24 minecraft:cobbled_deepslate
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

# Circular terrace is built as concentric full-block rings with a broad supported platform.
fill ~-28 ~-2 ~-22 ~28 ~-1 ~22 minecraft:cobbled_deepslate
fill ~-26 ~0 ~-20 ~26 ~0 ~20 minecraft:polished_andesite
fill ~-24 ~0 ~-18 ~24 ~0 ~18 minecraft:polished_deepslate
fill ~-22 ~0 ~-16 ~22 ~0 ~16 minecraft:polished_andesite
# Eight radial pillars stand on the terrace and hold a continuous open-air rim beam.
fill ~-20 ~1 ~-14 ~-20 ~9 ~-14 minecraft:polished_blackstone_bricks
fill ~20 ~1 ~-14 ~20 ~9 ~-14 minecraft:polished_blackstone_bricks
fill ~-20 ~1 ~14 ~-20 ~9 ~14 minecraft:polished_blackstone_bricks
fill ~20 ~1 ~14 ~20 ~9 ~14 minecraft:polished_blackstone_bricks
fill ~-20 ~9 ~-14 ~20 ~9 ~-14 minecraft:dark_oak_log[axis=x]
fill ~-20 ~9 ~14 ~20 ~9 ~14 minecraft:dark_oak_log[axis=x]
fill ~-20 ~9 ~-13 ~-20 ~9 ~13 minecraft:spruce_log[axis=z]
fill ~20 ~9 ~-13 ~20 ~9 ~13 minecraft:spruce_log[axis=z]
# Three mirror frames: each glass panel is held in a complete frame and has a floor plinth.
fill ~-24 ~1 ~-14 ~-24 ~8 ~-8 minecraft:cut_copper
fill ~-23 ~2 ~-13 ~-23 ~7 ~-9 minecraft:tinted_glass
fill ~-25 ~1 ~-14 ~-23 ~1 ~-8 minecraft:polished_blackstone_bricks
fill ~24 ~1 ~-14 ~24 ~8 ~-8 minecraft:cut_copper
fill ~23 ~2 ~-13 ~23 ~7 ~-9 minecraft:tinted_glass
fill ~23 ~1 ~-14 ~25 ~1 ~-8 minecraft:polished_blackstone_bricks
fill ~-3 ~1 ~16 ~3 ~8 ~16 minecraft:cut_copper
fill ~-2 ~2 ~15 ~2 ~7 ~15 minecraft:tinted_glass
fill ~-3 ~1 ~15 ~3 ~1 ~17 minecraft:polished_blackstone_bricks
# Three independent adjustment levers sit on their own full-block plinths.
fill ~-22 ~0 ~-10 ~-18 ~0 ~-6 minecraft:cut_copper
fill ~18 ~0 ~-10 ~22 ~0 ~-6 minecraft:cut_copper
fill ~-2 ~0 ~16 ~2 ~0 ~20 minecraft:cut_copper
setblock ~-20 ~1 ~-8 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~20 ~1 ~-8 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~0 ~1 ~16 minecraft:lever[face=floor,facing=north,powered=false]
# Confirmation console and map table are outside the central rail passage.
fill ~-3 ~0 ~-14 ~3 ~0 ~-10 minecraft:polished_blackstone_bricks
setblock ~0 ~1 ~-12 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~-2 ~1 ~-8 minecraft:cartography_table
setblock ~2 ~1 ~-8 minecraft:lectern[facing=west,has_book=false]
setblock ~0 ~1 ~-6 minecraft:barrel[facing=up]
item replace block ~0 ~1 ~-6 container.12 with minecraft:spyglass 1
item replace block ~0 ~1 ~-6 container.13 with minecraft:written_book[written_book_content={title:'Observatory Alignment Notes',author:'Ilyan Rook',generation:0,pages:['The three mirrors were installed to compare the ridge with the map. Their reflections do not match the landscape. One shows the beacon. One shows a coastline. The third shows the observer standing behind the glass.','The third mirror is always a little late. It turns after the lever is released, as if someone on the other side is still making the adjustment. No one stands at the panel when it moves.','Align all three mirrors, then confirm the reading. The route to the Last Survey Gate will open. The mirror does not reflect another person; it reflects the record of the person who has not arrived.']}] 1
# Telescope mast: the spyglass remains a real inventory item in the console; a lightning rod forms the supported exterior sighting post.
fill ~-12 ~0 ~10 ~-10 ~0 ~12 minecraft:polished_blackstone_bricks
setblock ~-11 ~1 ~11 minecraft:lightning_rod[facing=up,waterlogged=false]
# Hanging lamps are placed beside, not on top of, the four corner pillars; the beam above supports each lantern.
setblock ~-19 ~8 ~-14 minecraft:lantern[hanging=true]
setblock ~19 ~8 ~14 minecraft:lantern[hanging=true]
