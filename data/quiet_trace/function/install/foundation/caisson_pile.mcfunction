# Narrow piles connect the sealed slab to the surveyed bearing horizon.
execute if score #qt_caisson_depth qt matches 96 run fill ~-1 ~-96 ~-1 ~1 ~-81 ~1 minecraft:deepslate_bricks replace minecraft:water
execute if score #qt_caisson_depth qt matches 96 run fill ~-1 ~-96 ~-1 ~1 ~-81 ~1 minecraft:deepslate_bricks replace minecraft:air
execute if score #qt_caisson_depth qt matches 96 run fill ~-1 ~-96 ~-1 ~1 ~-81 ~1 minecraft:deepslate_bricks replace minecraft:cave_air
execute if score #qt_caisson_depth qt matches 80.. run fill ~-1 ~-80 ~-1 ~1 ~-65 ~1 minecraft:deepslate_bricks replace minecraft:water
execute if score #qt_caisson_depth qt matches 80.. run fill ~-1 ~-80 ~-1 ~1 ~-65 ~1 minecraft:deepslate_bricks replace minecraft:air
execute if score #qt_caisson_depth qt matches 80.. run fill ~-1 ~-80 ~-1 ~1 ~-65 ~1 minecraft:deepslate_bricks replace minecraft:cave_air
fill ~-1 ~-64 ~-1 ~1 ~-53 ~1 minecraft:deepslate_bricks replace minecraft:water
fill ~-1 ~-64 ~-1 ~1 ~-53 ~1 minecraft:deepslate_bricks replace minecraft:air
fill ~-1 ~-64 ~-1 ~1 ~-53 ~1 minecraft:deepslate_bricks replace minecraft:cave_air
