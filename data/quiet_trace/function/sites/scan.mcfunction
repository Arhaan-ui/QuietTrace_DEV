execute as @e[type=minecraft:marker,tag=qt_site] at @s if entity @a[gamemode=survival,distance=..30] run function quiet_trace:sites/presence
execute if score #visits qt matches 28.. run function quiet_trace:progress/check_ready
