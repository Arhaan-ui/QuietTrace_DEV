scoreboard players add #line_timer qt 1
execute as @e[type=minecraft:minecart,tag=qt_line_cart] if score @s qt = #line_id qt run data merge entity @s {Motion:[0.0d,0.0d,0.0d]}
execute if score #audio_owner qt matches 0 if score #audio_busy qt matches 0 as @e[type=minecraft:minecart,tag=qt_line_cart] if score @s qt = #line_id qt on passengers if entity @s[type=minecraft:player,gamemode=survival] on vehicle at @s run function quiet_trace:encounter/line_note_1
execute if score #line_phase qt matches 4 if score #line_timer qt matches 601.. run function quiet_trace:encounter/line_abort
