execute if score #conflict_25 qt matches 1 run return 0
# Stage 25: search east from qt_false_platform; same Z and exact underground rail Y are mandatory.
execute store result score #prev_rail_y qt run data get entity @s Pos[1] 1
execute unless score #placed_25 qt matches 1.. run scoreboard players set #candidate_distance qt 800
execute unless score #placed_25 qt matches 1.. positioned ~800 ~30 ~ run forceload add ~-48 ~-32 ~48 ~32
execute unless score #placed_25 qt matches 1.. positioned ~800 ~30 ~ run forceload add ~-8 ~-56 ~8 ~-28
execute unless score #conflict_25 qt matches 1 unless score #placed_25 qt matches 1.. positioned ~800 ~30 ~ positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/25
execute if score #candidate_distance qt matches 800 positioned ~800 ~30 ~ run forceload remove ~-48 ~-32 ~48 ~32
execute if score #candidate_distance qt matches 800 positioned ~800 ~30 ~ run forceload remove ~-8 ~-56 ~8 ~-28
execute if score #placed_25 qt matches 1.. if score #candidate_distance qt matches 800 positioned ~800 ~30 ~ run forceload add ~ ~
execute unless score #placed_25 qt matches 1.. run scoreboard players set #candidate_distance qt 928
execute unless score #placed_25 qt matches 1.. positioned ~928 ~30 ~ run forceload add ~-48 ~-32 ~48 ~32
execute unless score #placed_25 qt matches 1.. positioned ~928 ~30 ~ run forceload add ~-8 ~-56 ~8 ~-28
execute unless score #conflict_25 qt matches 1 unless score #placed_25 qt matches 1.. positioned ~928 ~30 ~ positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/25
execute if score #candidate_distance qt matches 928 positioned ~928 ~30 ~ run forceload remove ~-48 ~-32 ~48 ~32
execute if score #candidate_distance qt matches 928 positioned ~928 ~30 ~ run forceload remove ~-8 ~-56 ~8 ~-28
execute if score #placed_25 qt matches 1.. if score #candidate_distance qt matches 928 positioned ~928 ~30 ~ run forceload add ~ ~
execute unless score #placed_25 qt matches 1.. run scoreboard players set #candidate_distance qt 1056
execute unless score #placed_25 qt matches 1.. positioned ~1056 ~30 ~ run forceload add ~-48 ~-32 ~48 ~32
execute unless score #placed_25 qt matches 1.. positioned ~1056 ~30 ~ run forceload add ~-8 ~-56 ~8 ~-28
execute unless score #conflict_25 qt matches 1 unless score #placed_25 qt matches 1.. positioned ~1056 ~30 ~ positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/25
execute if score #candidate_distance qt matches 1056 positioned ~1056 ~30 ~ run forceload remove ~-48 ~-32 ~48 ~32
execute if score #candidate_distance qt matches 1056 positioned ~1056 ~30 ~ run forceload remove ~-8 ~-56 ~8 ~-28
execute if score #placed_25 qt matches 1.. if score #candidate_distance qt matches 1056 positioned ~1056 ~30 ~ run forceload add ~ ~
execute unless score #placed_25 qt matches 1.. run scoreboard players set #candidate_distance qt 1184
execute unless score #placed_25 qt matches 1.. positioned ~1184 ~30 ~ run forceload add ~-48 ~-32 ~48 ~32
execute unless score #placed_25 qt matches 1.. positioned ~1184 ~30 ~ run forceload add ~-8 ~-56 ~8 ~-28
execute unless score #conflict_25 qt matches 1 unless score #placed_25 qt matches 1.. positioned ~1184 ~30 ~ positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/25
execute if score #candidate_distance qt matches 1184 positioned ~1184 ~30 ~ run forceload remove ~-48 ~-32 ~48 ~32
execute if score #candidate_distance qt matches 1184 positioned ~1184 ~30 ~ run forceload remove ~-8 ~-56 ~8 ~-28
execute if score #placed_25 qt matches 1.. if score #candidate_distance qt matches 1184 positioned ~1184 ~30 ~ run forceload add ~ ~
execute unless score #placed_25 qt matches 1.. run scoreboard players set #candidate_distance qt 1312
execute unless score #placed_25 qt matches 1.. positioned ~1312 ~30 ~ run forceload add ~-48 ~-32 ~48 ~32
execute unless score #placed_25 qt matches 1.. positioned ~1312 ~30 ~ run forceload add ~-8 ~-56 ~8 ~-28
execute unless score #conflict_25 qt matches 1 unless score #placed_25 qt matches 1.. positioned ~1312 ~30 ~ positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/25
execute if score #candidate_distance qt matches 1312 positioned ~1312 ~30 ~ run forceload remove ~-48 ~-32 ~48 ~32
execute if score #candidate_distance qt matches 1312 positioned ~1312 ~30 ~ run forceload remove ~-8 ~-56 ~8 ~-28
execute if score #placed_25 qt matches 1.. if score #candidate_distance qt matches 1312 positioned ~1312 ~30 ~ run forceload add ~ ~
execute unless score #placed_25 qt matches 1.. run scoreboard players set #candidate_distance qt 1440
execute unless score #placed_25 qt matches 1.. positioned ~1440 ~30 ~ run forceload add ~-48 ~-32 ~48 ~32
execute unless score #placed_25 qt matches 1.. positioned ~1440 ~30 ~ run forceload add ~-8 ~-56 ~8 ~-28
execute unless score #conflict_25 qt matches 1 unless score #placed_25 qt matches 1.. positioned ~1440 ~30 ~ positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/25
execute if score #candidate_distance qt matches 1440 positioned ~1440 ~30 ~ run forceload remove ~-48 ~-32 ~48 ~32
execute if score #candidate_distance qt matches 1440 positioned ~1440 ~30 ~ run forceload remove ~-8 ~-56 ~8 ~-28
execute if score #placed_25 qt matches 1.. if score #candidate_distance qt matches 1440 positioned ~1440 ~30 ~ run forceload add ~ ~
execute unless score #placed_25 qt matches 1.. run scoreboard players set #candidate_distance qt 1568
execute unless score #placed_25 qt matches 1.. positioned ~1568 ~30 ~ run forceload add ~-48 ~-32 ~48 ~32
execute unless score #placed_25 qt matches 1.. positioned ~1568 ~30 ~ run forceload add ~-8 ~-56 ~8 ~-28
execute unless score #conflict_25 qt matches 1 unless score #placed_25 qt matches 1.. positioned ~1568 ~30 ~ positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/25
execute if score #candidate_distance qt matches 1568 positioned ~1568 ~30 ~ run forceload remove ~-48 ~-32 ~48 ~32
execute if score #candidate_distance qt matches 1568 positioned ~1568 ~30 ~ run forceload remove ~-8 ~-56 ~8 ~-28
execute if score #placed_25 qt matches 1.. if score #candidate_distance qt matches 1568 positioned ~1568 ~30 ~ run forceload add ~ ~
execute unless score #placed_25 qt matches 1.. run scoreboard players set #candidate_distance qt 1696
execute unless score #placed_25 qt matches 1.. positioned ~1696 ~30 ~ run forceload add ~-48 ~-32 ~48 ~32
execute unless score #placed_25 qt matches 1.. positioned ~1696 ~30 ~ run forceload add ~-8 ~-56 ~8 ~-28
execute unless score #conflict_25 qt matches 1 unless score #placed_25 qt matches 1.. positioned ~1696 ~30 ~ positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/25
execute if score #candidate_distance qt matches 1696 positioned ~1696 ~30 ~ run forceload remove ~-48 ~-32 ~48 ~32
execute if score #candidate_distance qt matches 1696 positioned ~1696 ~30 ~ run forceload remove ~-8 ~-56 ~8 ~-28
execute if score #placed_25 qt matches 1.. if score #candidate_distance qt matches 1696 positioned ~1696 ~30 ~ run forceload add ~ ~
execute unless score #placed_25 qt matches 1.. run scoreboard players set #candidate_distance qt 1824
execute unless score #placed_25 qt matches 1.. positioned ~1824 ~30 ~ run forceload add ~-48 ~-32 ~48 ~32
execute unless score #placed_25 qt matches 1.. positioned ~1824 ~30 ~ run forceload add ~-8 ~-56 ~8 ~-28
execute unless score #conflict_25 qt matches 1 unless score #placed_25 qt matches 1.. positioned ~1824 ~30 ~ positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/25
execute if score #candidate_distance qt matches 1824 positioned ~1824 ~30 ~ run forceload remove ~-48 ~-32 ~48 ~32
execute if score #candidate_distance qt matches 1824 positioned ~1824 ~30 ~ run forceload remove ~-8 ~-56 ~8 ~-28
execute if score #placed_25 qt matches 1.. if score #candidate_distance qt matches 1824 positioned ~1824 ~30 ~ run forceload add ~ ~
execute if score #placed_25 qt matches 1.. at @s run forceload remove ~ ~
