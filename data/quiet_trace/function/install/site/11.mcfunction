execute if score #conflict_11 qt matches 1 run return 0
# Dry-land only placement. If every candidate is water, do not create a floating structure.
execute positioned ~3932 ~ ~1728 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_11 qt matches 1 unless score #placed_11 qt matches 1.. positioned ~3932 ~ ~1728 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/11
execute positioned ~3932 ~ ~1728 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~3932 ~ ~1856 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_11 qt matches 1 unless score #placed_11 qt matches 1.. positioned ~3932 ~ ~1856 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/11
execute positioned ~3932 ~ ~1856 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~3932 ~ ~1600 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_11 qt matches 1 unless score #placed_11 qt matches 1.. positioned ~3932 ~ ~1600 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/11
execute positioned ~3932 ~ ~1600 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~3932 ~ ~1984 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_11 qt matches 1 unless score #placed_11 qt matches 1.. positioned ~3932 ~ ~1984 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/11
execute positioned ~3932 ~ ~1984 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~3932 ~ ~1472 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_11 qt matches 1 unless score #placed_11 qt matches 1.. positioned ~3932 ~ ~1472 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/11
execute positioned ~3932 ~ ~1472 run forceload remove ~-64 ~-64 ~63 ~63

# ADAPTIVE SEARCH FAN: alternate east/west and north/south candidates around the intended route.
# Existing terrain probe rejects only the current candidate; later candidates continue automatically.
execute positioned ~4188 ~ ~1824 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_11 qt matches 1 unless score #placed_11 qt matches 1.. positioned ~4188 ~ ~1824 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/11
execute positioned ~4188 ~ ~1824 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~3676 ~ ~1952 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_11 qt matches 1 unless score #placed_11 qt matches 1.. positioned ~3676 ~ ~1952 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/11
execute positioned ~3676 ~ ~1952 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~4060 ~ ~1504 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_11 qt matches 1 unless score #placed_11 qt matches 1.. positioned ~4060 ~ ~1504 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/11
execute positioned ~4060 ~ ~1504 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~3548 ~ ~1632 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_11 qt matches 1 unless score #placed_11 qt matches 1.. positioned ~3548 ~ ~1632 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/11
execute positioned ~3548 ~ ~1632 run forceload remove ~-64 ~-64 ~63 ~63
