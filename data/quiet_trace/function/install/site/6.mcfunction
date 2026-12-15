execute if score #nc_enabled qt matches 1 run return run function quiet_trace:geography/north_cut/start
execute if score #conflict_6 qt matches 1 run return 0
# Dry-land only placement. If every candidate is water, do not create a floating structure.
execute positioned ~2212 ~ ~824 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_6 qt matches 1 unless score #placed_6 qt matches 1.. positioned ~2212 ~ ~824 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/6
execute positioned ~2212 ~ ~824 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~2212 ~ ~952 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_6 qt matches 1 unless score #placed_6 qt matches 1.. positioned ~2212 ~ ~952 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/6
execute positioned ~2212 ~ ~952 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~2212 ~ ~696 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_6 qt matches 1 unless score #placed_6 qt matches 1.. positioned ~2212 ~ ~696 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/6
execute positioned ~2212 ~ ~696 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~2212 ~ ~1080 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_6 qt matches 1 unless score #placed_6 qt matches 1.. positioned ~2212 ~ ~1080 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/6
execute positioned ~2212 ~ ~1080 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~2212 ~ ~568 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_6 qt matches 1 unless score #placed_6 qt matches 1.. positioned ~2212 ~ ~568 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/6
execute positioned ~2212 ~ ~568 run forceload remove ~-64 ~-64 ~63 ~63

# ADAPTIVE SEARCH FAN: alternate east/west and north/south candidates around the intended route.
# Existing terrain probe rejects only the current candidate; later candidates continue automatically.
execute positioned ~2468 ~ ~920 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_6 qt matches 1 unless score #placed_6 qt matches 1.. positioned ~2468 ~ ~920 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/6
execute positioned ~2468 ~ ~920 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~1956 ~ ~1048 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_6 qt matches 1 unless score #placed_6 qt matches 1.. positioned ~1956 ~ ~1048 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/6
execute positioned ~1956 ~ ~1048 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~2340 ~ ~600 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_6 qt matches 1 unless score #placed_6 qt matches 1.. positioned ~2340 ~ ~600 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/6
execute positioned ~2340 ~ ~600 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~1828 ~ ~728 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_6 qt matches 1 unless score #placed_6 qt matches 1.. positioned ~1828 ~ ~728 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/6
execute positioned ~1828 ~ ~728 run forceload remove ~-64 ~-64 ~63 ~63
