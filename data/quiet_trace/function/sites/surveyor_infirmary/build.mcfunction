# Monumental underground hall: broad stepped foundation, continuous floor, masonry shell, ribs and a protected rail spine.
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_surveyor_infirmary"]}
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

# Four patient bays face the centre aisle; each bed is a two-block set on the full stone floor.
setblock ~-17 ~1 ~-10 minecraft:gray_bed[facing=east,part=foot]
setblock ~-16 ~1 ~-10 minecraft:gray_bed[facing=east,part=head]
setblock ~17 ~1 ~-10 minecraft:gray_bed[facing=west,part=foot]
setblock ~16 ~1 ~-10 minecraft:gray_bed[facing=west,part=head]
setblock ~-17 ~1 ~10 minecraft:gray_bed[facing=east,part=foot]
setblock ~-16 ~1 ~10 minecraft:gray_bed[facing=east,part=head]
setblock ~17 ~1 ~10 minecraft:gray_bed[facing=west,part=foot]
setblock ~16 ~1 ~10 minecraft:gray_bed[facing=west,part=head]
# Privacy partitions and examination screens are supported by floor plinths and ceiling ties.
fill ~-21 ~1 ~-13 ~-21 ~6 ~-7 minecraft:dark_oak_planks
fill ~21 ~1 ~-13 ~21 ~6 ~-7 minecraft:dark_oak_planks
fill ~-21 ~6 ~-13 ~-16 ~6 ~-7 minecraft:spruce_log[axis=x]
fill ~16 ~6 ~-13 ~21 ~6 ~-7 minecraft:spruce_log[axis=x]
fill ~-21 ~1 ~7 ~-21 ~6 ~13 minecraft:dark_oak_planks
fill ~21 ~1 ~7 ~21 ~6 ~13 minecraft:dark_oak_planks
fill ~-21 ~6 ~7 ~-16 ~6 ~13 minecraft:spruce_log[axis=x]
fill ~16 ~6 ~7 ~21 ~6 ~13 minecraft:spruce_log[axis=x]
# Four bedside record plinths and independent chart keys.
fill ~-13 ~1 ~-12 ~-11 ~1 ~-10 minecraft:polished_blackstone_bricks
fill ~11 ~1 ~-12 ~13 ~1 ~-10 minecraft:polished_blackstone_bricks
fill ~-13 ~1 ~8 ~-11 ~1 ~10 minecraft:polished_blackstone_bricks
fill ~11 ~1 ~8 ~13 ~1 ~10 minecraft:polished_blackstone_bricks
setblock ~-12 ~2 ~-11 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~12 ~2 ~-11 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~-12 ~2 ~9 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~12 ~2 ~9 minecraft:stone_button[face=floor,facing=north,powered=false]
# The recorder key sits on a separate copper plinth.
fill ~-2 ~1 ~13 ~2 ~1 ~15 minecraft:cut_copper
setblock ~0 ~2 ~14 minecraft:stone_button[face=floor,facing=north,powered=false]
# The treatment chart cabinet has the journal in slot 13 and an empty fifth drawer.
setblock ~-23 ~1 ~-16 minecraft:barrel[facing=up]
item replace block ~-23 ~1 ~-16 container.13 with minecraft:written_book[written_book_content={"title":"Infirmary Register","author":"Ada Dyer","generation":0,"pages":["Use the keys to read the four bedside charts. Then press the recorder. Keep the empty cot clear.","Mara told me which step. Right foot. That is how I remember it too. I have never seen her at our house. This morning I could draw her place at the table."]}] 1
# Four low lanterns have full-block plinths; ceiling chains connect to the roof beams.
setblock ~-12 ~1 ~-14 minecraft:polished_deepslate
setblock ~-12 ~2 ~-14 minecraft:lantern[hanging=false]
setblock ~12 ~1 ~-14 minecraft:polished_deepslate
setblock ~12 ~2 ~-14 minecraft:lantern[hanging=false]
setblock ~-12 ~10 ~14 minecraft:lantern[hanging=true]
setblock ~12 ~10 ~-14 minecraft:lantern[hanging=true]
function quiet_trace:sites/surveyor_infirmary/roof
function quiet_trace:sites/surveyor_infirmary/ward_wall
function quiet_trace:sites/surveyor_infirmary/wayfinding
