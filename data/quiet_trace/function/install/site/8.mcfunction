execute if score #conflict_8 qt matches 1 run return 0
# Dry-land only placement. If every candidate is water, do not create a floating structure.
execute positioned ~3292 ~ ~908 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_8 qt matches 1 unless score #placed_8 qt matches 1.. positioned ~3292 ~ ~908 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/8
execute positioned ~3292 ~ ~908 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~3292 ~ ~1036 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_8 qt matches 1 unless score #placed_8 qt matches 1.. positioned ~3292 ~ ~1036 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/8
execute positioned ~3292 ~ ~1036 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~3292 ~ ~780 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_8 qt matches 1 unless score #placed_8 qt matches 1.. positioned ~3292 ~ ~780 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/8
execute positioned ~3292 ~ ~780 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~3292 ~ ~1164 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_8 qt matches 1 unless score #placed_8 qt matches 1.. positioned ~3292 ~ ~1164 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/8
execute positioned ~3292 ~ ~1164 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~3292 ~ ~652 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_8 qt matches 1 unless score #placed_8 qt matches 1.. positioned ~3292 ~ ~652 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/8
execute positioned ~3292 ~ ~652 run forceload remove ~-64 ~-64 ~63 ~63

# ADAPTIVE SEARCH FAN: alternate east/west and north/south candidates around the intended route.
# Existing terrain probe rejects only the current candidate; later candidates continue automatically.
execute positioned ~3548 ~ ~1004 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_8 qt matches 1 unless score #placed_8 qt matches 1.. positioned ~3548 ~ ~1004 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/8
execute positioned ~3548 ~ ~1004 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~3036 ~ ~1132 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_8 qt matches 1 unless score #placed_8 qt matches 1.. positioned ~3036 ~ ~1132 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/8
execute positioned ~3036 ~ ~1132 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~3420 ~ ~684 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_8 qt matches 1 unless score #placed_8 qt matches 1.. positioned ~3420 ~ ~684 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/8
execute positioned ~3420 ~ ~684 run forceload remove ~-64 ~-64 ~63 ~63
execute positioned ~2908 ~ ~812 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_8 qt matches 1 unless score #placed_8 qt matches 1.. positioned ~2908 ~ ~812 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/8
execute positioned ~2908 ~ ~812 run forceload remove ~-64 ~-64 ~63 ~63
