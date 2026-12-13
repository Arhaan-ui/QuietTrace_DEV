# SITE 12 — NIGHT ROSTER DORMITORY. Four bunks, four lockers, one empty frame.
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_dormitory"]}
fill ~-15 ~-2 ~-11 ~15 ~-1 ~11 minecraft:cobbled_deepslate
fill ~-14 ~0 ~-10 ~14 ~0 ~10 minecraft:polished_deepslate
fill ~-14 ~1 ~-10 ~14 ~6 ~10 minecraft:stone_bricks hollow
fill ~-13 ~6 ~-9 ~13 ~6 ~9 minecraft:deepslate_tiles
# Roof posts and timber ties support the continuous ceiling.
fill ~-12 ~1 ~-8 ~-12 ~5 ~-8 minecraft:dark_oak_log[axis=y]
fill ~12 ~1 ~-8 ~12 ~5 ~-8 minecraft:dark_oak_log[axis=y]
fill ~-12 ~1 ~8 ~-12 ~5 ~8 minecraft:dark_oak_log[axis=y]
fill ~12 ~1 ~8 ~12 ~5 ~8 minecraft:dark_oak_log[axis=y]
fill ~-12 ~5 ~-8 ~12 ~5 ~-8 minecraft:spruce_log[axis=x]
fill ~-12 ~5 ~8 ~12 ~5 ~8 minecraft:spruce_log[axis=x]
# Bunk plinths and four paired beds.
fill ~-10 ~0 ~-7 ~-5 ~0 ~-5 minecraft:spruce_planks
fill ~-10 ~0 ~-1 ~-5 ~0 ~1 minecraft:spruce_planks
fill ~5 ~0 ~-7 ~10 ~0 ~-5 minecraft:spruce_planks
fill ~5 ~0 ~-1 ~10 ~0 ~1 minecraft:spruce_planks
setblock ~-9 ~1 ~-6 minecraft:gray_bed[facing=east,part=foot]
setblock ~-8 ~1 ~-6 minecraft:gray_bed[facing=east,part=head]
setblock ~-9 ~1 ~0 minecraft:air
setblock ~-8 ~1 ~0 minecraft:air
setblock ~-9 ~1 ~6 minecraft:gray_bed[facing=east,part=foot]
setblock ~-8 ~1 ~6 minecraft:gray_bed[facing=east,part=head]
setblock ~6 ~1 ~-6 minecraft:gray_bed[facing=east,part=foot]
setblock ~7 ~1 ~-6 minecraft:gray_bed[facing=east,part=head]
setblock ~6 ~1 ~0 minecraft:air
setblock ~7 ~1 ~0 minecraft:air
setblock ~6 ~1 ~6 minecraft:gray_bed[facing=east,part=foot]
setblock ~7 ~1 ~6 minecraft:gray_bed[facing=east,part=head]
# The empty fifth frame is a low wooden outline; nothing occupies its sleeping space.
fill ~-2 ~0 ~-8 ~2 ~0 ~-6 minecraft:dark_oak_planks
fill ~-2 ~1 ~-8 ~-2 ~1 ~-6 minecraft:spruce_fence
fill ~2 ~1 ~-8 ~2 ~1 ~-6 minecraft:spruce_fence
fill ~-2 ~1 ~-8 ~2 ~1 ~-8 minecraft:spruce_fence
fill ~-2 ~1 ~-6 ~2 ~1 ~-6 minecraft:spruce_fence
# Lockers and personal effects sit on the floor, not suspended beside it.
setblock ~-13 ~1 ~5 minecraft:barrel[facing=up]
setblock ~-11 ~1 ~5 minecraft:barrel[facing=up]
setblock ~11 ~1 ~5 minecraft:barrel[facing=up]
setblock ~13 ~1 ~5 minecraft:barrel[facing=up]
setblock ~0 ~1 ~7 minecraft:bell[attachment=floor,facing=north,powered=false]
setblock ~0 ~1 ~9 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~-5 ~4 ~0 minecraft:polished_blackstone_bricks
setblock ~-5 ~5 ~0 minecraft:lantern[hanging=false]
setblock ~5 ~4 ~0 minecraft:polished_blackstone_bricks
setblock ~5 ~5 ~0 minecraft:lantern[hanging=false]
setblock ~-13 ~1 ~-9 minecraft:barrel[facing=up]
item replace block ~-13 ~1 ~-9 container.13 with minecraft:written_book[written_book_content={title:'Night Roster',author:'Ada Dyer',generation:0,pages:['The room has four assigned bunks. Four blankets, four names, four sets of boots. The frame at the end is built to the same measurements, but nobody remembers building it.','We are searching for a world that does not exist. The survey grid says the coordinates are beyond the eastern ridge, but the ridge ends there. The relay says the place is receiving us anyway.','The empty frame is made every morning. It is folded every night. No one has slept in it. No one will admit to touching it. Press the low roster key before leaving; the bell answers only once.']}] 1

# DORMITORY THROUGH-LINE — a low enclosed rail corridor runs between the bunks and locker wall.
fill ~-48 ~1 ~-2 ~48 ~3 ~2 minecraft:air
fill ~-48 ~0 ~-3 ~48 ~0 ~3 minecraft:polished_deepslate
fill ~-48 ~1 ~-3 ~-15 ~4 ~-3 minecraft:deepslate_bricks
fill ~-48 ~1 ~3 ~-15 ~4 ~3 minecraft:deepslate_bricks
fill ~15 ~1 ~-3 ~48 ~4 ~-3 minecraft:deepslate_bricks
fill ~15 ~1 ~3 ~48 ~4 ~3 minecraft:deepslate_bricks
fill ~-48 ~4 ~-3 ~-15 ~4 ~3 minecraft:deepslate_tiles
fill ~15 ~4 ~-3 ~48 ~4 ~3 minecraft:deepslate_tiles
fill ~-48 ~1 ~0 ~17 ~1 ~0 minecraft:rail[shape=east_west]
fill ~19 ~1 ~0 ~48 ~1 ~0 minecraft:rail[shape=east_west]
# Physical exit gate replaces the rail block until the night roster is recorded.
fill ~18 ~1 ~-2 ~18 ~3 ~2 minecraft:iron_bars
fill ~18 ~1 ~-3 ~18 ~4 ~-3 minecraft:polished_blackstone_bricks
fill ~18 ~1 ~3 ~18 ~4 ~3 minecraft:polished_blackstone_bricks
fill ~18 ~4 ~-3 ~18 ~4 ~3 minecraft:deepslate_tiles
