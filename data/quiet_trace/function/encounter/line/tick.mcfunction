# New build only. Run as the quarry marker at its aligned block centre.
execute unless block ~-21 ~-11 ~-2 minecraft:stone_button[powered=true] run scoreboard players set #lz_key qt 0
execute if score #line_phase qt matches 0 unless score #lz_key qt matches 1 if block ~-21 ~-11 ~-2 minecraft:stone_button[powered=true] run function quiet_trace:encounter/line/call
execute unless score #line_phase qt matches 1..4 run return 0
execute unless score #lz_active qt matches 1 run return 0
# Recovery must also work if only the marker chunk stays loaded.
execute unless function quiet_trace:encounter/line/loaded run return run function quiet_trace:encounter/line/fault
scoreboard players set #line_lease qt 0
scoreboard players set #lz_found qt 0
execute as @e[type=minecraft:minecart,tag=qt_lz_trolley,distance=..34] run scoreboard players add #lz_found qt 1
execute unless score #lz_found qt matches 1 run return run function quiet_trace:encounter/line/fault
execute as @e[type=minecraft:minecart,tag=qt_lz_trolley,distance=..34] unless score @s qt = #line_id qt run return run function quiet_trace:encounter/line/fault
execute as @e[type=minecraft:minecart,tag=qt_lz_trolley,distance=..34] if score @s qt = #line_id qt run function quiet_trace:encounter/line/ride
