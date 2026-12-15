execute unless score @s qt matches -80..500 run scoreboard players set @s qt 0
execute unless block ~0 ~2 ~9 minecraft:stone_button[powered=true] run tag @s remove qt_pressure_key
execute if score @s qt matches 1.. run return run function quiet_trace:encounter/pressure/active
execute if score @s qt matches ..-1 run return run function quiet_trace:encounter/pressure/cool
execute if entity @s[tag=!qt_pressure_key] if block ~0 ~2 ~9 minecraft:stone_button[powered=true] positioned ~0 ~2 ~9 if entity @a[gamemode=survival,distance=..6] at @s run function quiet_trace:encounter/pressure/check
