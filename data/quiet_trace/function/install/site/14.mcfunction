execute if score #conflict_14 qt matches 1 run return 0
# Stage 14 — begin the connected railway at Crossroads, east of the Listening Place surface access.
execute unless score #placed_14 qt matches 1.. run scoreboard players set #candidate_z_idx qt 1
execute unless score #placed_14 qt matches 1.. as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s positioned ~960 ~ ~0 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_14 qt matches 1 unless score #placed_14 qt matches 1.. as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s positioned ~960 ~ ~0 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/14
execute as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s positioned ~960 ~ ~0 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_14 qt matches 1.. if score #candidate_z_idx qt matches 1 as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s positioned ~960 ~ ~0 run forceload add ~ ~
execute unless score #placed_14 qt matches 1.. run scoreboard players set #candidate_z_idx qt 2
execute unless score #placed_14 qt matches 1.. as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s positioned ~1088 ~ ~32 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_14 qt matches 1 unless score #placed_14 qt matches 1.. as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s positioned ~1088 ~ ~32 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/14
execute as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s positioned ~1088 ~ ~32 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_14 qt matches 1.. if score #candidate_z_idx qt matches 2 as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s positioned ~1088 ~ ~32 run forceload add ~ ~
execute unless score #placed_14 qt matches 1.. run scoreboard players set #candidate_z_idx qt 3
execute unless score #placed_14 qt matches 1.. as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s positioned ~1216 ~ ~-32 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_14 qt matches 1 unless score #placed_14 qt matches 1.. as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s positioned ~1216 ~ ~-32 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/14
execute as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s positioned ~1216 ~ ~-32 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_14 qt matches 1.. if score #candidate_z_idx qt matches 3 as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s positioned ~1216 ~ ~-32 run forceload add ~ ~
execute unless score #placed_14 qt matches 1.. run scoreboard players set #candidate_z_idx qt 4
execute unless score #placed_14 qt matches 1.. as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s positioned ~1344 ~ ~64 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_14 qt matches 1 unless score #placed_14 qt matches 1.. as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s positioned ~1344 ~ ~64 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/14
execute as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s positioned ~1344 ~ ~64 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_14 qt matches 1.. if score #candidate_z_idx qt matches 4 as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s positioned ~1344 ~ ~64 run forceload add ~ ~
execute unless score #placed_14 qt matches 1.. run scoreboard players set #candidate_z_idx qt 5
execute unless score #placed_14 qt matches 1.. as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s positioned ~1472 ~ ~-64 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_14 qt matches 1 unless score #placed_14 qt matches 1.. as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s positioned ~1472 ~ ~-64 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/14
execute as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s positioned ~1472 ~ ~-64 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_14 qt matches 1.. if score #candidate_z_idx qt matches 5 as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s positioned ~1472 ~ ~-64 run forceload add ~ ~
execute if score #placed_14 qt matches 1.. at @s run forceload remove ~ ~
