# START MARKER - THE SURVEY CASE
fill ~-2 ~-1 ~-2 ~2 ~-1 ~2 minecraft:coarse_dirt
setblock ~-2 ~0 ~-2 minecraft:stone_brick_wall
setblock ~2 ~0 ~-2 minecraft:stone_brick_wall
setblock ~-2 ~0 ~2 minecraft:stone_brick_wall
setblock ~2 ~0 ~2 minecraft:stone_brick_wall
# Add architectural details before creating the journal containers.
function quiet_trace:sites/details/origin
function quiet_trace:sites/details/refine_origin
function quiet_trace:sites/details/patina_origin
function quiet_trace:sites/details/extra_origin
setblock ~0 ~0 ~0 minecraft:barrel[facing=up]
function quiet_trace:sites/details/ultra_origin
item replace block ~0 ~0 ~0 container.13 with minecraft:written_book[written_book_content={title:'Field Note - Survey Point',author:'Mara Bell',generation:0,pages:['This case was left where the first survey line was drawn. Four people signed the register. A fifth mark appears in the margin, but there are only four names.','The first stone mark is east-southeast of this case, not due east. The map grid is skewed. Follow the same long diagonal bearing across the snowy ridges; three tall dark stone signal pillars stand in order, each farther out than the last.','At each stone, stop and listen. The sound should seem to come from farther along the line. When the stones end, look for the field cabin. The first proper building is below ground; its entrance is marked at the surface. Do not follow the old path on the map. Step on the small oak latch beside this case before leaving; then press the three low stone keys in order.']}] 1

# Professionally finished architectural detailing.
