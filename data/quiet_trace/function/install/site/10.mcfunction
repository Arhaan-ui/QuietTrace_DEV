execute if score #placed_10 qt matches 1.. run return 0
execute if score #conflict_10 qt matches 1 run return 0
# Dry-land only placement. If every candidate is water, do not create a floating structure.
execute positioned ~3092 ~ ~2588 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_10 qt matches 1 unless score #placed_10 qt matches 1.. positioned ~3092 ~ ~2588 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/10
execute positioned ~3092 ~ ~2588 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_10 qt matches 1.. run return 0
execute positioned ~3092 ~ ~2716 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_10 qt matches 1 unless score #placed_10 qt matches 1.. positioned ~3092 ~ ~2716 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/10
execute positioned ~3092 ~ ~2716 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_10 qt matches 1.. run return 0
execute positioned ~3092 ~ ~2460 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_10 qt matches 1 unless score #placed_10 qt matches 1.. positioned ~3092 ~ ~2460 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/10
execute positioned ~3092 ~ ~2460 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_10 qt matches 1.. run return 0
execute positioned ~3092 ~ ~2844 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_10 qt matches 1 unless score #placed_10 qt matches 1.. positioned ~3092 ~ ~2844 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/10
execute positioned ~3092 ~ ~2844 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_10 qt matches 1.. run return 0
execute positioned ~3092 ~ ~2332 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_10 qt matches 1 unless score #placed_10 qt matches 1.. positioned ~3092 ~ ~2332 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/10
execute positioned ~3092 ~ ~2332 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_10 qt matches 1.. run return 0

# ADAPTIVE SEARCH FAN: alternate east/west and north/south candidates around the intended route.
# Existing terrain probe rejects only the current candidate; later candidates continue automatically.
execute positioned ~3348 ~ ~2684 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_10 qt matches 1 unless score #placed_10 qt matches 1.. positioned ~3348 ~ ~2684 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/10
execute positioned ~3348 ~ ~2684 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_10 qt matches 1.. run return 0
execute positioned ~2836 ~ ~2812 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_10 qt matches 1 unless score #placed_10 qt matches 1.. positioned ~2836 ~ ~2812 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/10
execute positioned ~2836 ~ ~2812 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_10 qt matches 1.. run return 0
execute positioned ~3220 ~ ~2364 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_10 qt matches 1 unless score #placed_10 qt matches 1.. positioned ~3220 ~ ~2364 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/10
execute positioned ~3220 ~ ~2364 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_10 qt matches 1.. run return 0
execute positioned ~2708 ~ ~2492 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_10 qt matches 1 unless score #placed_10 qt matches 1.. positioned ~2708 ~ ~2492 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/10
execute positioned ~2708 ~ ~2492 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_10 qt matches 1.. run return 0
