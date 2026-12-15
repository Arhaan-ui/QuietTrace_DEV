function quiet_trace:audio/check_legacy
execute if score #legacy_audio_unsafe qt matches 1 on passengers if entity @s[type=minecraft:player] run tellraw @s {text:"An operator must review legacy audio circuits before this sequence.",color:"gray"}
execute if score #legacy_audio_unsafe qt matches 1 run return 0
execute unless score #line_phase qt matches 0 run return 0
scoreboard players add #line_id qt 1
tag @s remove qt_car_cart
tag @s remove qt_false_cart
tag @s add qt_line_cart
tag @s add qt_line_held
scoreboard players operation @s qt = #line_id qt
scoreboard players set #line_phase qt 4
scoreboard players set #line_timer qt 0
scoreboard players set #line_absent qt 0
scoreboard players set #line_lease qt 0
data merge entity @s {Motion:[0.0d,0.0d,0.0d]}
