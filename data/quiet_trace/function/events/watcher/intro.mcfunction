# Run the first appearance only while an eligible player is still near the cabin.
execute as @e[type=minecraft:marker,tag=qt_cabin,limit=1] at @s if entity @a[gamemode=survival,tag=qt_cabin_approach_heard,scores={qt_watch=0},distance=..32] run function quiet_trace:events/watcher/intro_spawn
execute as @e[type=minecraft:marker,tag=qt_cabin,limit=1] at @s unless entity @a[gamemode=survival,tag=qt_cabin_approach_heard,scores={qt_watch=0},distance=..32] run scoreboard players set #watch_intro qt 30
