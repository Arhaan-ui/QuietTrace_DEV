# Monumental underground hall: broad stepped foundation, continuous floor, masonry shell, ribs and a protected rail spine.
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_false_platform"]}
function quiet_trace:sites/shared/monument_hall_foundation_0
function quiet_trace:sites/shared/monument_hall_foundation_1
function quiet_trace:sites/shared/monument_hall_foundation_2
fill ~-29 ~0 ~-21 ~29 ~0 ~21 minecraft:polished_deepslate
function quiet_trace:sites/shared/monument_shell_0
function quiet_trace:sites/shared/monument_shell_1
function quiet_trace:sites/shared/monument_shell_2
function quiet_trace:sites/shared/monument_shell_3
function quiet_trace:sites/shared/monument_shell_4
function quiet_trace:sites/shared/monument_shell_seams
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

# The false platform is a long passenger hall, with two waiting decks and a rail-side inspection pit.
fill ~-23 ~1 ~-15 ~-6 ~1 ~-11 minecraft:polished_andesite
fill ~6 ~1 ~11 ~23 ~1 ~15 minecraft:polished_andesite
fill ~-23 ~2 ~-15 ~23 ~2 ~-15 minecraft:deepslate_brick_wall
fill ~-23 ~2 ~15 ~23 ~2 ~15 minecraft:deepslate_brick_wall
# Bench frames stand on the platform floor; stairs form seats rather than floating slabs.
fill ~-19 ~1 ~-13 ~-15 ~1 ~-13 minecraft:dark_oak_planks
setblock ~-19 ~2 ~-13 minecraft:dark_oak_stairs[facing=east,half=bottom,shape=straight,waterlogged=false]
setblock ~-18 ~2 ~-13 minecraft:dark_oak_stairs[facing=east,half=bottom,shape=straight,waterlogged=false]
setblock ~-17 ~2 ~-13 minecraft:dark_oak_stairs[facing=east,half=bottom,shape=straight,waterlogged=false]
setblock ~-16 ~2 ~-13 minecraft:dark_oak_stairs[facing=east,half=bottom,shape=straight,waterlogged=false]
fill ~15 ~1 ~13 ~19 ~1 ~13 minecraft:dark_oak_planks
setblock ~15 ~2 ~13 minecraft:dark_oak_stairs[facing=west,half=bottom,shape=straight,waterlogged=false]
setblock ~16 ~2 ~13 minecraft:dark_oak_stairs[facing=west,half=bottom,shape=straight,waterlogged=false]
setblock ~17 ~2 ~13 minecraft:dark_oak_stairs[facing=west,half=bottom,shape=straight,waterlogged=false]
setblock ~18 ~2 ~13 minecraft:dark_oak_stairs[facing=west,half=bottom,shape=straight,waterlogged=false]
# Three detector rails make the player ride the line, not simply press a button.
setblock ~-15 ~1 ~0 minecraft:detector_rail[shape=east_west,powered=false]
setblock ~0 ~1 ~0 minecraft:detector_rail[shape=east_west,powered=false]
setblock ~15 ~1 ~0 minecraft:detector_rail[shape=east_west,powered=false]
# Keep the west pickup point stationary so a rider can board before moving.
# The first powered rail is two blocks east; the rider pushes forward onto it.
setblock ~-21 ~0 ~0 minecraft:redstone_block
setblock ~-21 ~1 ~0 minecraft:powered_rail[shape=east_west,powered=true]
setblock ~23 ~0 ~0 minecraft:redstone_block
setblock ~23 ~1 ~0 minecraft:powered_rail[shape=east_west,powered=true]
setblock ~-25 ~1 ~0 minecraft:stone_brick_wall
setblock ~25 ~1 ~0 minecraft:stone_brick_wall
# Ticket desk and trolley cabinet; minecart in slot 12, book in slot 13.
fill ~-4 ~1 ~10 ~4 ~1 ~12 minecraft:spruce_planks
setblock ~-3 ~2 ~11 minecraft:lectern[facing=east,has_book=false]
setblock ~3 ~2 ~11 minecraft:barrel[facing=up]
setblock ~0 ~2 ~11 minecraft:stone_button[face=floor,facing=north,powered=false]
item replace block ~3 ~2 ~11 container.12 with minecraft:minecart 1
item replace block ~3 ~2 ~11 container.13 with minecraft:written_book[written_book_content={"title":"Unlisted Timetable","author":"Ilyan Rook","generation":0,"pages":["Take a cart from the box. Place it on the west rail and get aboard before pushing east. Ride over all three marks. Then press the ticket key and follow the open east gate.","The wet ticket came out dry. I pressed it to my sleeve. Now a dry hand shape marks my sleeve."]}] 1
# Old station clocks are fixed to full columns, with a continuous beam above.
fill ~-22 ~1 ~-17 ~-22 ~8 ~-17 minecraft:dark_oak_log[axis=y]
fill ~22 ~1 ~-17 ~22 ~8 ~-17 minecraft:dark_oak_log[axis=y]
fill ~-22 ~8 ~-17 ~22 ~8 ~-17 minecraft:spruce_log[axis=x]
setblock ~-22 ~7 ~-17 minecraft:target
setblock ~22 ~7 ~-17 minecraft:target
setblock ~-22 ~10 ~-17 minecraft:lantern[hanging=true]
setblock ~22 ~10 ~-17 minecraft:lantern[hanging=true]
function quiet_trace:sites/false_platform/waiting_bay
function quiet_trace:sites/false_platform/ticket_gallery
function quiet_trace:sites/false_platform/wayfinding
