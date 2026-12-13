# Retry stage 26 only when its previous site marker is loaded.
execute if entity @e[type=minecraft:marker,tag=qt_flood_gauge_hall,limit=1] run scoreboard players set #retry_done qt 1
execute if entity @e[type=minecraft:marker,tag=qt_flood_gauge_hall,limit=1] as @e[type=minecraft:marker,tag=qt_flood_gauge_hall,limit=1] at @s run function quiet_trace:install/site/26
