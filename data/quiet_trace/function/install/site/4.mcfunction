execute if score #conflict_4 qt matches 1 run return 0
# Dry-land only placement. If every candidate is water, do not create a floating structure.
execute positioned ~1280 ~ ~768 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_4 qt matches 1 unless score #placed_4 qt matches 1.. positioned ~1280 ~ ~768 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/4
execute positioned ~1280 ~ ~768 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~1280 ~ ~896 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_4 qt matches 1 unless score #placed_4 qt matches 1.. positioned ~1280 ~ ~896 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/4
execute positioned ~1280 ~ ~896 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~1280 ~ ~640 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_4 qt matches 1 unless score #placed_4 qt matches 1.. positioned ~1280 ~ ~640 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/4
execute positioned ~1280 ~ ~640 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~1280 ~ ~1024 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_4 qt matches 1 unless score #placed_4 qt matches 1.. positioned ~1280 ~ ~1024 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/4
execute positioned ~1280 ~ ~1024 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~1280 ~ ~512 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_4 qt matches 1 unless score #placed_4 qt matches 1.. positioned ~1280 ~ ~512 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/4
execute positioned ~1280 ~ ~512 run forceload remove ~-64 ~-64 ~63 ~63

# ADAPTIVE SEARCH FAN: alternate east/west and north/south candidates around the intended route.
# Existing terrain probe rejects only the current candidate; later candidates continue automatically.
execute positioned ~1536 ~ ~864 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_4 qt matches 1 unless score #placed_4 qt matches 1.. positioned ~1536 ~ ~864 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/4
execute positioned ~1536 ~ ~864 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~1024 ~ ~992 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_4 qt matches 1 unless score #placed_4 qt matches 1.. positioned ~1024 ~ ~992 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/4
execute positioned ~1024 ~ ~992 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~1408 ~ ~544 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_4 qt matches 1 unless score #placed_4 qt matches 1.. positioned ~1408 ~ ~544 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/4
execute positioned ~1408 ~ ~544 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~896 ~ ~672 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_4 qt matches 1 unless score #placed_4 qt matches 1.. positioned ~896 ~ ~672 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/4
execute positioned ~896 ~ ~672 run forceload remove ~-64 ~-64 ~63 ~63
