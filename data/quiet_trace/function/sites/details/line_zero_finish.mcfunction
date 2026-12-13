# LINE ZERO FINISH — trackside service bay, aged masonry and suspended work lighting.
# These objects stay outside the minecart envelope at z=0.
setblock ~-8 ~-11 ~-4 minecraft:mossy_stone_bricks
setblock ~-7 ~-11 ~-4 minecraft:cracked_deepslate_bricks
setblock ~-6 ~-11 ~-4 minecraft:deepslate_tiles
setblock ~11 ~-11 ~4 minecraft:cracked_deepslate_bricks
setblock ~12 ~-11 ~4 minecraft:mossy_stone_bricks
setblock ~13 ~-11 ~4 minecraft:deepslate_tiles
# A narrow maintenance locker and work surface occupy the side aisle, clear of the rail.
setblock ~-6 ~-12 ~-3 minecraft:barrel[facing=south]
setblock ~-5 ~-12 ~-3 minecraft:crafting_table
setblock ~12 ~-12 ~3 minecraft:barrel[facing=north]
setblock ~13 ~-12 ~3 minecraft:stonecutter
# Chain-suspended lamps illuminate the side aisle without blocking the cart path.
fill ~-8 ~-11 ~-3 ~-8 ~-10 ~-3 minecraft:iron_chain[axis=y]
setblock ~-8 ~-12 ~-3 minecraft:soul_lantern[hanging=true]
fill ~13 ~-11 ~-3 ~13 ~-10 ~-3 minecraft:iron_chain[axis=y]
setblock ~13 ~-12 ~-3 minecraft:lantern[hanging=true]
# Damp floor staining and old cobwebs add age to the service side, not the track itself.
setblock ~-9 ~-13 ~-3 minecraft:mossy_stone_bricks
setblock ~-8 ~-13 ~-3 minecraft:gravel
setblock ~12 ~-13 ~3 minecraft:coarse_dirt
setblock ~-12 ~-10 ~-3 minecraft:cobweb
setblock ~13 ~-10 ~3 minecraft:cobweb
