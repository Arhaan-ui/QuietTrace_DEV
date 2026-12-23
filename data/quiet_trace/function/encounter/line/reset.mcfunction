# Safe from the global lease too. No block operations here. Restore the points at the next call.
execute as @e[type=minecraft:minecart,tag=qt_lz_trolley,tag=qt_line_cart] if score @s qt = #line_id qt run data merge entity @s {Motion:[0.0d,0.0d,0.0d]}
execute as @e[type=minecraft:minecart,tag=qt_lz_trolley,tag=qt_line_cart] if score @s qt = #line_id qt run tag @s remove qt_line_cart
execute as @a if score @s qt_lz_session = #line_id qt run scoreboard players reset @s qt_lz_session
execute if score #audio_owner qt matches 1 run scoreboard players set #audio_busy qt 40
execute if score #audio_owner qt matches 1 run scoreboard players set #audio_owner qt 0
scoreboard players add #line_id qt 1
scoreboard players set #line_phase qt 0
scoreboard players set #line_timer qt 0
scoreboard players set #audio_silence qt 0
scoreboard players set #line_lease qt 0
scoreboard players set #railstep qt 0
scoreboard players set #lz_active qt 0
scoreboard players set #lz_brake qt 0
scoreboard players set #lz_route qt 0
data remove storage quiet_trace:line rest
