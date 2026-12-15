scoreboard players add #lift_time qt 1
scoreboard players set #lift_count qt 0
scoreboard players set #lift_teal qt 0
execute if score #lift_phase qt matches 1 align xyz positioned ~16 ~1 ~-11 as @a[gamemode=survival,dx=4,dy=1,dz=4] if score @s qt_lift_session = #lift_id qt at @s unless data entity @s RootVehicle if block ~ ~-1 ~ minecraft:waxed_cut_copper run scoreboard players add #lift_count qt 1
execute if score #lift_phase qt matches 2 align xyz positioned ~16 ~9 ~-11 as @a[gamemode=survival,dx=4,dy=1,dz=4] if score @s qt_lift_session = #lift_id qt at @s unless data entity @s RootVehicle if block ~ ~-1 ~ minecraft:waxed_cut_copper run scoreboard players add #lift_count qt 1
execute if score #lift_phase qt matches 2 align xyz positioned ~16 ~9 ~-11 as @a[gamemode=survival,dx=4,dy=1,dz=4] if score @s qt_lift_session = #lift_id qt at @s unless data entity @s RootVehicle if block ~ ~-1 ~ minecraft:waxed_oxidized_cut_copper run scoreboard players add #lift_teal qt 1
execute if score #lift_phase qt matches 3 align xyz positioned ~16 ~17 ~-11 as @a[gamemode=survival,dx=4,dy=1,dz=4] if score @s qt_lift_session = #lift_id qt at @s unless data entity @s RootVehicle if block ~ ~-1 ~ minecraft:waxed_cut_copper run scoreboard players add #lift_count qt 1
execute if score #lift_count qt matches 0 if score #lift_teal qt matches 0 run scoreboard players add #lift_away qt 1
execute if score #lift_count qt matches 1.. run scoreboard players set #lift_away qt 0
execute if score #lift_teal qt matches 1.. run scoreboard players set #lift_away qt 0
execute if score #lift_away qt matches 30.. run return run function quiet_trace:encounter/lift/cancel
execute if score #lift_phase qt matches 1 if score #lift_time qt matches 60.. run return run function quiet_trace:encounter/lift/middle
execute if score #lift_phase qt matches 2 run return run function quiet_trace:encounter/lift/balance
execute if score #lift_phase qt matches 3 if score #lift_time qt matches 300 run title @a[gamemode=survival,distance=..36] actionbar {text:"Press gold on the top deck. 15 seconds remain.",color:"gold"}
execute if score #lift_phase qt matches 3 if score #lift_time qt matches 600.. run function quiet_trace:encounter/lift/cancel
