# SITE 02 - THE FOUR MARKS
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_cairn"]}
fill ~-4 ~-1 ~-4 ~4 ~-1 ~4 minecraft:coarse_dirt
fill ~-2 ~0 ~-2 ~2 ~0 ~2 minecraft:stone_bricks
fill ~-1 ~1 ~-1 ~1 ~2 ~1 minecraft:mossy_cobblestone
setblock ~0 ~3 ~0 minecraft:chiseled_stone_bricks
setblock ~0 ~4 ~0 minecraft:stone_brick_wall
setblock ~0 ~4 ~0 minecraft:polished_blackstone_bricks
setblock ~0 ~5 ~0 minecraft:lantern[hanging=false]
setblock ~-3 ~0 ~-3 minecraft:polished_andesite
setblock ~3 ~0 ~-3 minecraft:polished_andesite
setblock ~-3 ~0 ~3 minecraft:polished_andesite
setblock ~3 ~0 ~3 minecraft:polished_andesite
setblock ~2 ~0 ~0 minecraft:gravel
# Add architectural details before creating the journal containers.
function quiet_trace:sites/details/cairn
function quiet_trace:sites/details/refine_cairn
function quiet_trace:sites/details/patina_cairn
function quiet_trace:sites/details/extra_cairn
setblock ~0 ~0 ~-3 minecraft:polished_deepslate
setblock ~0 ~1 ~-3 minecraft:barrel[facing=south]
function quiet_trace:sites/details/ultra_cairn
function quiet_trace:sites/details/interaction_cairn
item replace block ~0 ~1 ~-3 container.13 with minecraft:written_book[written_book_content={title:'Four Marks Stone Count',author:'Mara Bell',generation:0,pages:['Four stones make the outer ring. A dark stone sits in the middle. I moved it away. When I returned, it was back. There are five sets of tracks around the ring, but only four of us were here.','The same mark was in my notes before we found this place. I checked the paper twice. The ink is old. The date is two days ahead of today.']}] 1
setblock ~-2 ~1 ~-2 minecraft:barrel[facing=up]
item replace block ~-2 ~1 ~-2 container.13 with minecraft:written_book[written_book_content={title:'The Folded Map',author:'Ilyan Rook',generation:0,pages:['North Cut Halt lies eastward along the survey line, a little south of this ring. East is positive X. South is positive Z. The four marks describe the bearing better than the copied numbers.','The old path bends around low ground, but the direction is straight. Do not trust the dates or distances in these notes. Compare the marks with the land itself. Four low keys sit at the four points of this ring. Touch all four once; the centre is not a fifth point.']}] 1

# Professionally finished architectural detailing.
