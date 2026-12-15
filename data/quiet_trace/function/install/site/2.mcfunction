execute if score #conflict_2 qt matches 1 run return 0
# Dry-land only placement. If every candidate is water, do not create a floating structure.
execute positioned ~640 ~ ~384 run forceload add ~-32 ~-32 ~31 ~31
execute unless score #conflict_2 qt matches 1 unless score #placed_2 qt matches 1.. positioned ~640 ~ ~384 positioned over motion_blocking_no_leaves if block ~ ~ ~ air unless block ~ ~-1 ~ minecraft:water run function quiet_trace:install/place/2
execute positioned ~640 ~ ~384 run forceload remove ~-32 ~-32 ~31 ~31
execute positioned ~640 ~ ~512 run forceload add ~-32 ~-32 ~31 ~31
execute unless score #conflict_2 qt matches 1 unless score #placed_2 qt matches 1.. positioned ~640 ~ ~512 positioned over motion_blocking_no_leaves if block ~ ~ ~ air unless block ~ ~-1 ~ minecraft:water run function quiet_trace:install/place/2
execute positioned ~640 ~ ~512 run forceload remove ~-32 ~-32 ~31 ~31
execute positioned ~640 ~ ~256 run forceload add ~-32 ~-32 ~31 ~31
execute unless score #conflict_2 qt matches 1 unless score #placed_2 qt matches 1.. positioned ~640 ~ ~256 positioned over motion_blocking_no_leaves if block ~ ~ ~ air unless block ~ ~-1 ~ minecraft:water run function quiet_trace:install/place/2
execute positioned ~640 ~ ~256 run forceload remove ~-32 ~-32 ~31 ~31
execute positioned ~640 ~ ~640 run forceload add ~-32 ~-32 ~31 ~31
execute unless score #conflict_2 qt matches 1 unless score #placed_2 qt matches 1.. positioned ~640 ~ ~640 positioned over motion_blocking_no_leaves if block ~ ~ ~ air unless block ~ ~-1 ~ minecraft:water run function quiet_trace:install/place/2
execute positioned ~640 ~ ~640 run forceload remove ~-32 ~-32 ~31 ~31
execute positioned ~640 ~ ~128 run forceload add ~-32 ~-32 ~31 ~31
execute unless score #conflict_2 qt matches 1 unless score #placed_2 qt matches 1.. positioned ~640 ~ ~128 positioned over motion_blocking_no_leaves if block ~ ~ ~ air unless block ~ ~-1 ~ minecraft:water run function quiet_trace:install/place/2
execute positioned ~640 ~ ~128 run forceload remove ~-32 ~-32 ~31 ~31
