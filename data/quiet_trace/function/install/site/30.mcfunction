execute if score #conflict_30 qt matches 1 run return 0
# STAGE 30: surface finale site mirror_observatory; keep the same surface datum and dry route.
execute store result score #prev_surface_y qt run data get entity @s Pos[1] 1
execute unless score #placed_30 qt matches 1.. run scoreboard players set #candidate_distance qt 800
execute unless score #placed_30 qt matches 1.. positioned ~800 ~ ~ run forceload add ~-48 ~-32 ~48 ~32
execute unless score #conflict_30 qt matches 1 unless score #placed_30 qt matches 1.. positioned ~800 ~ ~ positioned over motion_blocking_no_leaves run function quiet_trace:install/check_surface/30
execute positioned ~800 ~ ~ run forceload remove ~-48 ~-32 ~48 ~32
execute if score #placed_30 qt matches 1.. if score #candidate_distance qt matches 800 positioned ~800 ~ ~ run forceload add ~ ~
execute unless score #placed_30 qt matches 1.. run scoreboard players set #candidate_distance qt 928
execute unless score #placed_30 qt matches 1.. positioned ~928 ~ ~ run forceload add ~-48 ~-32 ~48 ~32
execute unless score #conflict_30 qt matches 1 unless score #placed_30 qt matches 1.. positioned ~928 ~ ~ positioned over motion_blocking_no_leaves run function quiet_trace:install/check_surface/30
execute positioned ~928 ~ ~ run forceload remove ~-48 ~-32 ~48 ~32
execute if score #placed_30 qt matches 1.. if score #candidate_distance qt matches 928 positioned ~928 ~ ~ run forceload add ~ ~
execute unless score #placed_30 qt matches 1.. run scoreboard players set #candidate_distance qt 1056
execute unless score #placed_30 qt matches 1.. positioned ~1056 ~ ~ run forceload add ~-48 ~-32 ~48 ~32
execute unless score #conflict_30 qt matches 1 unless score #placed_30 qt matches 1.. positioned ~1056 ~ ~ positioned over motion_blocking_no_leaves run function quiet_trace:install/check_surface/30
execute positioned ~1056 ~ ~ run forceload remove ~-48 ~-32 ~48 ~32
execute if score #placed_30 qt matches 1.. if score #candidate_distance qt matches 1056 positioned ~1056 ~ ~ run forceload add ~ ~
execute unless score #placed_30 qt matches 1.. run scoreboard players set #candidate_distance qt 1184
execute unless score #placed_30 qt matches 1.. positioned ~1184 ~ ~ run forceload add ~-48 ~-32 ~48 ~32
execute unless score #conflict_30 qt matches 1 unless score #placed_30 qt matches 1.. positioned ~1184 ~ ~ positioned over motion_blocking_no_leaves run function quiet_trace:install/check_surface/30
execute positioned ~1184 ~ ~ run forceload remove ~-48 ~-32 ~48 ~32
execute if score #placed_30 qt matches 1.. if score #candidate_distance qt matches 1184 positioned ~1184 ~ ~ run forceload add ~ ~
execute unless score #placed_30 qt matches 1.. run scoreboard players set #candidate_distance qt 1312
execute unless score #placed_30 qt matches 1.. positioned ~1312 ~ ~ run forceload add ~-48 ~-32 ~48 ~32
execute unless score #conflict_30 qt matches 1 unless score #placed_30 qt matches 1.. positioned ~1312 ~ ~ positioned over motion_blocking_no_leaves run function quiet_trace:install/check_surface/30
execute positioned ~1312 ~ ~ run forceload remove ~-48 ~-32 ~48 ~32
execute if score #placed_30 qt matches 1.. if score #candidate_distance qt matches 1312 positioned ~1312 ~ ~ run forceload add ~ ~
execute unless score #placed_30 qt matches 1.. run scoreboard players set #candidate_distance qt 1440
execute unless score #placed_30 qt matches 1.. positioned ~1440 ~ ~ run forceload add ~-48 ~-32 ~48 ~32
execute unless score #conflict_30 qt matches 1 unless score #placed_30 qt matches 1.. positioned ~1440 ~ ~ positioned over motion_blocking_no_leaves run function quiet_trace:install/check_surface/30
execute positioned ~1440 ~ ~ run forceload remove ~-48 ~-32 ~48 ~32
execute if score #placed_30 qt matches 1.. if score #candidate_distance qt matches 1440 positioned ~1440 ~ ~ run forceload add ~ ~
execute unless score #placed_30 qt matches 1.. run scoreboard players set #candidate_distance qt 1568
execute unless score #placed_30 qt matches 1.. positioned ~1568 ~ ~ run forceload add ~-48 ~-32 ~48 ~32
execute unless score #conflict_30 qt matches 1 unless score #placed_30 qt matches 1.. positioned ~1568 ~ ~ positioned over motion_blocking_no_leaves run function quiet_trace:install/check_surface/30
execute positioned ~1568 ~ ~ run forceload remove ~-48 ~-32 ~48 ~32
execute if score #placed_30 qt matches 1.. if score #candidate_distance qt matches 1568 positioned ~1568 ~ ~ run forceload add ~ ~
execute unless score #placed_30 qt matches 1.. run scoreboard players set #candidate_distance qt 1696
execute unless score #placed_30 qt matches 1.. positioned ~1696 ~ ~ run forceload add ~-48 ~-32 ~48 ~32
execute unless score #conflict_30 qt matches 1 unless score #placed_30 qt matches 1.. positioned ~1696 ~ ~ positioned over motion_blocking_no_leaves run function quiet_trace:install/check_surface/30
execute positioned ~1696 ~ ~ run forceload remove ~-48 ~-32 ~48 ~32
execute if score #placed_30 qt matches 1.. if score #candidate_distance qt matches 1696 positioned ~1696 ~ ~ run forceload add ~ ~
execute unless score #placed_30 qt matches 1.. run scoreboard players set #candidate_distance qt 1824
execute unless score #placed_30 qt matches 1.. positioned ~1824 ~ ~ run forceload add ~-48 ~-32 ~48 ~32
execute unless score #conflict_30 qt matches 1 unless score #placed_30 qt matches 1.. positioned ~1824 ~ ~ positioned over motion_blocking_no_leaves run function quiet_trace:install/check_surface/30
execute positioned ~1824 ~ ~ run forceload remove ~-48 ~-32 ~48 ~32
execute if score #placed_30 qt matches 1.. if score #candidate_distance qt matches 1824 positioned ~1824 ~ ~ run forceload add ~ ~
execute if score #placed_30 qt matches 1.. at @s run forceload remove ~ ~
