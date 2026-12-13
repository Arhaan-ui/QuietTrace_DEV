# FIELD CAMP — opening location. Ground-level footprint; no broad floating dock.
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_field_camp"]}
# A compact, terrain-hugging worksite. Foundation only beneath occupied footprint.
fill ~-9 ~-1 ~-8 ~9 ~-1 ~8 minecraft:cobbled_deepslate
fill ~-8 ~0 ~-7 ~8 ~0 ~7 minecraft:coarse_dirt
# Timber shelter, open on its south face. Keep the interior clear: no fabric volume or hidden wall fill.
fill ~-6 ~1 ~-5 ~1 ~4 ~5 minecraft:air
fill ~-6 ~1 ~-5 ~1 ~1 ~-5 minecraft:spruce_planks
fill ~-6 ~1 ~5 ~1 ~1 ~5 minecraft:spruce_planks
fill ~-6 ~1 ~-5 ~-6 ~4 ~5 minecraft:spruce_planks
fill ~1 ~1 ~-5 ~1 ~4 ~5 minecraft:spruce_planks
# Support posts and a continuous solid-plank roof; all roof blocks rest directly on the frame.
fill ~-7 ~1 ~-6 ~-7 ~5 ~6 minecraft:stripped_spruce_log
fill ~2 ~1 ~-6 ~2 ~5 ~6 minecraft:stripped_spruce_log
fill ~-7 ~5 ~-6 ~2 ~5 ~6 minecraft:spruce_planks
# A small covered map table, placed on the floor rather than inside it.
setblock ~-3 ~1 ~-1 minecraft:cartography_table
setblock ~-2 ~1 ~-1 minecraft:barrel[facing=up]
setblock ~-2 ~2 ~-1 minecraft:lantern[hanging=false]
setblock ~0 ~1 ~2 minecraft:lectern[facing=west,has_book=false]
setblock ~-5 ~1 ~2 minecraft:barrel[facing=up]
# Bedroll and supplies.
setblock ~-4 ~1 ~4 minecraft:gray_carpet
setblock ~-3 ~1 ~4 minecraft:gray_carpet
setblock ~-2 ~1 ~4 minecraft:gray_carpet
setblock ~-5 ~1 ~-3 minecraft:crafting_table
setblock ~-4 ~1 ~-3 minecraft:composter
# Fire circle with a safe, full-block hearth and a small perimeter.
fill ~4 ~-1 ~-3 ~7 ~-1 ~0 minecraft:stone_bricks
setblock ~5 ~0 ~-2 minecraft:campfire[lit=true,signal_fire=false,waterlogged=false]
setblock ~4 ~0 ~-3 minecraft:stone_brick_wall
setblock ~6 ~0 ~-3 minecraft:stone_brick_wall
setblock ~4 ~0 ~0 minecraft:stone_brick_wall
setblock ~6 ~0 ~0 minecraft:stone_brick_wall
# Short approach stones sit on the ground; no unsupported decorative blocks.
setblock ~0 ~0 ~8 minecraft:mossy_cobblestone
setblock ~0 ~0 ~9 minecraft:gravel
setblock ~0 ~0 ~10 minecraft:mossy_cobblestone
# Supply note at the camp; the separate survey case remains at the origin marker.
setblock ~5 ~1 ~3 minecraft:barrel[facing=up]
item replace block ~5 ~1 ~3 container.13 with minecraft:written_book[written_book_content={title:'Camp Inventory',author:'Mara Bell',generation:0,pages:['Four bedrolls. Four cups. Four names on the board. The fifth place is not a bedroll, and nobody is to write a name there.','The first recording case is beside the shelter. The line begins at the camp, but the first proper building is not above ground. Look for the tall stone signal pillars along the east-southeast bearing. The compass line is skewed; follow the markers, not due east.']}] 1
