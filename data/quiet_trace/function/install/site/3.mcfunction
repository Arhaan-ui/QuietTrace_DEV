execute if score #conflict_3 qt matches 1 run return 0
# Dry-land only placement. If every candidate is water, do not create a floating structure.
execute positioned ~960 ~ ~576 run forceload add ~-32 ~-32 ~31 ~31
execute unless score #conflict_3 qt matches 1 unless score #placed_3 qt matches 1.. positioned ~960 ~ ~576 positioned over motion_blocking_no_leaves if block ~ ~ ~ air unless block ~ ~-1 ~ minecraft:water run function quiet_trace:install/place/3
execute positioned ~960 ~ ~576 run forceload remove ~-32 ~-32 ~31 ~31
execute positioned ~960 ~ ~704 run forceload add ~-32 ~-32 ~31 ~31
execute unless score #conflict_3 qt matches 1 unless score #placed_3 qt matches 1.. positioned ~960 ~ ~704 positioned over motion_blocking_no_leaves if block ~ ~ ~ air unless block ~ ~-1 ~ minecraft:water run function quiet_trace:install/place/3
execute positioned ~960 ~ ~704 run forceload remove ~-32 ~-32 ~31 ~31
execute positioned ~960 ~ ~448 run forceload add ~-32 ~-32 ~31 ~31
execute unless score #conflict_3 qt matches 1 unless score #placed_3 qt matches 1.. positioned ~960 ~ ~448 positioned over motion_blocking_no_leaves if block ~ ~ ~ air unless block ~ ~-1 ~ minecraft:water run function quiet_trace:install/place/3
execute positioned ~960 ~ ~448 run forceload remove ~-32 ~-32 ~31 ~31
execute positioned ~960 ~ ~832 run forceload add ~-32 ~-32 ~31 ~31
execute unless score #conflict_3 qt matches 1 unless score #placed_3 qt matches 1.. positioned ~960 ~ ~832 positioned over motion_blocking_no_leaves if block ~ ~ ~ air unless block ~ ~-1 ~ minecraft:water run function quiet_trace:install/place/3
execute positioned ~960 ~ ~832 run forceload remove ~-32 ~-32 ~31 ~31
execute positioned ~960 ~ ~320 run forceload add ~-32 ~-32 ~31 ~31
execute unless score #conflict_3 qt matches 1 unless score #placed_3 qt matches 1.. positioned ~960 ~ ~320 positioned over motion_blocking_no_leaves if block ~ ~ ~ air unless block ~ ~-1 ~ minecraft:water run function quiet_trace:install/place/3
execute positioned ~960 ~ ~320 run forceload remove ~-32 ~-32 ~31 ~31
