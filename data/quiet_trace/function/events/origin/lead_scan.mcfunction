# Occasionally point from a traveller toward the survey origin.
execute if score #leadcd qt matches 1.. run scoreboard players remove #leadcd qt 1
execute unless score #leadcd qt matches 0 run return 0
execute in minecraft:overworld unless entity @e[type=minecraft:marker,tag=qt_origin,limit=1] run return 0
scoreboard players set #leadroll qt 0
execute in minecraft:overworld as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s if entity @a[gamemode=survival,distance=48..192] store result score #leadroll qt run random value 1..100
execute unless score #leadroll qt matches 1..25 run return 0
execute in minecraft:overworld as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s as @a[gamemode=survival,distance=48..192,sort=random,limit=1] at @s facing entity @e[type=minecraft:marker,tag=qt_origin,limit=1,sort=nearest] feet positioned ^ ^ ^16 positioned over motion_blocking_no_leaves run function quiet_trace:events/origin/lead_emit
scoreboard players set #leadcd qt 2
