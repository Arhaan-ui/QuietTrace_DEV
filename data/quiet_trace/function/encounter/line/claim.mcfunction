# As the only works trolley at the west stop. Use the original passenger, never nearest-player ownership.
scoreboard players add #line_id qt 1
scoreboard players operation @s qt = #line_id qt
execute on passengers run scoreboard players operation @s qt_lz_session = #line_id qt
tag @s add qt_line_cart
scoreboard players set #lz_active qt 1
scoreboard players set #line_phase qt 4
scoreboard players set #line_timer qt 0
scoreboard players set #line_lease qt 0
scoreboard players set #railstep qt 0
scoreboard players set #lz_brake qt 0
scoreboard players set #lz_route qt 0
tellraw @a[distance=..24] {text:"Line Zero requested. Stay aboard. The relay will release the car when the line is clear.",color:"gray"}
