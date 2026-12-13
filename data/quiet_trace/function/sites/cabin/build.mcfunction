# SITE 01 — FIELD CABIN. Single full-height ground floor; no cramped loft or floating deck.
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_cabin"]}
# Continuous buried foundation, including the small porch.
fill ~-11 ~-2 ~-11 ~11 ~-1 ~11 minecraft:cobbled_deepslate
fill ~-10 ~0 ~-8 ~10 ~0 ~8 minecraft:spruce_planks
fill ~-4 ~0 ~9 ~4 ~0 ~11 minecraft:spruce_planks
# Main shell: 5 clear blocks inside, no duplicate hollow-shell floor.
fill ~-10 ~1 ~-8 ~10 ~6 ~8 minecraft:air
fill ~-10 ~1 ~-8 ~10 ~5 ~-8 minecraft:spruce_planks
fill ~-10 ~1 ~8 ~10 ~5 ~8 minecraft:spruce_planks
fill ~-10 ~1 ~-7 ~-10 ~5 ~7 minecraft:spruce_planks
fill ~10 ~1 ~-7 ~10 ~5 ~7 minecraft:spruce_planks
# Four structural corner posts and intermediate beams.
fill ~-10 ~1 ~-8 ~-10 ~6 ~-8 minecraft:stripped_spruce_log
fill ~10 ~1 ~-8 ~10 ~6 ~-8 minecraft:stripped_spruce_log
fill ~-10 ~1 ~8 ~-10 ~6 ~8 minecraft:stripped_spruce_log
fill ~10 ~1 ~8 ~10 ~6 ~8 minecraft:stripped_spruce_log
fill ~-9 ~6 ~-8 ~9 ~6 ~-8 minecraft:spruce_log[axis=x]
fill ~-9 ~6 ~8 ~9 ~6 ~8 minecraft:spruce_log[axis=x]
# Two-block-high windows are framed by the wall; panes are attached within the openings.
fill ~-6 ~2 ~-8 ~-4 ~4 ~-8 minecraft:air
fill ~4 ~2 ~-8 ~6 ~4 ~-8 minecraft:air
fill ~-6 ~2 ~8 ~-4 ~4 ~8 minecraft:air
fill ~4 ~2 ~8 ~6 ~4 ~8 minecraft:air
fill ~-6 ~2 ~-8 ~-4 ~4 ~-8 minecraft:glass_pane
fill ~4 ~2 ~-8 ~6 ~4 ~-8 minecraft:glass_pane
fill ~-6 ~2 ~8 ~-4 ~4 ~8 minecraft:glass_pane
fill ~4 ~2 ~8 ~6 ~4 ~8 minecraft:glass_pane
# Main entrance and clear approach.
fill ~-1 ~1 ~8 ~1 ~2 ~8 minecraft:air
setblock ~0 ~1 ~8 minecraft:spruce_door[facing=south,half=lower,hinge=left,open=false,powered=false]
setblock ~0 ~2 ~8 minecraft:spruce_door[facing=south,half=upper,hinge=left,open=false,powered=false]
# One ceiling plane and a fully connected gable roof. Each transverse course is filled from the eave upward;
# adjacent courses share solid blocks, so no isolated floating strips or roof gaps remain.
fill ~-10 ~6 ~-8 ~10 ~6 ~8 minecraft:spruce_planks
fill ~-11 ~7 ~-9 ~11 ~7 ~9 minecraft:spruce_planks
fill ~-11 ~7 ~-8 ~11 ~8 ~8 minecraft:spruce_planks
fill ~-11 ~7 ~-7 ~11 ~8 ~7 minecraft:spruce_planks
fill ~-11 ~7 ~-6 ~11 ~9 ~6 minecraft:spruce_planks
fill ~-11 ~7 ~-5 ~11 ~9 ~5 minecraft:spruce_planks
fill ~-11 ~7 ~-4 ~11 ~10 ~4 minecraft:spruce_planks
fill ~-11 ~7 ~-3 ~11 ~10 ~3 minecraft:spruce_planks
fill ~-11 ~7 ~-2 ~11 ~11 ~2 minecraft:spruce_planks
fill ~-11 ~7 ~-1 ~11 ~11 ~1 minecraft:spruce_planks
# Structural gable beams tie the roof ends into both long walls.
fill ~-10 ~7 ~-8 ~-10 ~11 ~8 minecraft:spruce_log[axis=y]
fill ~10 ~7 ~-8 ~10 ~11 ~8 minecraft:spruce_log[axis=y]
fill ~-10 ~11 ~0 ~10 ~11 ~0 minecraft:spruce_log[axis=x]
# Exterior chimney stands on the buried foundation and rises through the roof eave; no pillar occupies the cabin floor.
fill ~7 ~1 ~-10 ~8 ~9 ~-9 minecraft:stone_bricks
setblock ~7 ~10 ~-10 minecraft:campfire[lit=true,signal_fire=false,waterlogged=false]
# Porch with four posts reaching the foundation and a single supported lintel.
fill ~-4 ~1 ~9 ~-4 ~5 ~9 minecraft:stripped_spruce_log
fill ~4 ~1 ~9 ~4 ~5 ~9 minecraft:stripped_spruce_log
fill ~-4 ~1 ~11 ~-4 ~5 ~11 minecraft:stripped_spruce_log
fill ~4 ~1 ~11 ~4 ~5 ~11 minecraft:stripped_spruce_log
fill ~-4 ~6 ~9 ~4 ~6 ~11 minecraft:spruce_planks
# Interior layout: open five-block ceiling, unobstructed doors and work surfaces.
setblock ~-7 ~1 ~-4 minecraft:bookshelf
setblock ~-7 ~2 ~-4 minecraft:bookshelf
setblock ~-7 ~1 ~-3 minecraft:bookshelf
setblock ~-4 ~1 ~-4 minecraft:crafting_table
setblock ~-3 ~1 ~-4 minecraft:barrel[facing=west]
setblock ~5 ~1 ~-4 minecraft:cartography_table
setblock ~6 ~1 ~-4 minecraft:lectern[facing=west,has_book=false]
setblock ~-5 ~1 ~3 minecraft:gray_bed[facing=east,part=foot,occupied=false]
setblock ~-4 ~1 ~3 minecraft:gray_bed[facing=east,part=head,occupied=false]
setblock ~-5 ~1 ~5 minecraft:barrel[facing=up]
setblock ~5 ~1 ~3 minecraft:barrel[facing=up]
setblock ~0 ~1 ~-1 minecraft:lantern[hanging=false]
setblock ~0 ~1 ~1 minecraft:crafting_table
setblock ~2 ~1 ~1 minecraft:chest[facing=west,type=single,waterlogged=false]
# Extra field-work clutter is kept against the walls; the central path to the recorder stays clear.
setblock ~-8 ~1 ~2 minecraft:barrel[facing=up]
setblock ~-7 ~1 ~2 minecraft:smoker[facing=east,lit=false]
setblock ~-6 ~1 ~2 minecraft:cauldron
setblock ~-8 ~1 ~-1 minecraft:loom[facing=east]
setblock ~-7 ~1 ~-1 minecraft:bookshelf
setblock ~-6 ~1 ~-1 minecraft:bookshelf
setblock ~7 ~1 ~2 minecraft:composter[level=2]
setblock ~8 ~1 ~2 minecraft:barrel[facing=up]
setblock ~7 ~1 ~4 minecraft:chest[facing=south,type=single,waterlogged=false]
setblock ~8 ~1 ~4 minecraft:cartography_table
setblock ~-2 ~1 ~-5 minecraft:spruce_stairs[facing=south,half=bottom,shape=straight,waterlogged=false]
setblock ~2 ~1 ~-5 minecraft:spruce_stairs[facing=south,half=bottom,shape=straight,waterlogged=false]
setblock ~-2 ~5 ~-1 minecraft:lantern[hanging=true]
setblock ~2 ~5 ~-1 minecraft:lantern[hanging=true]
# A low side passage opens to the outside without blocking the main room.
fill ~10 ~1 ~-2 ~10 ~2 ~0 minecraft:air
setblock ~10 ~1 ~-1 minecraft:spruce_door[facing=east,half=lower,hinge=right,open=false,powered=false]
setblock ~10 ~2 ~-1 minecraft:spruce_door[facing=east,half=upper,hinge=right,open=false,powered=false]
# Main register and supplemental page in supported barrels.
setblock ~-5 ~1 ~5 minecraft:barrel[facing=up]
item replace block ~-5 ~1 ~5 container.13 with minecraft:written_book[written_book_content={title:'Field Register - 01',author:'E. Vale',generation:0,pages:['Day 3. Our team has four names: E. Vale, Mara Bell, Ilyan Rook and Ada Dyer. We were sent to check the old rail line. The signal lamp is still seen at night.','At the cabin I found two cups, but I brought only one. The second was warm. No one admits using it. The same four-line mark was cut into the table and drawn on our map.','The stone ring lies farther along the same survey line beyond the cabin. The map insists it has not moved, but the measured bearing changes between copies. The track below is older than the cabin. Find the four marks and listen to the spaces between them.']}] 1
setblock ~5 ~1 ~3 minecraft:barrel[facing=up]
item replace block ~5 ~1 ~3 container.13 with minecraft:written_book[written_book_content={title:'Loose Pages - Worktable',author:'Ada Dyer',generation:0,pages:['The east wall is one block nearer the table than it was yesterday. I checked with the same ruler. The room has the same shape, but the distance changed.','There are four cuts in the attic beam. The map has four cuts too. The stone ring lies farther along the line beyond the cabin. The measuring tape has not moved, but the reading has changed.']}] 1
function quiet_trace:sites/details/interaction_cabin
