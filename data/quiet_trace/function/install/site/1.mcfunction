execute if score #conflict_1 qt matches 1 run return 0
# Dry-land only placement. If every candidate is water, do not create a floating structure.
execute positioned ~320 ~ ~192 run forceload add ~-32 ~-32 ~31 ~31
execute unless score #conflict_1 qt matches 1 unless score #placed_1 qt matches 1.. positioned ~320 ~ ~192 positioned over motion_blocking_no_leaves if block ~ ~ ~ air unless block ~ ~-1 ~ minecraft:water run function quiet_trace:install/place/1
execute positioned ~320 ~ ~192 run forceload remove ~-32 ~-32 ~31 ~31
execute positioned ~320 ~ ~320 run forceload add ~-32 ~-32 ~31 ~31
execute unless score #conflict_1 qt matches 1 unless score #placed_1 qt matches 1.. positioned ~320 ~ ~320 positioned over motion_blocking_no_leaves if block ~ ~ ~ air unless block ~ ~-1 ~ minecraft:water run function quiet_trace:install/place/1
execute positioned ~320 ~ ~320 run forceload remove ~-32 ~-32 ~31 ~31
execute positioned ~320 ~ ~64 run forceload add ~-32 ~-32 ~31 ~31
execute unless score #conflict_1 qt matches 1 unless score #placed_1 qt matches 1.. positioned ~320 ~ ~64 positioned over motion_blocking_no_leaves if block ~ ~ ~ air unless block ~ ~-1 ~ minecraft:water run function quiet_trace:install/place/1
execute positioned ~320 ~ ~64 run forceload remove ~-32 ~-32 ~31 ~31
execute positioned ~320 ~ ~448 run forceload add ~-32 ~-32 ~31 ~31
execute unless score #conflict_1 qt matches 1 unless score #placed_1 qt matches 1.. positioned ~320 ~ ~448 positioned over motion_blocking_no_leaves if block ~ ~ ~ air unless block ~ ~-1 ~ minecraft:water run function quiet_trace:install/place/1
execute positioned ~320 ~ ~448 run forceload remove ~-32 ~-32 ~31 ~31
execute positioned ~320 ~ ~-64 run forceload add ~-32 ~-32 ~31 ~31
execute unless score #conflict_1 qt matches 1 unless score #placed_1 qt matches 1.. positioned ~320 ~ ~-64 positioned over motion_blocking_no_leaves if block ~ ~ ~ air unless block ~ ~-1 ~ minecraft:water run function quiet_trace:install/place/1
execute positioned ~320 ~ ~-64 run forceload remove ~-32 ~-32 ~31 ~31
