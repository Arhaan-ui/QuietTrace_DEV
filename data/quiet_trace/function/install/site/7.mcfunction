execute if score #conflict_7 qt matches 1 run return 0
# Dry-land only placement. If every candidate is water, do not create a floating structure.
execute positioned ~2712 ~ ~308 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_7 qt matches 1 unless score #placed_7 qt matches 1.. positioned ~2712 ~ ~308 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/7
execute positioned ~2712 ~ ~308 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~2712 ~ ~436 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_7 qt matches 1 unless score #placed_7 qt matches 1.. positioned ~2712 ~ ~436 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/7
execute positioned ~2712 ~ ~436 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~2712 ~ ~180 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_7 qt matches 1 unless score #placed_7 qt matches 1.. positioned ~2712 ~ ~180 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/7
execute positioned ~2712 ~ ~180 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~2712 ~ ~564 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_7 qt matches 1 unless score #placed_7 qt matches 1.. positioned ~2712 ~ ~564 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/7
execute positioned ~2712 ~ ~564 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~2712 ~ ~52 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_7 qt matches 1 unless score #placed_7 qt matches 1.. positioned ~2712 ~ ~52 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/7
execute positioned ~2712 ~ ~52 run forceload remove ~-64 ~-64 ~63 ~63

# ADAPTIVE SEARCH FAN: alternate east/west and north/south candidates around the intended route.
# Existing terrain probe rejects only the current candidate; later candidates continue automatically.
execute positioned ~2968 ~ ~404 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_7 qt matches 1 unless score #placed_7 qt matches 1.. positioned ~2968 ~ ~404 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/7
execute positioned ~2968 ~ ~404 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~2456 ~ ~532 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_7 qt matches 1 unless score #placed_7 qt matches 1.. positioned ~2456 ~ ~532 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/7
execute positioned ~2456 ~ ~532 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~2840 ~ ~84 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_7 qt matches 1 unless score #placed_7 qt matches 1.. positioned ~2840 ~ ~84 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/7
execute positioned ~2840 ~ ~84 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~2328 ~ ~212 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_7 qt matches 1 unless score #placed_7 qt matches 1.. positioned ~2328 ~ ~212 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/7
execute positioned ~2328 ~ ~212 run forceload remove ~-64 ~-64 ~63 ~63
