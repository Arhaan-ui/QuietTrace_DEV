# A pedestrian transfer joins the surface hatch to the next rail causeway.
# Keep the hatch and ladder at X=11, Z=-18 clear.
fill ~12 ~-1 ~-19 ~44 ~-1 ~-17 minecraft:polished_andesite
fill ~43 ~-1 ~-18 ~45 ~-1 ~0 minecraft:polished_andesite
fill ~44 ~-1 ~-1 ~48 ~-1 ~1 minecraft:polished_deepslate
fill ~12 ~0 ~-19 ~44 ~2 ~-17 minecraft:air
fill ~43 ~0 ~-17 ~45 ~2 ~0 minecraft:air
fill ~44 ~0 ~-1 ~48 ~2 ~1 minecraft:air
# Support the exposed sections without filling the access shaft.
fill ~18 ~-16 ~-19 ~44 ~-2 ~-17 minecraft:cobbled_deepslate replace minecraft:air
fill ~18 ~-16 ~-19 ~44 ~-2 ~-17 minecraft:cobbled_deepslate replace minecraft:water
fill ~43 ~-16 ~-16 ~45 ~-2 ~0 minecraft:cobbled_deepslate replace minecraft:air
fill ~43 ~-16 ~-16 ~45 ~-2 ~0 minecraft:cobbled_deepslate replace minecraft:water
setblock ~21 ~0 ~-19 minecraft:lantern
setblock ~34 ~0 ~-19 minecraft:lantern
setblock ~45 ~0 ~-9 minecraft:lantern
