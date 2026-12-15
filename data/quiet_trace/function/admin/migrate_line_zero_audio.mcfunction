execute unless entity @s[type=minecraft:player] run return 0
execute unless dimension minecraft:overworld run return 0
execute unless score #line_phase qt matches 0 run return 0
execute unless entity @e[type=minecraft:marker,tag=qt_quarry,distance=..48,limit=1] run tellraw @s {text:"Stand near Morrow Cut Quarry in the Overworld.",color:"red"}
execute as @e[type=minecraft:marker,tag=qt_quarry,distance=..48,limit=1] at @s run function quiet_trace:admin/migrate_line_zero_at_site
