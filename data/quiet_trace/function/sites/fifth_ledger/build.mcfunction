# Monumental underground hall: broad stepped foundation, continuous floor, masonry shell, ribs and a protected rail spine.
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_fifth_ledger"]}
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

# Four archive desks form a square; the fifth position is an empty recess in the floor plan.
fill ~-18 ~1 ~-13 ~-10 ~1 ~-7 minecraft:dark_oak_planks
fill ~10 ~1 ~-13 ~18 ~1 ~-7 minecraft:dark_oak_planks
fill ~-18 ~1 ~7 ~-10 ~1 ~13 minecraft:dark_oak_planks
fill ~10 ~1 ~7 ~18 ~1 ~13 minecraft:dark_oak_planks
setblock ~-14 ~2 ~-10 minecraft:lectern[facing=east,has_book=false]
setblock ~14 ~2 ~-10 minecraft:lectern[facing=west,has_book=false]
setblock ~-14 ~2 ~10 minecraft:lectern[facing=east,has_book=false]
setblock ~14 ~2 ~10 minecraft:lectern[facing=west,has_book=false]
# Independent record keys are mounted on full-block plinths below their desk corners.
fill ~-14 ~1 ~-5 ~-12 ~1 ~-3 minecraft:polished_blackstone_bricks
fill ~12 ~1 ~-5 ~14 ~1 ~-3 minecraft:polished_blackstone_bricks
fill ~-14 ~1 ~3 ~-12 ~1 ~5 minecraft:polished_blackstone_bricks
fill ~12 ~1 ~3 ~14 ~1 ~5 minecraft:polished_blackstone_bricks
setblock ~-13 ~2 ~-4 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~13 ~2 ~-4 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~-13 ~2 ~4 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~13 ~2 ~4 minecraft:stone_button[face=floor,facing=north,powered=false]
# The fifth recess is physically empty: no fifth lectern book, chair or trigger.
fill ~-3 ~0 ~-3 ~3 ~0 ~3 minecraft:polished_blackstone_bricks
fill ~-2 ~1 ~-2 ~2 ~1 ~2 minecraft:air
setblock ~0 ~1 ~0 minecraft:lectern[facing=north,has_book=false]
fill ~-2 ~1 ~13 ~2 ~1 ~15 minecraft:cut_copper
setblock ~0 ~2 ~14 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~-23 ~1 ~-16 minecraft:barrel[facing=up]
item replace block ~-23 ~1 ~-16 container.13 with minecraft:written_book[written_book_content={"title":"The Fifth Ledger","author":"Mara Bell","generation":0,"pages":["Press the four index keys. Then press the recorder. Keep the blank space clear.","I counted people. Four. I counted spaces for names in the register. Five. The last place has no name of its own.","When I hold my chart over it, the page takes my changes. With Ada's chart it takes hers. We no longer use that page to dry ink."]}] 1
# Four suspended acoustic panels are held by chain runs anchored into the roof beams.
fill ~-18 ~10 ~-6 ~-18 ~10 ~6 minecraft:spruce_log[axis=z]
fill ~18 ~10 ~-6 ~18 ~10 ~6 minecraft:spruce_log[axis=z]
fill ~-18 ~8 ~-6 ~-18 ~9 ~-6 minecraft:iron_chain[axis=y]
fill ~18 ~8 ~6 ~18 ~9 ~6 minecraft:iron_chain[axis=y]
setblock ~-18 ~7 ~-6 minecraft:lantern[hanging=true]
setblock ~18 ~7 ~6 minecraft:lantern[hanging=true]
function quiet_trace:sites/fifth_ledger/index_wall
function quiet_trace:sites/fifth_ledger/upper_stacks
