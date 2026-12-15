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
item replace block ~0 ~0 ~0 container.13 with minecraft:written_book[written_book_content={title:'Field Note - Survey Point',author:'Mara Bell',generation:0,pages:['We left this case where we drew the first survey line. Four people signed the book. A fifth mark sits in the margin. There are only four names.','The first stone is east-southeast of this case. It is not due east. The lines on the map run at an angle. Keep that angle across the snowy ridges. Look for three tall, dark stone pillars, one beyond the next.','At each stone, stop and listen. The sound should seem to come from farther along the line. When the stones end, look for the field cabin. The first building is underground. Look for its marked entrance above. Do not follow the old path on the map. Step on the small oak latch beside this case before you leave. Then press the three low stone keys in order.']}] 1

# Professionally finished architectural detailing.
