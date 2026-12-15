# Before the cabin, occasionally attempt a shared, grounded sighting.
execute if score #cabin_seen qt matches 1.. run return 0
execute unless score #watchglobal qt matches 0 run return 0
execute unless score #active qt matches 120.. run return 0
execute unless entity @a[gamemode=survival,scores={qt_watch=0}] run return 0
execute store result score #watchroll qt run random value 1..100
execute if score #watchroll qt matches 1..20 as @a[gamemode=survival,scores={qt_watch=0},sort=random,limit=1] at @s if dimension minecraft:overworld run function quiet_trace:events/watcher/field_player
