execute as @e[type=minecraft:minecart,tag=qt_line_cart] if score @s qt = #line_id qt run data merge entity @s {Motion:[0.2d,0.0d,0.0d]}
function quiet_trace:encounter/line_abort
scoreboard players set #audio_busy qt 40
