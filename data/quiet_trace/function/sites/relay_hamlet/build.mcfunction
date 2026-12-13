# SURFACE STRUCTURE FOUNDATION — six-block-deep full-block platform fills natural 1–2 block terrain changes without floating sections.
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_relay_hamlet"]}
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

# Three separate cottage foundations and full floors.
fill ~-31 ~-2 ~-21 ~-8 ~-1 ~-5 minecraft:cobbled_deepslate
fill ~8 ~-2 ~-21 ~31 ~-1 ~-5 minecraft:cobbled_deepslate
fill ~-15 ~-2 ~7 ~15 ~-1 ~22 minecraft:cobbled_deepslate
fill ~-30 ~0 ~-20 ~-9 ~0 ~-6 minecraft:spruce_planks
fill ~9 ~0 ~-20 ~30 ~0 ~-6 minecraft:dark_oak_planks
fill ~-14 ~0 ~8 ~14 ~0 ~21 minecraft:polished_andesite
# Cottage A: posts, complete walls, full roof deck and an inset door.
fill ~-29 ~1 ~-19 ~-29 ~5 ~-7 minecraft:dark_oak_log[axis=y]
fill ~-10 ~1 ~-19 ~-10 ~5 ~-7 minecraft:dark_oak_log[axis=y]
fill ~-29 ~1 ~-7 ~-10 ~5 ~-7 minecraft:spruce_planks
fill ~-29 ~1 ~-19 ~-10 ~5 ~-19 minecraft:spruce_planks
fill ~-28 ~1 ~-18 ~-11 ~5 ~-8 minecraft:spruce_planks hollow
fill ~-28 ~5 ~-18 ~-11 ~5 ~-8 minecraft:dark_oak_planks
fill ~-28 ~6 ~-18 ~-11 ~6 ~-8 minecraft:dark_oak_planks
setblock ~-20 ~1 ~-19 minecraft:spruce_door[facing=south,half=lower,hinge=left,open=false,powered=false]
setblock ~-20 ~2 ~-19 minecraft:spruce_door[facing=south,half=upper,hinge=left,open=false,powered=false]
fill ~-27 ~3 ~-19 ~-23 ~4 ~-19 minecraft:glass_pane
setblock ~-24 ~1 ~-10 minecraft:barrel[facing=up]
setblock ~-26 ~1 ~-10 minecraft:crafting_table
setblock ~-26 ~1 ~-8 minecraft:gray_bed[facing=east,part=foot]
setblock ~-25 ~1 ~-8 minecraft:gray_bed[facing=east,part=head]
# Cottage B uses a dark roof and stone chimney; the chimney is a continuous column on the foundation.
fill ~10 ~1 ~-19 ~10 ~5 ~-7 minecraft:dark_oak_log[axis=y]
fill ~29 ~1 ~-19 ~29 ~5 ~-7 minecraft:dark_oak_log[axis=y]
fill ~10 ~1 ~-19 ~29 ~5 ~-19 minecraft:dark_oak_planks
fill ~10 ~1 ~-7 ~29 ~5 ~-7 minecraft:dark_oak_planks
fill ~11 ~1 ~-18 ~28 ~5 ~-8 minecraft:spruce_planks hollow
fill ~11 ~5 ~-18 ~28 ~5 ~-8 minecraft:dark_oak_planks
fill ~11 ~6 ~-18 ~28 ~6 ~-8 minecraft:dark_oak_planks
setblock ~20 ~1 ~-19 minecraft:dark_oak_door[facing=south,half=lower,hinge=right,open=false,powered=false]
setblock ~20 ~2 ~-19 minecraft:dark_oak_door[facing=south,half=upper,hinge=right,open=false,powered=false]
fill ~28 ~1 ~-18 ~28 ~6 ~-17 minecraft:bricks
setblock ~15 ~3 ~-19 minecraft:glass_pane
setblock ~24 ~3 ~-19 minecraft:glass_pane
setblock ~15 ~1 ~-10 minecraft:cartography_table
setblock ~25 ~1 ~-10 minecraft:lectern[facing=west,has_book=false]
setblock ~25 ~1 ~-8 minecraft:barrel[facing=up]
# Cottage C is the old relay keeper's house; complete roof and furnished sleeping area.
fill ~-13 ~1 ~9 ~-13 ~5 ~20 minecraft:stripped_spruce_log[axis=y]
fill ~13 ~1 ~9 ~13 ~5 ~20 minecraft:stripped_spruce_log[axis=y]
fill ~-13 ~1 ~9 ~13 ~5 ~9 minecraft:spruce_planks
fill ~-13 ~1 ~20 ~13 ~5 ~20 minecraft:spruce_planks
fill ~-12 ~1 ~10 ~12 ~5 ~19 minecraft:spruce_planks hollow
fill ~-12 ~5 ~10 ~12 ~5 ~19 minecraft:dark_oak_planks
fill ~-12 ~6 ~10 ~12 ~6 ~19 minecraft:dark_oak_planks
setblock ~0 ~1 ~9 minecraft:spruce_door[facing=south,half=lower,hinge=left,open=false,powered=false]
setblock ~0 ~2 ~9 minecraft:spruce_door[facing=south,half=upper,hinge=left,open=false,powered=false]
fill ~-10 ~3 ~20 ~-6 ~4 ~20 minecraft:glass_pane
setblock ~-8 ~1 ~12 minecraft:brown_bed[facing=east,part=foot]
setblock ~-7 ~1 ~12 minecraft:brown_bed[facing=east,part=head]
setblock ~8 ~1 ~12 minecraft:barrel[facing=up]
setblock ~10 ~1 ~12 minecraft:lectern[facing=west,has_book=false]
# Three house signal keys and a central confirmation post.
fill ~-27 ~0 ~-12 ~-23 ~0 ~-8 minecraft:polished_blackstone_bricks
fill ~23 ~0 ~-12 ~27 ~0 ~-8 minecraft:polished_blackstone_bricks
fill ~-2 ~0 ~15 ~2 ~0 ~19 minecraft:cut_copper
setblock ~-25 ~1 ~-10 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~25 ~1 ~-10 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~0 ~1 ~17 minecraft:stone_button[face=floor,facing=north,powered=false]
fill ~-2 ~0 ~4 ~2 ~0 ~6 minecraft:deepslate_bricks
fill ~-1 ~0 ~4 ~1 ~5 ~4 minecraft:polished_blackstone_bricks
setblock ~0 ~6 ~4 minecraft:bell[attachment=floor,powered=false]
setblock ~0 ~1 ~5 minecraft:stone_button[face=floor,facing=north,powered=false]
# Garden beds, well rim and fence lines have continuous ground support.
fill ~-31 ~0 ~-3 ~-18 ~0 ~2 minecraft:coarse_dirt
fill ~-30 ~1 ~-2 ~-30 ~1 ~1 minecraft:oak_fence
fill ~-19 ~1 ~-2 ~-19 ~1 ~1 minecraft:oak_fence
fill ~-30 ~1 ~2 ~-19 ~1 ~2 minecraft:oak_fence
fill ~-24 ~0 ~3 ~-20 ~0 ~6 minecraft:cobblestone
setblock ~-22 ~1 ~4 minecraft:water_cauldron[level=3]
setblock ~-29 ~1 ~1 minecraft:barrel[facing=up]
# Community journal: all three houses record the same uncharted signal from a place with no coordinates.
setblock ~-23 ~1 ~-15 minecraft:barrel[facing=up]
item replace block ~-23 ~1 ~-15 container.13 with minecraft:written_book[written_book_content={title:'Relay Hamlet Register',author:'Mara Bell',generation:0,pages:['The hamlet was built to maintain the line and shelter the four surveyors during the surface return. Each house kept one receiver. All three receivers registered the same reply at once, although no wire joins the houses.','The reply named the street, the houses and the people inside them. It described the hamlet as if it had been built somewhere else long before this one. Its final line read: “This settlement is a copy of a place that has not yet been made.”','Activate the three house keys, then press the central bell post. The relay gate will open. The fourth signal remains ours; the fifth has no sender.']}] 1
# A gravel path joins the houses but stays outside the railway corridor.
fill ~-8 ~0 ~-4 ~8 ~0 ~-4 minecraft:gravel
fill ~-8 ~0 ~-3 ~8 ~0 ~-3 minecraft:gravel
