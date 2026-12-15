execute if score #conflict_5 qt matches 1 run return 0
# Dry-land only placement. If every candidate is water, do not create a floating structure.
execute positioned ~1692 ~ ~800 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_5 qt matches 1 unless score #placed_5 qt matches 1.. positioned ~1692 ~ ~800 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/5
execute positioned ~1692 ~ ~800 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~1692 ~ ~928 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_5 qt matches 1 unless score #placed_5 qt matches 1.. positioned ~1692 ~ ~928 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/5
execute positioned ~1692 ~ ~928 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~1692 ~ ~672 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_5 qt matches 1 unless score #placed_5 qt matches 1.. positioned ~1692 ~ ~672 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/5
execute positioned ~1692 ~ ~672 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~1692 ~ ~1056 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_5 qt matches 1 unless score #placed_5 qt matches 1.. positioned ~1692 ~ ~1056 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/5
execute positioned ~1692 ~ ~1056 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~1692 ~ ~544 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_5 qt matches 1 unless score #placed_5 qt matches 1.. positioned ~1692 ~ ~544 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/5
execute positioned ~1692 ~ ~544 run forceload remove ~-64 ~-64 ~63 ~63

# ADAPTIVE SEARCH FAN: alternate east/west and north/south candidates around the intended route.
# Existing terrain probe rejects only the current candidate; later candidates continue automatically.
execute positioned ~1948 ~ ~896 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_5 qt matches 1 unless score #placed_5 qt matches 1.. positioned ~1948 ~ ~896 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/5
execute positioned ~1948 ~ ~896 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~1436 ~ ~1024 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_5 qt matches 1 unless score #placed_5 qt matches 1.. positioned ~1436 ~ ~1024 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/5
execute positioned ~1436 ~ ~1024 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~1820 ~ ~576 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_5 qt matches 1 unless score #placed_5 qt matches 1.. positioned ~1820 ~ ~576 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/5
execute positioned ~1820 ~ ~576 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~1308 ~ ~704 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_5 qt matches 1 unless score #placed_5 qt matches 1.. positioned ~1308 ~ ~704 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/5
execute positioned ~1308 ~ ~704 run forceload remove ~-64 ~-64 ~63 ~63
