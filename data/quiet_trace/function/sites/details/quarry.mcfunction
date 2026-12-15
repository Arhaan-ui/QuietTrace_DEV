# A sealed raft over the instruments. Bedrock-dark footings, ochre band and the stepped north face.
fill ~-26 ~-6 ~-17 ~26 ~-4 ~17 minecraft:deepslate
fill ~-26 ~-3 ~-17 ~26 ~-1 ~17 minecraft:tuff
fill ~-26 ~0 ~-17 ~26 ~0 ~17 minecraft:andesite
fill ~-24 ~1 ~-15 ~24 ~6 ~15 minecraft:air
fill ~-11 ~-2 ~-7 ~11 ~0 ~5 minecraft:air
fill ~-12 ~-3 ~-8 ~12 ~-3 ~6 minecraft:polished_deepslate
fill ~-10 ~-3 ~-6 ~9 ~-3 ~4 minecraft:stone
fill ~-8 ~-3 ~1 ~-4 ~-3 ~4 minecraft:tuff
fill ~-9 ~-3 ~-6 ~-6 ~-3 ~-2 minecraft:cobbled_deepslate
fill ~-12 ~-2 ~-8 ~12 ~-2 ~-8 minecraft:dripstone_block
fill ~-11 ~-1 ~-8 ~11 ~-1 ~-8 minecraft:granite
fill ~-10 ~0 ~-9 ~-4 ~0 ~-8 minecraft:tuff_bricks
fill ~-9 ~1 ~-11 ~-6 ~1 ~-9 minecraft:andesite
fill ~-8 ~2 ~-11 ~-7 ~2 ~-10 minecraft:tuff
setblock ~-9 ~-2 ~-8 minecraft:copper_ore
setblock ~-8 ~-2 ~-8 minecraft:copper_ore
setblock ~-7 ~-1 ~-8 minecraft:copper_ore
setblock ~-6 ~-1 ~-8 minecraft:copper_ore
setblock ~-5 ~0 ~-8 minecraft:copper_ore
setblock ~-5 ~-1 ~-8 minecraft:copper_ore
setblock ~-4 ~-2 ~-8 minecraft:copper_ore
setblock ~-3 ~-3 ~-7 minecraft:copper_ore
setblock ~-2 ~-3 ~-7 minecraft:copper_ore

# Bolted retaining crib and shallow sump on the east wall.
fill ~11 ~-2 ~-7 ~11 ~1 ~-7 minecraft:stripped_spruce_log
fill ~11 ~-2 ~-1 ~11 ~1 ~-1 minecraft:stripped_spruce_log
fill ~11 ~-2 ~5 ~11 ~1 ~5 minecraft:stripped_spruce_log
fill ~11 ~1 ~-7 ~11 ~1 ~5 minecraft:dark_oak_log[axis=z]
fill ~10 ~-3 ~1 ~10 ~-3 ~4 minecraft:waxed_oxidized_copper_grate
fill ~9 ~-3 ~1 ~9 ~-3 ~4 minecraft:polished_tuff
fill ~10 ~-4 ~1 ~10 ~-4 ~4 minecraft:prismarine
fill ~11 ~-2 ~1 ~11 ~-2 ~4 minecraft:mossy_stone_bricks
setblock ~10 ~-2 ~4 minecraft:cauldron
setblock ~10 ~-1 ~4 minecraft:lightning_rod[facing=down]
fill ~10 ~0 ~4 ~11 ~0 ~4 minecraft:waxed_weathered_cut_copper

# Raised paths at the cut. The south opening is the main way down.
fill ~-13 ~0 ~6 ~13 ~0 ~9 minecraft:spruce_planks
fill ~-13 ~0 ~-9 ~13 ~0 ~-8 minecraft:spruce_planks
fill ~-13 ~0 ~-8 ~-12 ~0 ~6 minecraft:spruce_planks
fill ~12 ~0 ~-8 ~13 ~0 ~6 minecraft:spruce_planks
fill ~-12 ~1 ~-8 ~-3 ~1 ~-8 minecraft:dark_oak_fence
fill ~3 ~1 ~-8 ~6 ~1 ~-8 minecraft:dark_oak_fence
fill ~-12 ~1 ~-7 ~-12 ~1 ~6 minecraft:dark_oak_fence
fill ~12 ~1 ~-5 ~12 ~1 ~6 minecraft:dark_oak_fence
fill ~-12 ~1 ~6 ~-3 ~1 ~6 minecraft:dark_oak_fence
fill ~7 ~1 ~6 ~12 ~1 ~6 minecraft:dark_oak_fence
fill ~4 ~-2 ~6 ~6 ~0 ~6 minecraft:air
fill ~4 ~-2 ~6 ~6 ~-2 ~6 minecraft:polished_deepslate_stairs[facing=south]
fill ~4 ~-1 ~7 ~6 ~0 ~7 minecraft:air
fill ~4 ~-1 ~7 ~6 ~-1 ~7 minecraft:polished_deepslate_stairs[facing=south]
fill ~4 ~0 ~8 ~6 ~0 ~8 minecraft:air
fill ~4 ~0 ~8 ~6 ~0 ~8 minecraft:polished_deepslate_stairs[facing=south]
fill ~3 ~-2 ~6 ~3 ~0 ~8 minecraft:deepslate_bricks
fill ~3 ~1 ~6 ~3 ~1 ~8 minecraft:dark_oak_fence
setblock ~3 ~2 ~8 minecraft:lantern
fill ~7 ~-2 ~6 ~7 ~0 ~8 minecraft:deepslate_bricks
fill ~7 ~1 ~6 ~7 ~1 ~8 minecraft:dark_oak_fence
setblock ~7 ~2 ~8 minecraft:lantern
fill ~4 ~-3 ~-4 ~6 ~-3 ~5 minecraft:polished_andesite
setblock ~4 ~-3 ~4 minecraft:yellow_terracotta
setblock ~4 ~-3 ~1 minecraft:yellow_terracotta
setblock ~4 ~-3 ~-2 minecraft:yellow_terracotta
fill ~7 ~-2 ~-6 ~7 ~0 ~-6 minecraft:stripped_spruce_log
setblock ~7 ~1 ~-6 minecraft:lantern
fill ~2 ~-2 ~-5 ~5 ~0 ~-5 minecraft:deepslate_bricks
fill ~2 ~0 ~-5 ~5 ~0 ~-5 minecraft:waxed_weathered_cut_copper
setblock ~4 ~-1 ~-4 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["LINE ZERO","Floor key","opens hatch","Climb down"]}}
setblock ~3 ~-2 ~-4 minecraft:barrel[facing=up]
item replace block ~3 ~-2 ~-4 container.13 with minecraft:written_book[written_book_content={title:"The Lower Mark",author:"Mara Bell",generation:0,pages:["I used a nail to rule four lines on the plate. The fifth space is bare metal. A bad contact would leave a scratch. There is no scratch.","Press the stone key at the hatch. Follow the yellow tiles west to the trolley. You can run the test alone. Leave room on the side walk for anyone coming back."]}] 1
