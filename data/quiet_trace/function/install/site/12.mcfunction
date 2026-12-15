execute if score #placed_12 qt matches 1.. run return 0
execute if score #conflict_12 qt matches 1 run return 0
# Dry-land only placement. If every candidate is water, do not create a floating structure.
execute positioned ~4612 ~ ~3028 run forceload add ~-32 ~-32 ~31 ~31
execute unless score #conflict_12 qt matches 1 unless score #placed_12 qt matches 1.. positioned ~4612 ~ ~3028 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/12
execute positioned ~4612 ~ ~3028 run forceload remove ~-32 ~-32 ~31 ~31
execute if score #placed_12 qt matches 1.. run return 0
execute positioned ~4612 ~ ~3156 run forceload add ~-32 ~-32 ~31 ~31
execute unless score #conflict_12 qt matches 1 unless score #placed_12 qt matches 1.. positioned ~4612 ~ ~3156 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/12
execute positioned ~4612 ~ ~3156 run forceload remove ~-32 ~-32 ~31 ~31
execute if score #placed_12 qt matches 1.. run return 0
execute positioned ~4612 ~ ~2900 run forceload add ~-32 ~-32 ~31 ~31
execute unless score #conflict_12 qt matches 1 unless score #placed_12 qt matches 1.. positioned ~4612 ~ ~2900 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/12
execute positioned ~4612 ~ ~2900 run forceload remove ~-32 ~-32 ~31 ~31
execute if score #placed_12 qt matches 1.. run return 0
execute positioned ~4612 ~ ~3284 run forceload add ~-32 ~-32 ~31 ~31
execute unless score #conflict_12 qt matches 1 unless score #placed_12 qt matches 1.. positioned ~4612 ~ ~3284 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/12
execute positioned ~4612 ~ ~3284 run forceload remove ~-32 ~-32 ~31 ~31
execute if score #placed_12 qt matches 1.. run return 0
execute positioned ~4612 ~ ~2772 run forceload add ~-32 ~-32 ~31 ~31
execute unless score #conflict_12 qt matches 1 unless score #placed_12 qt matches 1.. positioned ~4612 ~ ~2772 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/12
execute positioned ~4612 ~ ~2772 run forceload remove ~-32 ~-32 ~31 ~31
execute if score #placed_12 qt matches 1.. run return 0

# ADAPTIVE SEARCH FAN: alternate east/west and north/south candidates around the intended route.
# Existing terrain probe rejects only the current candidate; later candidates continue automatically.
execute positioned ~4868 ~ ~3124 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_12 qt matches 1 unless score #placed_12 qt matches 1.. positioned ~4868 ~ ~3124 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/12
execute positioned ~4868 ~ ~3124 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_12 qt matches 1.. run return 0
execute positioned ~4356 ~ ~3252 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_12 qt matches 1 unless score #placed_12 qt matches 1.. positioned ~4356 ~ ~3252 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/12
execute positioned ~4356 ~ ~3252 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_12 qt matches 1.. run return 0
execute positioned ~4740 ~ ~2804 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_12 qt matches 1 unless score #placed_12 qt matches 1.. positioned ~4740 ~ ~2804 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/12
execute positioned ~4740 ~ ~2804 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_12 qt matches 1.. run return 0
execute positioned ~4228 ~ ~2932 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_12 qt matches 1 unless score #placed_12 qt matches 1.. positioned ~4228 ~ ~2932 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/12
execute positioned ~4228 ~ ~2932 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_12 qt matches 1.. run return 0
