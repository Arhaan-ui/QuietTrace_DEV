execute if score #lz_active qt matches 1 run return run function quiet_trace:encounter/line/reset
execute if score #line_phase qt matches 2..4 as @e[type=minecraft:minecart,tag=qt_line_cart] if score @s qt = #line_id qt on passengers if entity @s[type=minecraft:player,gamemode=survival] on vehicle run data merge entity @s {Motion:[0.2d,0.0d,0.0d]}
execute as @e[type=minecraft:minecart,tag=qt_line_cart] if score @s qt = #line_id qt run tag @s remove qt_line_held
execute as @e[type=minecraft:minecart,tag=qt_line_cart] if score @s qt = #line_id qt run tag @s remove qt_line_cart
scoreboard players set #line_phase qt 0
scoreboard players set #line_timer qt 0
scoreboard players set #line_idle qt 0
scoreboard players set #line_absent qt 0
scoreboard players set #railstep qt 0
execute if score #audio_owner qt matches 1 run scoreboard players set #audio_owner qt 0
scoreboard players add #line_id qt 1
