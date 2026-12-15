execute if score #conflict_9 qt matches 1 run return 0
# Dry-land only placement. If every candidate is water, do not create a floating structure.
execute positioned ~2192 ~ ~1928 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_9 qt matches 1 unless score #placed_9 qt matches 1.. positioned ~2192 ~ ~1928 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/9
execute positioned ~2192 ~ ~1928 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~2192 ~ ~2056 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_9 qt matches 1 unless score #placed_9 qt matches 1.. positioned ~2192 ~ ~2056 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/9
execute positioned ~2192 ~ ~2056 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~2192 ~ ~1800 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_9 qt matches 1 unless score #placed_9 qt matches 1.. positioned ~2192 ~ ~1800 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/9
execute positioned ~2192 ~ ~1800 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~2192 ~ ~2184 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_9 qt matches 1 unless score #placed_9 qt matches 1.. positioned ~2192 ~ ~2184 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/9
execute positioned ~2192 ~ ~2184 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~2192 ~ ~1672 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_9 qt matches 1 unless score #placed_9 qt matches 1.. positioned ~2192 ~ ~1672 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/9
execute positioned ~2192 ~ ~1672 run forceload remove ~-64 ~-64 ~63 ~63

# ADAPTIVE SEARCH FAN: alternate east/west and north/south candidates around the intended route.
# Existing terrain probe rejects only the current candidate; later candidates continue automatically.
execute positioned ~2448 ~ ~2024 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_9 qt matches 1 unless score #placed_9 qt matches 1.. positioned ~2448 ~ ~2024 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/9
execute positioned ~2448 ~ ~2024 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~1936 ~ ~2152 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_9 qt matches 1 unless score #placed_9 qt matches 1.. positioned ~1936 ~ ~2152 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/9
execute positioned ~1936 ~ ~2152 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~2320 ~ ~1704 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_9 qt matches 1 unless score #placed_9 qt matches 1.. positioned ~2320 ~ ~1704 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/9
execute positioned ~2320 ~ ~1704 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~1808 ~ ~1832 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_9 qt matches 1 unless score #placed_9 qt matches 1.. positioned ~1808 ~ ~1832 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/9
execute positioned ~1808 ~ ~1832 run forceload remove ~-64 ~-64 ~63 ~63
