# One directional cue per player at each cairn, once they come within 22 blocks.
execute as @e[type=minecraft:marker,tag=qt_trail_1] at @s if entity @a[gamemode=survival,distance=..22,tag=!qt_heard_1] run function quiet_trace:events/trail/ping_1
execute as @e[type=minecraft:marker,tag=qt_trail_2] at @s if entity @a[gamemode=survival,distance=..22,tag=!qt_heard_2] run function quiet_trace:events/trail/ping_2
execute as @e[type=minecraft:marker,tag=qt_trail_3] at @s if entity @a[gamemode=survival,distance=..22,tag=!qt_heard_3] run function quiet_trace:events/trail/ping_3
