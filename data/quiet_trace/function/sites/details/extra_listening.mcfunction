# EXTRA FINISH — LISTENING PLACE. The finale now has a real approach corridor and a sealed chamber beyond it.
# Open a 3-wide passage through the south wall from the main receiver room.
fill ~-1 ~-16 ~10 ~1 ~-15 ~11 minecraft:air
fill ~-2 ~-17 ~10 ~2 ~-17 ~17 minecraft:polished_deepslate
fill ~-2 ~-16 ~10 ~-2 ~-14 ~17 minecraft:deepslate_bricks
fill ~2 ~-16 ~10 ~2 ~-14 ~17 minecraft:deepslate_bricks
fill ~-2 ~-14 ~10 ~2 ~-14 ~17 minecraft:deepslate_bricks
# A sealed iron door occupies the exact opening later powered by the finale.
fill ~-2 ~-16 ~16 ~2 ~-15 ~16 minecraft:deepslate_bricks
setblock ~0 ~-16 ~16 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false,powered=false]
setblock ~0 ~-15 ~16 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false,powered=false]
# The floor block below the lower half is the hidden power point. It is changed to redstone only at the finale.
setblock ~0 ~-17 ~16 minecraft:polished_deepslate
# Beyond the door: a compact final record chamber, kept dark until the one ending resolves.
fill ~-4 ~-17 ~18 ~4 ~-17 ~26 minecraft:polished_deepslate
fill ~-4 ~-16 ~18 ~-4 ~-10 ~26 minecraft:deepslate_bricks
fill ~4 ~-16 ~18 ~4 ~-10 ~26 minecraft:deepslate_bricks
fill ~-3 ~-16 ~18 ~3 ~-10 ~18 minecraft:deepslate_bricks
fill ~-3 ~-16 ~26 ~3 ~-10 ~26 minecraft:deepslate_bricks
fill ~-4 ~-9 ~18 ~4 ~-9 ~26 minecraft:deepslate_bricks
fill ~-3 ~-16 ~19 ~3 ~-10 ~25 minecraft:air
# Cut a matching one-block, two-high doorway through the chamber's front wall.
fill ~0 ~-16 ~18 ~0 ~-15 ~18 minecraft:air
# A low plinth supports the final record barrel and makes it visible after the door opens.
setblock ~0 ~-16 ~23 minecraft:chiseled_deepslate
setblock ~0 ~-15 ~23 minecraft:barrel[facing=north]
setblock ~-2 ~-16 ~23 minecraft:polished_blackstone_bricks
setblock ~2 ~-16 ~23 minecraft:polished_blackstone_bricks
setblock ~-3 ~-16 ~22 minecraft:chiseled_deepslate
setblock ~3 ~-16 ~22 minecraft:chiseled_deepslate
setblock ~-3 ~-15 ~22 minecraft:soul_lantern[hanging=false]
setblock ~3 ~-15 ~22 minecraft:soul_lantern[hanging=false]
setblock ~-2 ~-16 ~25 minecraft:amethyst_block
setblock ~2 ~-16 ~25 minecraft:amethyst_block
# Repair three existing journal podiums so all records sit on solid supports.
setblock ~0 ~-16 ~9 minecraft:polished_deepslate
setblock ~-8 ~-16 ~-8 minecraft:polished_deepslate
setblock ~8 ~-16 ~8 minecraft:polished_deepslate
